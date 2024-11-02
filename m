From: "Noa Aarts" <noa@voorwaarts.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] abracadabra: move to by-name
Date: Sat, 02 Nov 2024 20:18:36 +0000
Message-ID: <353209.patch.c06fa3b4a977@nixpkgs.nixlore.dev>
In-Reply-To: <353209@nixpkgs.nixlore.dev>
References: <353209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353209/commits/c06fa3b4a97717e29a9d1274aea958dadfe27be0
X-GitHub-Login: itepastra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../radio/abracadabra/default.nix             | 65 -------------------
 pkgs/by-name/ab/abracadabra/package.nix       | 60 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 60 insertions(+), 67 deletions(-)
 delete mode 100644 pkgs/applications/radio/abracadabra/default.nix
 create mode 100644 pkgs/by-name/ab/abracadabra/package.nix

diff --git a/pkgs/applications/radio/abracadabra/default.nix b/pkgs/applications/radio/abracadabra/default.nix
deleted file mode 100644
index 6089c1ba78ce..000000000000
--- a/pkgs/applications/radio/abracadabra/default.nix
+++ /dev/null
@@ -1,65 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  wrapQtAppsHook,
-  qtbase,
-  qtmultimedia,
-  qttools,
-  qtpositioning,
-  qtlocation,
-  faad2,
-  mpg123,
-  portaudio,
-  libusb1,
-  rtl-sdr,
-  airspy,
-  soapysdr-with-plugins,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "abracadabra";
-  version = "2.7.0";
-
-  src = fetchFromGitHub {
-    owner = "KejPi";
-    repo = "AbracaDABra";
-    rev = "v${version}";
-    hash = "sha256-iHa41VmCrNGsj+6LeYIigwiBahQuTVr+bAo0kFmQ6dw=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-    qttools
-  ];
-
-  buildInputs = [
-    qtbase
-    qtmultimedia
-    qtlocation
-    qtpositioning
-    faad2
-    mpg123
-    portaudio
-    libusb1
-    rtl-sdr
-    airspy
-    soapysdr-with-plugins
-  ];
-
-  cmakeFlags = [
-    "-DAIRSPY=ON"
-    "-DSOAPYSDR=ON"
-  ];
-
-  meta = with lib; {
-    description = "DAB/DAB+ radio application";
-    homepage = "https://github.com/KejPi/AbracaDABra";
-    platforms = platforms.linux;
-    license = licenses.mit;
-    maintainers = [ maintainers.markuskowa ];
-    mainProgram = "AbracaDABra";
-  };
-}
diff --git a/pkgs/by-name/ab/abracadabra/package.nix b/pkgs/by-name/ab/abracadabra/package.nix
new file mode 100644
index 000000000000..498a10e24807
--- /dev/null
+++ b/pkgs/by-name/ab/abracadabra/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  qt6,
+  faad2,
+  mpg123,
+  portaudio,
+  libusb1,
+  rtl-sdr,
+  airspy,
+  soapysdr-with-plugins,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "abracadabra";
+  version = "2.7.0";
+
+  src = fetchFromGitHub {
+    owner = "KejPi";
+    repo = "AbracaDABra";
+    rev = "v${version}";
+    hash = "sha256-iHa41VmCrNGsj+6LeYIigwiBahQuTVr+bAo0kFmQ6dw=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt6.wrapQtAppsHook
+    qt6.qttools
+  ];
+
+  buildInputs = [
+    qt6.qtbase
+    qt6.qtmultimedia
+    qt6.qtlocation
+    qt6.qtpositioning
+    faad2
+    mpg123
+    portaudio
+    libusb1
+    rtl-sdr
+    airspy
+    soapysdr-with-plugins
+  ];
+
+  cmakeFlags = [
+    "-DAIRSPY=ON"
+    "-DSOAPYSDR=ON"
+  ];
+
+  meta = with lib; {
+    description = "DAB/DAB+ radio application";
+    homepage = "https://github.com/KejPi/AbracaDABra";
+    platforms = platforms.linux;
+    license = licenses.mit;
+    maintainers = [ maintainers.markuskowa ];
+    mainProgram = "AbracaDABra";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d66ad450ec82..880035f7362a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2928,8 +2928,6 @@ with pkgs;
 
   twine = with python3Packages; toPythonApplication twine;
 
-  abracadabra = qt6Packages.callPackage ../applications/radio/abracadabra { };
-
   accelergy = callPackage ../applications/science/computer-architecture/accelergy { };
 
   aldo = callPackage ../applications/radio/aldo { };
