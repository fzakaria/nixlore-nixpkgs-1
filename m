From: "Sergei Zimmerman" <xokdvium@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] edgetx: migrate to by-name
Date: Mon, 14 Apr 2025 23:52:48 +0000
Message-ID: <398715.patch.0cd0adf313cc@nixpkgs.nixlore.dev>
In-Reply-To: <398715@nixpkgs.nixlore.dev>
References: <398715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398715/commits/0cd0adf313cc7920ac28ffdcc4b6aba54c69bd21
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a zero rebuild refactor.
---
 pkgs/applications/misc/edgetx/default.nix | 75 -----------------------
 pkgs/by-name/ed/edgetx/package.nix        | 74 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 74 insertions(+), 77 deletions(-)
 delete mode 100644 pkgs/applications/misc/edgetx/default.nix
 create mode 100644 pkgs/by-name/ed/edgetx/package.nix

diff --git a/pkgs/applications/misc/edgetx/default.nix b/pkgs/applications/misc/edgetx/default.nix
deleted file mode 100644
index e4b4e3f3b385..000000000000
--- a/pkgs/applications/misc/edgetx/default.nix
+++ /dev/null
@@ -1,75 +0,0 @@
-{
-  lib,
-  mkDerivation,
-  fetchFromGitHub,
-  cmake,
-  gcc-arm-embedded,
-  python3Packages,
-  qtbase,
-  qtmultimedia,
-  qttools,
-  SDL,
-  gtest,
-  dfu-util,
-}:
-
-mkDerivation rec {
-  pname = "edgetx";
-  version = "2.7.2";
-
-  src = fetchFromGitHub {
-    owner = "EdgeTX";
-    repo = pname;
-    rev = "v${version}";
-    fetchSubmodules = true;
-    hash = "sha256-bKMAyONy1Udd+2nDVEMrtIsnfqrNuBVMWU7nCqvZ+3E=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    gcc-arm-embedded
-    python3Packages.pillow
-    qttools
-  ];
-
-  buildInputs = [
-    qtbase
-    qtmultimedia
-    SDL
-  ];
-
-  postPatch = ''
-    sed -i companion/src/burnconfigdialog.cpp \
-      -e 's|/usr/.*bin/dfu-util|${dfu-util}/bin/dfu-util|'
-  '';
-
-  cmakeFlags = [
-    "-DGTEST_ROOT=${gtest.src}/googletest"
-    "-DDFU_UTIL_PATH=${dfu-util}/bin/dfu-util"
-    # file RPATH_CHANGE could not write new RPATH
-    "-DCMAKE_SKIP_BUILD_RPATH=ON"
-  ];
-
-  meta = with lib; {
-    description = "EdgeTX Companion transmitter support software";
-    longDescription = ''
-      EdgeTX Companion is used for many different tasks like loading EdgeTX
-      firmware to the radio, backing up model settings, editing settings and
-      running radio simulators.
-    '';
-    mainProgram = "companion" + lib.concatStrings (lib.take 2 (lib.splitVersion version));
-    homepage = "https://edgetx.org/";
-    license = licenses.gpl2Only;
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
-    maintainers = with maintainers; [
-      elitak
-      lopsided98
-      wucke13
-    ];
-  };
-
-}
diff --git a/pkgs/by-name/ed/edgetx/package.nix b/pkgs/by-name/ed/edgetx/package.nix
new file mode 100644
index 000000000000..7f72d3833b26
--- /dev/null
+++ b/pkgs/by-name/ed/edgetx/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gcc-arm-embedded,
+  python3Packages,
+  libsForQt5,
+  SDL,
+  gtest,
+  dfu-util,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "edgetx";
+  version = "2.7.2";
+
+  src = fetchFromGitHub {
+    owner = "EdgeTX";
+    repo = pname;
+    rev = "v${version}";
+    fetchSubmodules = true;
+    hash = "sha256-bKMAyONy1Udd+2nDVEMrtIsnfqrNuBVMWU7nCqvZ+3E=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    gcc-arm-embedded
+    python3Packages.pillow
+    libsForQt5.qttools
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+    libsForQt5.qtmultimedia
+    SDL
+  ];
+
+  postPatch = ''
+    sed -i companion/src/burnconfigdialog.cpp \
+      -e 's|/usr/.*bin/dfu-util|${dfu-util}/bin/dfu-util|'
+  '';
+
+  cmakeFlags = [
+    "-DGTEST_ROOT=${gtest.src}/googletest"
+    "-DDFU_UTIL_PATH=${dfu-util}/bin/dfu-util"
+    # file RPATH_CHANGE could not write new RPATH
+    "-DCMAKE_SKIP_BUILD_RPATH=ON"
+  ];
+
+  meta = with lib; {
+    description = "EdgeTX Companion transmitter support software";
+    longDescription = ''
+      EdgeTX Companion is used for many different tasks like loading EdgeTX
+      firmware to the radio, backing up model settings, editing settings and
+      running radio simulators.
+    '';
+    mainProgram = "companion" + lib.concatStrings (lib.take 2 (lib.splitVersion version));
+    homepage = "https://edgetx.org/";
+    license = licenses.gpl2Only;
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    maintainers = with maintainers; [
+      elitak
+      lopsided98
+      wucke13
+    ];
+  };
+
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b811f4842f5d..3a812310e5f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15360,8 +15360,6 @@ with pkgs;
     mopidy-ytmusic
     ;
 
-  edgetx = libsForQt5.callPackage ../applications/misc/edgetx { };
-
   mpg123 = callPackage ../applications/audio/mpg123 {
     inherit (darwin.apple_sdk.frameworks) AudioUnit AudioToolbox;
     jack = libjack2;
