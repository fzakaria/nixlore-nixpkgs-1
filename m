From: "rein" <manavrj.07@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] extempore: formatting fix
Date: Wed, 15 Jan 2025 09:25:28 +0000
Message-ID: <373998.patch.fe819ead8673@nixpkgs.nixlore.dev>
In-Reply-To: <373998@nixpkgs.nixlore.dev>
References: <373998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/373998/commits/fe819ead86734fbbffcd664f4b01dd69123436a0
X-GitHub-Login: qxrein
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/extempore/default.nix           | 59 +++++++++++--------
 1 file changed, 34 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/compilers/extempore/default.nix b/pkgs/development/compilers/extempore/default.nix
index 46910f79dc6e..cfbf84b5fc6c 100644
--- a/pkgs/development/compilers/extempore/default.nix
+++ b/pkgs/development/compilers/extempore/default.nix
@@ -1,20 +1,21 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, fetchurl
-, writeText
-, cmake
-, pkg-config
-, pcre
-, libuv
-, portaudio
-, boost
-, zlib
-, python3
-, libffi
-, xorg
-, mesa
-, libGL
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  writeText,
+  cmake,
+  pkg-config,
+  pcre,
+  libuv,
+  portaudio,
+  boost,
+  zlib,
+  python3,
+  libffi,
+  xorg,
+  mesa, # Mesa for OpenGL support
+  libGL, # Added explicit libGL dependency
 }:
 let
   llvm-patch = writeText "llvm-3.8.0-extempore.patch" ''
@@ -80,8 +81,15 @@ let
     patches = [ llvm-patch ];
     patchFlags = [ "-p0" ];
 
-    nativeBuildInputs = [ cmake pkg-config python3 ];
-    buildInputs = [ zlib libffi ];
+    nativeBuildInputs = [
+      cmake
+      pkg-config
+      python3
+    ];
+    buildInputs = [
+      zlib
+      libffi
+    ];
 
     cmakeFlags = [
       "-DCMAKE_BUILD_TYPE=Release"
@@ -122,7 +130,8 @@ let
     enableParallelBuilding = true;
   };
 
-in stdenv.mkDerivation rec {
+in
+stdenv.mkDerivation rec {
   pname = "extempore";
   version = "0.8.9";
 
@@ -147,7 +156,7 @@ in stdenv.mkDerivation rec {
     boost
     zlib
     mesa
-    libGL
+    libGL # Added explicit libGL dependency
     xorg.libX11
     xorg.libXext
     xorg.libXrandr
@@ -172,12 +181,12 @@ in stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
-  meta = with lib; {
+  meta = {
     description = "A cyber-physical programming environment for live coding";
     homepage = "https://extemporelang.github.io/";
-    license = licenses.bsd2;
-    maintainers = with maintainers; [ qxrein ];
-    platforms = platforms.unix;
+    license = lib.licenses.bsd2;
+    maintainers = [ lib.maintainers.qxrein ];
+    platforms = lib.platforms.unix;
     mainProgram = "extempore";
   };
 }
