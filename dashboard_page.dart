import 'package:flutter/material.dart';
import 'profile_page.dart';

class DashboardPage extends StatefulWidget {
  final String userName;

  const DashboardPage({super.key, required this.userName});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  String selectedAvatar = 'assets/images/ava1.png';
  double avatarSize = 100;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 222, 233, 241),
      appBar: AppBar(
        title: const Text('Dashboard Aplikasi'),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Tidak ada notifikasi baru')),
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          // Header teks (tengah)
          Center(
            child: Text(
              'Selamat Datang ${widget.userName}',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),

          const SizedBox(height: 20),

          Image.asset(
            'images/banner.jpg',
            height: 180,
            width: double.infinity,
            fit: BoxFit.cover,
          ),

          const Spacer(),

          Container(
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 5,
                  offset: const Offset(0, -2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildMenuItem(context, Icons.person, 'Profil', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProfilePage(
                        avatarPath: selectedAvatar,
                        avatarSize: avatarSize,
                      ),
                    ),
                  );
                }),
                _buildMenuItem(context, Icons.list, 'Data', () {
                  _showAvatarChooser(context);
                }),
                _buildMenuItem(context, Icons.settings, 'Setting', () {
                  _showAvatarSizeDialog(context);
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context,
    IconData icon,
    String label,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 35, color: Colors.blueAccent),
          const SizedBox(height: 6),
          Text(label, style: const TextStyle(fontSize: 13)),
        ],
      ),
    );
  }

  void _showAvatarChooser(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Pilih Avatar'),
        content: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _avatarOption('assets/images/ava1.png'),
            _avatarOption('assets/images/ava2.png'),
            _avatarOption('assets/images/ava3.png'),
          ],
        ),
      ),
    );
  }

  Widget _avatarOption(String path) {
    return GestureDetector(
      onTap: () {
        setState(() => selectedAvatar = path);
        Navigator.pop(context);
      },
      child: CircleAvatar(backgroundImage: AssetImage(path), radius: 30),
    );
  }

  void _showAvatarSizeDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Atur Ukuran Avatar'),
        content: Slider(
          min: 60,
          max: 160,
          divisions: 5,
          value: avatarSize,
          label: '${avatarSize.round()}',
          onChanged: (value) {
            setState(() => avatarSize = value);
          },
        ),
      ),
    );
  }
}
