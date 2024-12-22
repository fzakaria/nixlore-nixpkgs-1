From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] golden-cheetah: upgrade to qt6 and add R support
Date: Sun, 22 Dec 2024 15:01:45 +0000
Message-ID: <367387.patch.4f2f9c1b0fa7@nixpkgs.nixlore.dev>
In-Reply-To: <367387@nixpkgs.nixlore.dev>
References: <367387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/367387/commits/4f2f9c1b0fa720aeb3141e7534a116e3b813cfd2
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/golden-cheetah/package.nix | 63 ++++++++++------------
 1 file changed, 28 insertions(+), 35 deletions(-)

diff --git a/pkgs/by-name/go/golden-cheetah/package.nix b/pkgs/by-name/go/golden-cheetah/package.nix
index 32e484cc67a6..e1aa7045811f 100644
--- a/pkgs/by-name/go/golden-cheetah/package.nix
+++ b/pkgs/by-name/go/golden-cheetah/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
 
   R,
   bison,
@@ -9,18 +10,9 @@
   gsl,
   libusb-compat-0_1,
   makeDesktopItem,
-  mkDerivation,
   nix-update-script,
-  qmake,
-  qtbase,
-  qtcharts,
-  qtconnectivity,
-  qtmultimedia,
-  qtserialport,
-  qtsvg,
-  qttools,
-  qtwebengine,
-  wrapQtAppsHook,
+  rPackages,
+  qt6,
   zlib,
 }:
 
@@ -35,7 +27,7 @@ let
     categories = [ "Utility" ];
   };
 in
-mkDerivation rec {
+stdenv.mkDerivation rec {
   pname = "golden-cheetah";
   version = "3.7-DEV2412";
 
@@ -47,32 +39,30 @@ mkDerivation rec {
   };
 
   buildInputs = [
-    R
-    qtbase
-    qtsvg
-    qtserialport
-    qtwebengine
-    qtmultimedia
-    qttools
-    zlib
-    qtconnectivity
-    qtcharts
-    libusb-compat-0_1
-    gsl
     blas
+    gsl
+    libusb-compat-0_1
+    qt6.qmake
+    qt6.qt5compat
+    qt6.qtbase
+    qt6.qtcharts
+    qt6.qtconnectivity
+    qt6.qtmultimedia
+    qt6.qtserialport
+    qt6.qtsvg
+    qt6.qttools
+    qt6.qtwebengine
+    zlib
+
+    R
+    rPackages.RInside
+    rPackages.Rcpp
   ];
+
   nativeBuildInputs = [
-    flex
-    wrapQtAppsHook
-    qmake
     bison
-  ];
-
-  patches = [
-    # allow building with bison 3.7
-    # Included in https://github.com/GoldenCheetah/GoldenCheetah/pull/3590,
-    # which is periodically rebased but pre 3.6 release, as it'll break other CI systems
-    ./0001-Fix-building-with-bison-3.7.patch
+    flex
+    qt6.wrapQtAppsHook
   ];
 
   NIX_LDFLAGS = "-lz -lgsl -lblas";
@@ -87,16 +77,19 @@ mkDerivation rec {
   preConfigure = ''
     cp src/gcconfig.pri.in src/gcconfig.pri
     cp qwt/qwtconfig.pri.in qwt/qwtconfig.pri
-    sed -i 's,^#QMAKE_LRELEASE.*,QMAKE_LRELEASE = ${qttools.dev}/bin/lrelease,' src/gcconfig.pri
+    sed -i 's,^#QMAKE_LRELEASE.*,QMAKE_LRELEASE = ${qt6.qttools.dev}/bin/lrelease,' src/gcconfig.pri
     sed -i 's,^#LIBUSB_INSTALL.*,LIBUSB_INSTALL = ${libusb-compat-0_1},' src/gcconfig.pri
     sed -i 's,^#LIBUSB_INCLUDE.*,LIBUSB_INCLUDE = ${libusb-compat-0_1.dev}/include,' src/gcconfig.pri
     sed -i 's,^#LIBUSB_LIBS.*,LIBUSB_LIBS = -L${libusb-compat-0_1}/lib -lusb,' src/gcconfig.pri
+    sed -i 's,#\(DEFINES += GC_WANT_R.*\),\1 ,' src/gcconfig.pri
   '';
 
   installPhase = ''
     runHook preInstall
 
     mkdir -p $out/bin
+    ls
+    ls src/
     cp src/GoldenCheetah $out/bin
     install -Dm644 "${desktopItem}/share/applications/"* -t $out/share/applications/
     install -Dm644 src/Resources/images/gc.png $out/share/pixmaps/goldencheetah.png
