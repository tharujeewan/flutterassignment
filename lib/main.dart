import 'package:animationassignment/screens/screen_one.dart';
import 'package:animationassignment/screens/screen_two.dart';
import 'package:animationassignment/screens/screen_three.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'LingoBreeze',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF4AC29A)),
        useMaterial3: true,
        fontFamily: 'Roboto', 
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const ScreenOne(),
        '/dashboard': (context) => const ScreenTwo(),
        '/screen_three': (context) => const ScreenThree(),
      },
      // Fallback in case of navigation errors
      onUnknownRoute: (settings) {
         return MaterialPageRoute(builder: (context) => const ScreenOne());
      },
    );
  }
}
