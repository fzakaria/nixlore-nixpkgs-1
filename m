From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] openclonk: cleanup
Date: Sat, 03 May 2025 10:40:43 +0000
Message-ID: <403871.patch.1173897ec5b0@nixpkgs.nixlore.dev>
In-Reply-To: <403871@nixpkgs.nixlore.dev>
References: <403871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403871/commits/1173897ec5b0832d2093b68b8988544332461914
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openclonk/package.nix | 61 +++++++++++++++------------
 1 file changed, 34 insertions(+), 27 deletions(-)

diff --git a/pkgs/by-name/op/openclonk/package.nix b/pkgs/by-name/op/openclonk/package.nix
index aec87ac14830..373be399769d 100644
--- a/pkgs/by-name/op/openclonk/package.nix
+++ b/pkgs/by-name/op/openclonk/package.nix
@@ -1,27 +1,36 @@
 {
   lib,
   stdenv,
+
+  # sources
   fetchurl,
   fetchFromGitHub,
   fetchDebianPatch,
+
+  # nativeBuildInputs
   cmake,
   pkg-config,
-  SDL2,
-  libvorbis,
-  libogg,
-  libjpeg,
-  libpng,
+
+  gcc-unwrapped,
+
+  # buildInputs
+  curl,
+  freealut,
   freetype,
   glew,
-  tinyxml,
-  openal,
+  libb2,
   libepoxy,
-  curl,
-  freealut,
+  libjpeg,
+  libogg,
+  libpng,
+  libvorbis,
+  openal,
   readline,
-  libb2,
-  gcc-unwrapped,
-  enableSoundtrack ? false, # Enable the "Open Clonk Soundtrack - Explorers Journey" by David Oerther
+  SDL2,
+  tinyxml,
+
+  # Enable the "Open Clonk Soundtrack - Explorers Journey" by David Oerther
+  enableSoundtrack ? false,
 }:
 
 let
@@ -53,11 +62,9 @@ stdenv.mkDerivation {
 
   enableParallelInstalling = false;
 
-  postInstall =
-    ''''
-    + lib.optionalString enableSoundtrack ''
-      ln -sv ${soundtrack_src} $out/share/games/openclonk/Music.ocg
-    '';
+  postInstall = lib.optionalString enableSoundtrack ''
+    ln -sv ${soundtrack_src} $out/share/games/openclonk/Music.ocg
+  '';
 
   nativeBuildInputs = [
     cmake
@@ -65,20 +72,20 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    SDL2
-    libvorbis
-    libogg
-    libjpeg
-    libpng
+    curl
+    freealut
     freetype
     glew
-    tinyxml
-    openal
-    freealut
+    libb2
     libepoxy
-    curl
+    libjpeg
+    libogg
+    libpng
+    libvorbis
+    openal
     readline
-    libb2
+    SDL2
+    tinyxml
   ];
 
   cmakeFlags = [
