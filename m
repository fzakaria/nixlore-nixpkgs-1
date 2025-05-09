From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] savvycan: migrate to by-name
Date: Fri, 09 May 2025 02:09:40 +0000
Message-ID: <405447.patch.6828aea0537c@nixpkgs.nixlore.dev>
In-Reply-To: <405447@nixpkgs.nixlore.dev>
References: <405447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405447/commits/6828aea0537cc33948e44e03551d01849efa8b0d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/sniffers/savvycan/default.nix  | 74 -------------------
 pkgs/by-name/sa/savvycan/package.nix          | 66 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 66 insertions(+), 76 deletions(-)
 delete mode 100644 pkgs/applications/networking/sniffers/savvycan/default.nix
 create mode 100644 pkgs/by-name/sa/savvycan/package.nix

diff --git a/pkgs/applications/networking/sniffers/savvycan/default.nix b/pkgs/applications/networking/sniffers/savvycan/default.nix
deleted file mode 100644
index d30ddc8907b4..000000000000
--- a/pkgs/applications/networking/sniffers/savvycan/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  qtbase,
-  qttools,
-  qmake,
-  qtserialbus,
-  qtserialport,
-  qtdeclarative,
-  wrapQtAppsHook,
-}:
-
-stdenv.mkDerivation rec {
-
-  pname = "savvycan";
-  version = "220";
-
-  src = fetchFromGitHub {
-    owner = "collin80";
-    repo = "SavvyCAN";
-    rev = "V${version}";
-    hash = "sha256-Du6Pc0JePdJNwBaWKKjTMWOmKCnk6Azojh8IJ7I+ngY=";
-  };
-
-  buildInputs = [
-    qtbase
-    qttools
-    qtserialbus
-    qtserialport
-    qtdeclarative
-  ];
-
-  nativeBuildInputs = [
-    qmake
-    wrapQtAppsHook
-  ];
-
-  meta = with lib; {
-    description = "QT based cross platform canbus tool";
-    homepage = "https://savvycan.com/";
-    changelog = "https://github.com/collin80/SavvyCAN/releases/tag/${version}";
-    maintainers = with maintainers; [ simoneruffini ];
-    platforms = platforms.all;
-    license = licenses.mit;
-    mainProgram = "SavvyCAN";
-    longDescription = ''
-      SavvyCAN is a cross platform QT based C++ program. It is a CAN bus reverse
-      engineering and capture tool. It was originally written to utilize EVTV
-      hardware such as the EVTVDue and CANDue hardware. It has since expanded to be
-      able to use any socketCAN compatible device as well as the Macchina M2 and
-      Teensy 3.x boards. SavvyCAN can use any CAN interface supported by QT's
-      SerialBus system (PeakCAN, Vector, SocketCAN, J2534, etc) It can capture and
-      send to multiple buses and CAN capture devices at once. It has many functions
-      specifically meant for reverse engineering data found on the CAN bus:
-      - Ability to capture even very highly loaded buses
-      - Ability to connect to many dongles simultaneously
-      - Scan captured traffic for data that looks coherent
-      - Show ASCII of captured data to find things like VIN numbers and traffic to
-        and from the radio
-      - Graph data found on the bus
-      - Load and Save many different file formats common to CAN capture tools (Vector
-        captures, Microchip, CANDo, PCAN, and many more)
-      - Load and Save DBC files. DBC files are used to store definitions for how data
-        are formatted on the bus. You can turn the raw data into things like a RPM,
-        odometer readings, and more.
-      - UDS scanning and decoding
-      - Scripting interface to be able to expand the scope of the software
-      - Best of all, it's free and open source. Don't like something about it? Change
-        it!
-    '';
-  };
-
-}
diff --git a/pkgs/by-name/sa/savvycan/package.nix b/pkgs/by-name/sa/savvycan/package.nix
new file mode 100644
index 000000000000..34f7d95d92e5
--- /dev/null
+++ b/pkgs/by-name/sa/savvycan/package.nix
@@ -0,0 +1,66 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  qt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "savvycan";
+  version = "220";
+
+  src = fetchFromGitHub {
+    owner = "collin80";
+    repo = "SavvyCAN";
+    rev = "V${version}";
+    hash = "sha256-Du6Pc0JePdJNwBaWKKjTMWOmKCnk6Azojh8IJ7I+ngY=";
+  };
+
+  buildInputs = [
+    qt5.qtbase
+    qt5.qttools
+    qt5.qtserialbus
+    qt5.qtserialport
+    qt5.qtdeclarative
+  ];
+
+  nativeBuildInputs = [
+    qt5.qmake
+    qt5.wrapQtAppsHook
+  ];
+
+  meta = with lib; {
+    description = "QT based cross platform canbus tool";
+    homepage = "https://savvycan.com/";
+    changelog = "https://github.com/collin80/SavvyCAN/releases/tag/${version}";
+    maintainers = with maintainers; [ simoneruffini ];
+    platforms = platforms.all;
+    license = licenses.mit;
+    mainProgram = "SavvyCAN";
+    longDescription = ''
+      SavvyCAN is a cross platform QT based C++ program. It is a CAN bus reverse
+      engineering and capture tool. It was originally written to utilize EVTV
+      hardware such as the EVTVDue and CANDue hardware. It has since expanded to be
+      able to use any socketCAN compatible device as well as the Macchina M2 and
+      Teensy 3.x boards. SavvyCAN can use any CAN interface supported by QT's
+      SerialBus system (PeakCAN, Vector, SocketCAN, J2534, etc) It can capture and
+      send to multiple buses and CAN capture devices at once. It has many functions
+      specifically meant for reverse engineering data found on the CAN bus:
+      - Ability to capture even very highly loaded buses
+      - Ability to connect to many dongles simultaneously
+      - Scan captured traffic for data that looks coherent
+      - Show ASCII of captured data to find things like VIN numbers and traffic to
+        and from the radio
+      - Graph data found on the bus
+      - Load and Save many different file formats common to CAN capture tools (Vector
+        captures, Microchip, CANDo, PCAN, and many more)
+      - Load and Save DBC files. DBC files are used to store definitions for how data
+        are formatted on the bus. You can turn the raw data into things like a RPM,
+        odometer readings, and more.
+      - UDS scanning and decoding
+      - Scripting interface to be able to expand the scope of the software
+      - Best of all, it's free and open source. Don't like something about it? Change
+        it!
+    '';
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aada23abf900..f7f94a27569e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13987,8 +13987,6 @@ with pkgs;
 
   rusty-psn-gui = rusty-psn.override { withGui = true; };
 
-  savvycan = libsForQt5.callPackage ../applications/networking/sniffers/savvycan { };
-
   sayonara = libsForQt5.callPackage ../applications/audio/sayonara { };
 
   scantailor-advanced = libsForQt5.callPackage ../applications/graphics/scantailor/advanced.nix { };
