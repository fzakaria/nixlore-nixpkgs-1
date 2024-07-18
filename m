From: "Matteo Pacini" <matteo@codecraft.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] augustus: darwin support
Date: Thu, 18 Jul 2024 23:25:47 +0000
Message-ID: <328285.patch.08c19b3b9e9c@nixpkgs.nixlore.dev>
In-Reply-To: <328285@nixpkgs.nixlore.dev>
References: <328285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328285/commits/08c19b3b9e9cfe6782e0b905050aa4ed793df2c6
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/augustus/darwin-fixes.patch | 41 ++++++++++++++++++++++++++
 pkgs/games/augustus/default.nix        | 27 +++++++++++++----
 2 files changed, 63 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/games/augustus/darwin-fixes.patch

diff --git a/pkgs/games/augustus/darwin-fixes.patch b/pkgs/games/augustus/darwin-fixes.patch
new file mode 100644
index 000000000000..0fc79b1f071d
--- /dev/null
+++ b/pkgs/games/augustus/darwin-fixes.patch
@@ -0,0 +1,41 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 0342181e9..d6d850a30 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -818,16 +818,14 @@ endif()
+ if(APPLE)
+     # generating a macOS icns file (see https://stackoverflow.com/a/20703594)
+     add_custom_command(OUTPUT ${PROJECT_SOURCE_DIR}/res/augustus.icns
+-        COMMAND mkdir -p augustus.iconset
+-        COMMAND sips -z 16 16    augustus_256.png --out augustus.iconset/icon_16x16.png
+-        COMMAND sips -z 32 32    augustus_256.png --out augustus.iconset/icon_16x16@2x.png
+-        COMMAND sips -z 32 32    augustus_256.png --out augustus.iconset/icon_32x32.png
+-        COMMAND sips -z 64 64    augustus_256.png --out augustus.iconset/icon_32x32@2x.png
+-        COMMAND sips -z 128 128  augustus_256.png --out augustus.iconset/icon_128x128.png
+-        COMMAND sips -z 256 256  augustus_256.png --out augustus.iconset/icon_128x128@2x.png
+-        COMMAND sips -z 256 256  augustus_256.png --out augustus.iconset/icon_256x256.png
+-        COMMAND sips -z 512 512  augustus_512.png --out augustus.iconset/icon_256x256@2x.png
+-        COMMAND iconutil -c icns augustus.iconset
++        COMMAND mkdir augustus.iconset
++        COMMAND convert augustus_256.png -resize 16x16 augustus.iconset/icon_16.png
++        COMMAND convert augustus_256.png -resize 32x32 augustus.iconset/icon_32.png
++        COMMAND convert augustus_256.png -resize 64x64 augustus.iconset/icon_64.png
++        COMMAND convert augustus_256.png -resize 128x128 augustus.iconset/icon_128.png
++        COMMAND cp augustus_256.png augustus.iconset/icon_256.png
++        COMMAND cp augustus_512.png augustus.iconset/icon_512.png
++        COMMAND png2icns augustus.icns augustus.iconset/icon_{16,32,64,128,256,512}.png
+         COMMAND rm -R augustus.iconset
+         WORKING_DIRECTORY ${PROJECT_SOURCE_DIR}/res)
+     set_source_files_properties(${PROJECT_SOURCE_DIR}/res/augustus.icns PROPERTIES
+diff --git a/cmake/FindSDL2_mixer.cmake b/cmake/FindSDL2_mixer.cmake
+index c3d0b84fe..3e9115dd5 100644
+--- a/cmake/FindSDL2_mixer.cmake
++++ b/cmake/FindSDL2_mixer.cmake
+@@ -75,7 +75,6 @@ ELSE()
+         PATH_SUFFIXES include include/SDL2
+         PATHS ${SDL2_SEARCH_PATHS}
+       )
+-      set(SDL2_MIXER_INCLUDE_DIR "${SDL2_MIXER_INCLUDE_DIR}/Headers")
+     endif()
+ 
+     if(NOT APPLE OR NOT EXISTS "${SDL2_MIXER_INCLUDE_DIR}/SDL_mixer.h")
diff --git a/pkgs/games/augustus/default.nix b/pkgs/games/augustus/default.nix
index 67ad7b967359..d86e822a04cb 100644
--- a/pkgs/games/augustus/default.nix
+++ b/pkgs/games/augustus/default.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, fetchFromGitHub, cmake, SDL2, SDL2_mixer, libpng }:
+{ lib, stdenv, fetchFromGitHub, cmake, SDL2, SDL2_mixer, libpng, darwin, libicns, imagemagick }:
 
 stdenv.mkDerivation rec {
   pname = "augustus";
@@ -11,16 +11,33 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-UWJmxirRJJqvL4ZSjBvFepeKVvL77+WMp4YdZuFNEkg=";
   };
 
-  nativeBuildInputs = [ cmake ];
-  buildInputs = [ SDL2 SDL2_mixer libpng ];
+  patches = [ ./darwin-fixes.patch ];
+
+  nativeBuildInputs = [ 
+    cmake 
+  ] ++ lib.optionals stdenv.isDarwin [
+    darwin.sigtool
+    libicns
+    imagemagick
+  ];
+
+  buildInputs = [ SDL2 SDL2_mixer libpng ] ++ lib.optionals stdenv.isDarwin [
+    darwin.apple_sdk.frameworks.Cocoa
+  ];
+
+  installPhase = lib.optionalString stdenv.isDarwin ''
+    runHook preInstall
+    mkdir -p $out/Applications
+    cp -r augustus.app $out/Applications/
+    runHook postInstall
+  '';
 
   meta = with lib; {
     description = "Open source re-implementation of Caesar III. Fork of Julius incorporating gameplay changes";
     mainProgram = "augustus";
     homepage = "https://github.com/Keriew/augustus";
     license = licenses.agpl3Only;
-    platforms = platforms.all;
-    broken = stdenv.isDarwin;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ Thra11 ];
   };
 }
