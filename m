From: "Alexandre Cavalheiro S. Tiago da Silva" <contact@thewizard.link>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lmms: 1.2.2 -> 0-unstable-2025-01-28
Date: Tue, 28 Jan 2025 23:58:16 +0000
Message-ID: <377643.patch.1e6acfb058a0@nixpkgs.nixlore.dev>
In-Reply-To: <377643@nixpkgs.nixlore.dev>
References: <377643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377643/commits/1e6acfb058a0acbb5100f18441dd98dd94374e97
X-GitHub-Login: wizardlink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LMMS 1.2.2 is almost 5 years old and the software has undergone many
changes since then, unfortunately however, no branches or tags are being
made as the software progresses so we stay as close to git as possible.
---
 pkgs/applications/audio/lmms/default.nix      |  86 -------------
 ...tring-to-FindWine-for-replacement-in.patch |  38 ++++++
 pkgs/by-name/lm/lmms/package.nix              | 117 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   6 -
 4 files changed, 155 insertions(+), 92 deletions(-)
 delete mode 100644 pkgs/applications/audio/lmms/default.nix
 create mode 100644 pkgs/by-name/lm/lmms/0001-fix-add-unique-string-to-FindWine-for-replacement-in.patch
 create mode 100644 pkgs/by-name/lm/lmms/package.nix

diff --git a/pkgs/applications/audio/lmms/default.nix b/pkgs/applications/audio/lmms/default.nix
deleted file mode 100644
index d4c45a283603..000000000000
--- a/pkgs/applications/audio/lmms/default.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  pkg-config,
-  alsa-lib ? null,
-  carla ? null,
-  fftwFloat,
-  fltk13,
-  fluidsynth ? null,
-  lame ? null,
-  libgig ? null,
-  libjack2 ? null,
-  libpulseaudio ? null,
-  libsamplerate,
-  libsoundio ? null,
-  libsndfile,
-  libvorbis ? null,
-  portaudio ? null,
-  qtbase,
-  qtx11extras,
-  qttools,
-  SDL ? null,
-  mkDerivation,
-}:
-
-mkDerivation rec {
-  pname = "lmms";
-  version = "1.2.2";
-
-  src = fetchFromGitHub {
-    owner = "LMMS";
-    repo = "lmms";
-    rev = "v${version}";
-    sha256 = "006hwv1pbh3y5whsxkjk20hsbgwkzr4dawz43afq1gil69y7xpda";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    cmake
-    qttools
-    pkg-config
-  ];
-
-  buildInputs = [
-    carla
-    alsa-lib
-    fftwFloat
-    fltk13
-    fluidsynth
-    lame
-    libgig
-    libjack2
-    libpulseaudio
-    libsamplerate
-    libsndfile
-    libsoundio
-    libvorbis
-    portaudio
-    qtbase
-    qtx11extras
-    SDL # TODO: switch to SDL2 in the next version
-  ];
-
-  patches = [
-    (fetchpatch {
-      url = "https://raw.githubusercontent.com/archlinux/svntogit-community/cf64acc45e3264c6923885867e2dbf8b7586a36b/trunk/lmms-carla-export.patch";
-      sha256 = "sha256-wlSewo93DYBN2PvrcV58dC9kpoo9Y587eCeya5OX+j4=";
-    })
-  ];
-
-  cmakeFlags = [ "-DWANT_QT5=ON" ];
-
-  meta = with lib; {
-    description = "DAW similar to FL Studio (music production software)";
-    mainProgram = "lmms";
-    homepage = "https://lmms.io";
-    license = licenses.gpl2Plus;
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-    ];
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/by-name/lm/lmms/0001-fix-add-unique-string-to-FindWine-for-replacement-in.patch b/pkgs/by-name/lm/lmms/0001-fix-add-unique-string-to-FindWine-for-replacement-in.patch
new file mode 100644
index 000000000000..a815301f3449
--- /dev/null
+++ b/pkgs/by-name/lm/lmms/0001-fix-add-unique-string-to-FindWine-for-replacement-in.patch
@@ -0,0 +1,38 @@
+From 9d05021c4e9370f7e1b8c7595a18ae2b98895a60 Mon Sep 17 00:00:00 2001
+From: "Alexandre Cavalheiro S. Tiago da Silva" <contact@thewizard.link>
+Date: Tue, 28 Jan 2025 18:36:47 -0300
+Subject: [PATCH] fix!: add unique string to FindWine for replacement in nixos
+
+---
+ cmake/modules/FindWine.cmake | 8 ++++++++
+ 1 file changed, 8 insertions(+)
+
+diff --git a/cmake/modules/FindWine.cmake b/cmake/modules/FindWine.cmake
+index eeef8d9c2..c04ee4a35 100644
+--- a/cmake/modules/FindWine.cmake
++++ b/cmake/modules/FindWine.cmake
+@@ -13,6 +13,13 @@
+ #  WINE_64_FLAGS - 64-bit linker flags
+ #
+ 
++set(WINE_INCLUDE_DIR @WINE_LOCATION@/include)
++set(WINE_BUILD @WINE_LOCATION@/bin/winebuild)
++set(WINE_CXX @WINE_LOCATION@/bin/wineg++)
++set(WINE_GCC @WINE_LOCATION@/bin/winegcc)
++set(WINE_32_LIBRARY_DIRS @WINE_LOCATION@/lib/wine/i386-unix)
++set(WINE_64_LIBRARY_DIRS @WINE_LOCATION@/lib/wine/x86_64-windows)
++
+ MACRO(_findwine_find_flags output expression result)
+ 	STRING(REPLACE " " ";" WINEBUILD_FLAGS "${output}")
+ 	FOREACH(FLAG ${WINEBUILD_FLAGS})
+@@ -32,6 +39,7 @@ ENDMACRO()
+ 
+ # Prefer newest wine first
+ list(APPEND WINE_LOCATIONS
++	@WINE_LOCATION@
+ 	/opt/wine-staging
+ 	/opt/wine-devel
+ 	/opt/wine-stable
+-- 
+2.47.1
+
diff --git a/pkgs/by-name/lm/lmms/package.nix b/pkgs/by-name/lm/lmms/package.nix
new file mode 100644
index 000000000000..14220de4452f
--- /dev/null
+++ b/pkgs/by-name/lm/lmms/package.nix
@@ -0,0 +1,117 @@
+{
+  SDL2,
+  alsa-lib,
+  carla,
+  cmake,
+  fetchFromGitHub,
+  fftwFloat,
+  fltk,
+  fluidsynth,
+  glibc_multi,
+  lame,
+  lib,
+  libgig,
+  libjack2,
+  libogg,
+  libpulseaudio,
+  libsForQt5,
+  libsamplerate,
+  libsndfile,
+  libsoundio,
+  libvorbis,
+  lilv,
+  lv2,
+  perl540,
+  perl540Packages,
+  pkg-config,
+  portaudio,
+  qt5,
+  sndio,
+  stdenv,
+  substitute,
+  suil,
+  wineWowPackages,
+  withOptionals ? false,
+}:
+
+let
+  winePackage = if lib.isDerivation wineWowPackages then wineWowPackages else wineWowPackages.minimal;
+in
+stdenv.mkDerivation {
+  pname = "lmms";
+  version = "0-unstable-2025-01-28";
+
+  src = fetchFromGitHub {
+    owner = "LMMS";
+    repo = "lmms";
+    rev = "2c674eca3accbc6dab6f5aacbf34f7bd85af767e";
+    sha256 = "sha256-jq3Wog5BHBWIq5iLEBrHWIvYSzmKsCdb63Nu7j9kJRY=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    libsForQt5.qt5.qttools
+    pkg-config
+    qt5.wrapQtAppsHook
+  ];
+
+  buildInputs =
+    [
+      fftwFloat
+      libsForQt5.qt5.qtbase
+      libsForQt5.qt5.qtx11extras
+      libsamplerate
+      libsndfile
+    ]
+    ++ lib.optionals withOptionals [
+      SDL2
+      alsa-lib
+      carla
+      fltk
+      fluidsynth
+      glibc_multi
+      lame
+      libgig
+      libjack2
+      libogg
+      libpulseaudio
+      libsoundio
+      libvorbis
+      lilv
+      lv2
+      perl540
+      perl540Packages.ListMoreUtils
+      perl540Packages.XMLParser
+      portaudio
+      sndio
+      suil
+      winePackage
+    ];
+
+  patches = lib.optionals withOptionals [
+    (substitute {
+      src = ./0001-fix-add-unique-string-to-FindWine-for-replacement-in.patch;
+      substitutions = [
+        "--replace-fail"
+        "@WINE_LOCATION@"
+        winePackage
+      ];
+    })
+  ];
+
+  cmakeFlags = lib.optionals withOptionals [
+    "-DWANT_WEAKJACK=OFF"
+  ];
+
+  meta = with lib; {
+    description = "DAW similar to FL Studio (music production software)";
+    mainProgram = "lmms";
+    homepage = "https://lmms.io";
+    license = licenses.gpl2Plus;
+    platforms = [
+      "x86_64-linux"
+    ];
+    maintainers = with maintainers; [ wizardlink ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2984ac2075d4..76639df02408 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14218,12 +14218,6 @@ with pkgs;
 
   linphone = libsForQt5.callPackage ../applications/networking/instant-messengers/linphone { };
 
-  lmms = libsForQt5.callPackage ../applications/audio/lmms {
-    lame = null;
-    libsoundio = null;
-    portaudio = null;
-  };
-
   luminanceHDR = libsForQt5.callPackage ../applications/graphics/luminance-hdr { };
 
   luddite = with python3Packages; toPythonApplication luddite;
