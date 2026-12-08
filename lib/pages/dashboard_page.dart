import 'dart:math';

import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  final Random _random = Random();

  late int _leftNumber;
  late int _rightNumber;
  int _wins = 0;
  int _losses = 0;
  int _round = 1;
  String _result = 'Choose the greater number';
  bool _gameFinished = false;

  @override
  void initState() {
    super.initState();
    _makeNumbers();
  }

  void _makeNumbers() {
    _leftNumber = _random.nextInt(99) + 1;
    _rightNumber = _random.nextInt(99) + 1;
  }

  void _chooseNumber(int chosenNumber) {
    if (_gameFinished) return;

    final greaterNumber = max(_leftNumber, _rightNumber);
    final correct = _leftNumber == _rightNumber || chosenNumber == greaterNumber;

    setState(() {
      if (correct) {
        _wins++;
        _result = _leftNumber == _rightNumber
            ? 'Correct! Both numbers are the same.'
            : 'Correct! $chosenNumber is greater.';
      } else {
        _losses++;
        _result = 'Not quite! The greater number was $greaterNumber.';
      }

      if (_round == 10) {
        _gameFinished = true;
      } else {
        _round++;
        _makeNumbers();
      }
    });
  }

  void _resetGame() {
    setState(() {
      _wins = 0;
      _losses = 0;
      _round = 1;
      _result = 'Choose the greater number';
      _gameFinished = false;
      _makeNumbers();
    });
  }

  @override
  Widget build(BuildContext context) {
    final playerWon = _wins > 5;

    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 249, 237, 214),
      appBar: AppBar(
        title: const Text('Number Game'),
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 204, 198, 187),
        foregroundColor: const Color(0xFF263B5A),
      ),
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  _gameFinished ? 'Game complete' : 'Round $_round of 10',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: const Color(0xFF263B5A),
                      ),
                ),
                const SizedBox(height: 28),
                const Text(
                  'Tap the greater number',
                  style: TextStyle(fontSize: 18, color: Color(0xFF263B5A)),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: _NumberButton(
                        number: _leftNumber,
                        onPressed: _gameFinished
                            ? null
                            : () => _chooseNumber(_leftNumber),
                      ),
                    ),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'or',
                        style: TextStyle(color: Color(0xFF263B5A)),
                      ),
                    ),
                    Expanded(
                      child: _NumberButton(
                        number: _rightNumber,
                        onPressed: _gameFinished
                            ? null
                            : () => _chooseNumber(_rightNumber),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 28),
                Text(
                  _result,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 17,
                    color: Color(0xFF263B5A),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Wins: $_wins     Losses: $_losses',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF263B5A),
                  ),
                ),
                if (_gameFinished) ...[
                  const SizedBox(height: 12),
                  Text(
                    playerWon ? 'You win!' : 'You lose!',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: playerWon
                          ? Colors.green.shade800
                          : Colors.red.shade800,
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: _resetGame,
                    child: const Text('Play again'),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NumberButton extends StatelessWidget {
  const _NumberButton({required this.number, required this.onPressed});

  final int number;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFF263B5A),
        foregroundColor: const Color(0xFFFFFDF8),
        minimumSize: const Size(0, 110),
        textStyle: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
      child: Text('$number'),
    );
  }
}