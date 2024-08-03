From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] photoqt: move to pkgs/by-name, format
Date: Sat, 03 Aug 2024 23:17:50 +0000
Message-ID: <332100.patch.0eedcb2eb046@nixpkgs.nixlore.dev>
In-Reply-To: <332100@nixpkgs.nixlore.dev>
References: <332100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332100/commits/0eedcb2eb0462808023694ee4d93f7e80798c97f
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/graphics/photoqt/default.nix | 87 -------------------
 pkgs/by-name/ph/photoqt/package.nix           | 76 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |  4 +-
 3 files changed, 79 insertions(+), 88 deletions(-)
 delete mode 100644 pkgs/applications/graphics/photoqt/default.nix
 create mode 100644 pkgs/by-name/ph/photoqt/package.nix

diff --git a/pkgs/applications/graphics/photoqt/default.nix b/pkgs/applications/graphics/photoqt/default.nix
deleted file mode 100644
index e3c8ce53bbd2..000000000000
--- a/pkgs/applications/graphics/photoqt/default.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{ lib
-, stdenv
-, fetchurl
-, cmake
-, extra-cmake-modules
-, qttools
-, wrapQtAppsHook
-, exiv2
-, graphicsmagick
-, libarchive
-, libraw
-, mpv
-, poppler
-, pugixml
-, qtbase
-, qtcharts
-, qtdeclarative
-, qtimageformats
-, qtlocation
-, qtmultimedia
-, qtpositioning
-, qtsvg
-, zxing-cpp
-, qtwayland
-}:
-
-stdenv.mkDerivation rec {
-  pname = "photoqt";
-  version = "4.5";
-
-  src = fetchurl {
-    url = "https://photoqt.org/pkgs/photoqt-${version}.tar.gz";
-    hash = "sha256-QFziMNRhiM4LaNJ8RkJ0iCq/8J82wn0F594qJeSN3Lw=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    qttools
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    exiv2
-    graphicsmagick
-    libarchive
-    libraw
-    mpv
-    poppler
-    pugixml
-    qtbase
-    qtcharts
-    qtdeclarative
-    qtimageformats
-    qtlocation
-    qtmultimedia
-    qtpositioning
-    qtsvg
-    zxing-cpp
-  ] ++ lib.optionals stdenv.isLinux [
-    qtwayland
-  ];
-
-  cmakeFlags = [
-    (lib.cmakeBool "DEVIL" false)
-    (lib.cmakeBool "CHROMECAST" false)
-    (lib.cmakeBool "FREEIMAGE" false)
-    (lib.cmakeBool "IMAGEMAGICK" false)
-  ];
-
-  env.MAGICK_LOCATION = "${graphicsmagick}/include/GraphicsMagick";
-
-  postInstall = lib.optionalString stdenv.isDarwin ''
-    mkdir -p $out/Applications
-    mv $out/bin/photoqt.app $out/Applications
-    makeWrapper $out/{Applications/photoqt.app/Contents/MacOS,bin}/photoqt
-  '';
-
-  meta = {
-    description = "Simple, yet powerful and good looking image viewer";
-    homepage = "https://photoqt.org/";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "photoqt";
-    maintainers = with lib.maintainers; [ wegank ];
-    platforms = lib.platforms.unix;
-  };
-}
diff --git a/pkgs/by-name/ph/photoqt/package.nix b/pkgs/by-name/ph/photoqt/package.nix
new file mode 100644
index 000000000000..7401d49539bb
--- /dev/null
+++ b/pkgs/by-name/ph/photoqt/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  cmake,
+  extra-cmake-modules,
+  exiv2,
+  graphicsmagick,
+  libarchive,
+  libraw,
+  mpv,
+  pugixml,
+  qt6,
+  qt6Packages,
+  zxing-cpp,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "photoqt";
+  version = "4.5";
+
+  src = fetchurl {
+    url = "https://photoqt.org/pkgs/photoqt-${version}.tar.gz";
+    hash = "sha256-QFziMNRhiM4LaNJ8RkJ0iCq/8J82wn0F594qJeSN3Lw=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    qt6.qttools
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    exiv2
+    graphicsmagick
+    libarchive
+    libraw
+    mpv
+    pugixml
+    qt6.qtbase
+    qt6.qtcharts
+    qt6.qtdeclarative
+    qt6.qtimageformats
+    qt6.qtlocation
+    qt6.qtmultimedia
+    qt6.qtpositioning
+    qt6.qtsvg
+    qt6Packages.poppler
+    zxing-cpp
+  ] ++ lib.optionals stdenv.isLinux [ qt6.qtwayland ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "DEVIL" false)
+    (lib.cmakeBool "CHROMECAST" false)
+    (lib.cmakeBool "FREEIMAGE" false)
+    (lib.cmakeBool "IMAGEMAGICK" false)
+  ];
+
+  env.MAGICK_LOCATION = "${graphicsmagick}/include/GraphicsMagick";
+
+  postInstall = lib.optionalString stdenv.isDarwin ''
+    mkdir -p $out/Applications
+    mv $out/bin/photoqt.app $out/Applications
+    makeWrapper $out/{Applications/photoqt.app/Contents/MacOS,bin}/photoqt
+  '';
+
+  meta = {
+    description = "Simple, yet powerful and good looking image viewer";
+    homepage = "https://photoqt.org/";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "photoqt";
+    maintainers = with lib.maintainers; [ wegank ];
+    platforms = lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 543c60b3298e..2140c8cdf6e6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -33076,7 +33076,9 @@ with pkgs;
 
   phantomsocks = callPackage ../tools/networking/phantomsocks { };
 
-  photoqt = qt6Packages.callPackage ../applications/graphics/photoqt { };
+  photoqt = callPackage ../by-name/ph/photoqt/package.nix {
+    stdenv = if stdenv.isDarwin then overrideSDK stdenv "11.0" else stdenv;
+  };
 
   photoflare = libsForQt5.callPackage ../applications/graphics/photoflare { };
 
