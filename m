From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/40] simavr: format with nixpkgs-fmt
Date: Sat, 02 Dec 2023 01:52:21 +0000
Message-ID: <271568.patch.c6850dbcecce@nixpkgs.nixlore.dev>
In-Reply-To: <271568@nixpkgs.nixlore.dev>
References: <271568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/271568/commits/c6850dbceccec06bb7f786c525e26dac65e73d21
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/simavr/default.nix | 42 +++++++++++++++--------
 1 file changed, 27 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/tools/simavr/default.nix b/pkgs/development/tools/simavr/default.nix
index db3f9e6664e1..7d2d2055c6d6 100644
--- a/pkgs/development/tools/simavr/default.nix
+++ b/pkgs/development/tools/simavr/default.nix
@@ -1,17 +1,29 @@
-{ lib, stdenv, makeSetupHook, fetchFromGitHub, libelf, which, pkg-config, freeglut
-, avrgcc, avrlibc
-, libGLU, libGL
-, GLUT }:
+{ lib
+, stdenv
+, makeSetupHook
+, fetchFromGitHub
+, libelf
+, which
+, pkg-config
+, freeglut
+, avrgcc
+, avrlibc
+, libGLU
+, libGL
+, GLUT
+}:
 
 let
-  setupHookDarwin = makeSetupHook {
-    name = "darwin-avr-gcc-hook";
-    substitutions = {
-      darwinSuffixSalt = stdenv.cc.suffixSalt;
-      avrSuffixSalt = avrgcc.suffixSalt;
-    };
-  } ./setup-hook-darwin.sh;
-in stdenv.mkDerivation rec {
+  setupHookDarwin = makeSetupHook
+    {
+      name = "darwin-avr-gcc-hook";
+      substitutions = {
+        darwinSuffixSalt = stdenv.cc.suffixSalt;
+        avrSuffixSalt = avrgcc.suffixSalt;
+      };
+    } ./setup-hook-darwin.sh;
+in
+stdenv.mkDerivation rec {
   pname = "simavr";
   version = "1.7";
 
@@ -45,9 +57,9 @@ in stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "A lean and mean Atmel AVR simulator";
-    homepage    = "https://github.com/buserror/simavr";
-    license     = licenses.gpl3;
-    platforms   = platforms.unix;
+    homepage = "https://github.com/buserror/simavr";
+    license = licenses.gpl3;
+    platforms = platforms.unix;
     maintainers = with maintainers; [ goodrone ];
   };
 
