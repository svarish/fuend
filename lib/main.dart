import 'package:flutter/material.dart';
import 'package:flutter_osm_plugin/flutter_osm_plugin.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late MapController mapController;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    mapController = MapController(
      initPosition: GeoPoint(latitude: 13.0827, longitude: 80.2707),
    );
  }

  @override
  void dispose() {
    mapController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      home: Scaffold(
        // 🔹 APP BAR
        appBar: AppBar(
          title: const Text("Fuend"),
          titleTextStyle: const TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.w500,
            color: Color.fromARGB(190, 41, 62, 255),
          ),
          elevation: 0,
          actions: [
            IconButton(
              icon: const Icon(Icons.account_circle, size: 30),
              onPressed: () {},
            ),
          ],
        ),

        // 🔹 BODY
        body: Column(
          children: [
            // 🗺️ MAP AREA (EXTENDED HEIGHT)
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.65, // ✅ EXTENDED
              child: Stack(
                children: [
                  // MAP
                  OSMFlutter(
                    controller: mapController,
                    onMapIsReady: (isReady) async {
                      if (isReady) {
                        await mapController.addMarker(
                          GeoPoint(
                            latitude: 13.0827,
                            longitude: 80.2707,
                          ),
                          markerIcon: const MarkerIcon(
                            icon: Icon(
                              Icons.location_pin,
                              color: Colors.red,
                              size: 60,
                            ),
                          ),
                        );
                      }
                    },
                    osmOption: OSMOption(
                      zoomOption: ZoomOption(
                        initZoom: 14,
                        minZoomLevel: 3,
                        maxZoomLevel: 19,
                      ),
                    ),
                  ),

                  // 👤 PROFILE CARD
                  Positioned(
                    top: 12,
                    left: 12,
                    right: 12,
                    child: _profileCard(),
                  ),

                  // 📍 PLACE CARD (FLOATING)
                  Positioned(
                    bottom: 110,
                    left: 16,
                    right: 16,
                    child: _placeCard(),
                  ),

                  // ⛽ FUEL CARD (FLOATING)
                  Positioned(
                    bottom: 24,
                    left: 16,
                    right: 16,
                    child: _fuelCard(),
                  ),

                  // ➕➖ ZOOM BUTTONS
                  Positioned(
                    right: 12,
                    top: 110,
                    child: Column(
                      children: [
                        _zoomButton(
                          icon: Icons.add,
                          onTap: () => mapController.zoomIn(),
                        ),
                        const SizedBox(height: 8),
                        _zoomButton(
                          icon: Icons.remove,
                          onTap: () => mapController.zoomOut(),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 40),

            // 🧰 BOTTOM ACTION BUTTONS
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              child: _bottomActions(),
            ),
          ],
        ),
      ),
    );
  }

  // ================= UI WIDGETS =================

  Widget _profileCard() {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            const CircleAvatar(radius: 24),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Varish S",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                Text(
                  "@sagithyavarish",
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),
            const Spacer(),
            const Icon(Icons.settings),
          ],
        ),
      ),
    );
  }

  Widget _placeCard() {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Feto Holidays",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                ),
                SizedBox(height: 4),
                Row(
                  children: [
                    Icon(Icons.star, size: 16, color: Colors.orange),
                    Icon(Icons.star, size: 16, color: Colors.orange),
                    Icon(Icons.star, size: 16, color: Colors.orange),
                    Icon(Icons.star_border, size: 16),
                  ],
                ),
              ],
            ),
            const Spacer(),
            const Icon(Icons.navigation),
          ],
        ),
      ),
    );
  }

  Widget _fuelCard() {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: const [
            CircleAvatar(child: Text("HP")),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Next Fuel Stop",
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(
                    "Guduvancherry",
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
            Icon(Icons.turn_left, color: Colors.green, size: 32),
          ],
        ),
      ),
    );
  }

  Widget _bottomActions() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _action(Icons.build, "Mech"),
        _action(Icons.shopping_cart, "Shop"),
        _action(Icons.local_hospital, "Emergency"),
        _action(Icons.add, "Add"),
      ],
    );
  }

  Widget _action(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: const [
              BoxShadow(color: Colors.black12, blurRadius: 6),
            ],
          ),
          child: Icon(icon, size: 26),
        ),
        if (label.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child: Text(label, style: const TextStyle(fontSize: 12)),
          ),
      ],
    );
  }

  Widget _zoomButton({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Material(
      elevation: 4,
      shape: const CircleBorder(),
      color: Colors.white,
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Icon(icon, size: 22),
        ),
      ),
    );
  }
}