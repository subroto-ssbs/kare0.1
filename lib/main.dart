
import 'package:flutter/material.dart';

void main() {
  runApp(const KarenApp());
}

const Color bg = Color(0xFF080F20);
const Color panel = Color(0xFF14243B);
const Color blue = Color(0xFF54A9FF);

class KarenApp extends StatelessWidget {
  const KarenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Karen AI',
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: bg,
        colorScheme: const ColorScheme.dark(
          primary: blue,
          surface: panel,
        ),
      ),
      home: const KarenHome(),
    );
  }
}

class KarenHome extends StatefulWidget {
  const KarenHome({super.key});

  @override
  State<KarenHome> createState() => _KarenHomeState();
}

class _KarenHomeState extends State<KarenHome> {
  final TextEditingController controller =
      TextEditingController();

  final List<Map<String, String>> messages = [];

  bool isChatOpen = false;

  void sendMessage() {
    final text = controller.text.trim();
    if (text.isEmpty) return;

    setState(() {
      messages.add({
        'role': 'user',
        'text': text,
      });

      messages.add({
        'role': 'karen',
        'text': demoReply(text),
      });

      controller.clear();
    });
  }

  String demoReply(String text) {
    final value = text.toLowerCase();

    if (value.contains('hello') ||
        value.contains('hi') ||
        value.contains('হ্যালো')) {
      return 'Hello! আমি Karen। তোমাকে কীভাবে সাহায্য করতে পারি?';
    }

    if (value.contains('name') ||
        value.contains('নাম')) {
      return 'আমার নাম Karen। I am your personal AI assistant!';
    }

    return 'তোমার Message পেয়েছি। আমি Karen AI-এর '
        'Prototype। খুব শিগগিরই আমার Real AI Brain যুক্ত হবে!';
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Widget orb() {
    return Container(
      width: 142,
      height: 142,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          colors: [
            Color(0xFF76C9FF),
            Color(0xFF245A9D),
            Color(0xFF102341),
          ],
        ),
        border: Border.all(
          color: blue.withOpacity(0.7),
          width: 2,
        ),
        boxShadow: [
          BoxShadow(
            color: blue.withOpacity(0.25),
            blurRadius: 35,
            spreadRadius: 5,
          ),
        ],
      ),
      child: const Icon(
        Icons.psychology,
        color: Colors.white,
        size: 75,
      ),
    );
  }

  Widget feature(
    IconData icon,
    String title,
    String subtitle,
  ) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: panel,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.white.withOpacity(0.07),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: blue, size: 27),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: const TextStyle(
              color: Colors.white54,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget chatBubble(Map<String, String> message) {
    final isUser = message['role'] == 'user';

    return Align(
      alignment: isUser
          ? Alignment.centerRight
          : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 6),
        padding: const EdgeInsets.all(13),
        constraints: const BoxConstraints(maxWidth: 290),
        decoration: BoxDecoration(
          color: isUser ? const Color(0xFF174E82) : panel,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Text(message['text']!),
      ),
    );
  }

  Widget chatScreen() {
    return Column(
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: messages.length,
            itemBuilder: (context, index) {
              return chatBubble(messages[index]);
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  onSubmitted: (_) => sendMessage(),
                  decoration: InputDecoration(
                    hintText: 'Message Karen...',
                    filled: true,
                    fillColor: panel,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(25),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton.filled(
                onPressed: sendMessage,
                icon: const Icon(Icons.send),
              ),
            ],
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: bg,
        title: const Row(
          children: [
            Icon(Icons.psychology, color: blue),
            SizedBox(width: 10),
            Text(
              'KAREN',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                letterSpacing: 3,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.settings_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: isChatOpen
            ? chatScreen()
            : SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const SizedBox(height: 25),
                    orb(),
                    const SizedBox(height: 25),
                    const Text(
                      "Hello, I'm Karen",
                      style: TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'আমি তোমার Personal AI Assistant.',
                      style: TextStyle(
                        color: Colors.white70,
                      ),
                    ),
                    const SizedBox(height: 18),
                    const Chip(
                      avatar: Icon(
                        Icons.circle,
                        color: Colors.greenAccent,
                        size: 10,
                      ),
                      label: Text('SYSTEM READY'),
                    ),
                    const SizedBox(height: 30),
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics:
                          const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.25,
                      children: [
                        feature(
                          Icons.chat_bubble_outline,
                          'AI Chat',
                          'Talk with Karen',
                        ),
                        feature(
                          Icons.psychology_outlined,
                          'Memory',
                          'Coming soon',
                        ),
                        feature(
                          Icons.language,
                          'Web Search',
                          'Coming soon',
                        ),
                        feature(
                          Icons.mic_none,
                          'Voice AI',
                          'Coming soon',
                        ),
                      ],
                    ),
                    const SizedBox(height: 22),
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          setState(() {
                            isChatOpen = true;
                          });
                        },
                        icon: const Icon(Icons.chat),
                        label: const Text(
                          'START CONVERSATION',
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: blue,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.circular(16),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
