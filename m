From: "MilesCranmer" <miles.cranmer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/39] clean up improper import of runCommand
Date: Fri, 07 Jun 2024 04:07:06 +0000
Message-ID: <317900.patch.157708305674@nixpkgs.nixlore.dev>
In-Reply-To: <317900@nixpkgs.nixlore.dev>
References: <317900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317900/commits/157708305674c3b3774ace3523728851c98f3d81
X-GitHub-Login: MilesCranmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/julia/generic.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/julia/generic.nix b/pkgs/development/compilers/julia/generic.nix
index 2c5be968228e..2caaba50463c 100644
--- a/pkgs/development/compilers/julia/generic.nix
+++ b/pkgs/development/compilers/julia/generic.nix
@@ -3,10 +3,6 @@
 , patches
 }:
 
-let
-  pkgs = import <nixpkgs> {};
-in
-
 { lib
 , stdenv
 , fetchurl
@@ -22,6 +18,7 @@ in
 , curl
 , xcbuild
 , darwin
+, runCommand
 }:
 
 stdenv.mkDerivation rec {
@@ -47,11 +44,11 @@ stdenv.mkDerivation rec {
   ] ++ lib.optionals stdenv.isDarwin [
     unzip
     curl
-    xcbuild
   ];
 
   buildInputs = [
     libxml2
+    xcbuild
   ];
 
   dontUseCmakeConfigure = true;
@@ -65,15 +62,15 @@ stdenv.mkDerivation rec {
     "prefix=$(out)"
   ] ++ lib.optionals stdenv.isDarwin (
     let
-      macosProductVersion = pkgs.runCommand "macos-product-version" { } ''
+      macosProductVersion = runCommand "macos-product-version" { } ''
         echo "Running sw_vers..."
         echo -n $(${darwin.DarwinTools}/bin/sw_vers -productVersion) > $out
         echo "macOS product version: $(cat $out)"
       '';
       macosProductVersionStr = builtins.readFile "${macosProductVersion}";
-      macosPlatformVersion = pkgs.runCommand "macos-platform-version" { } ''
+      macosPlatformVersion = runCommand "macos-platform-version" { } ''
         echo "Running xcrun..."
-        echo -n $(${pkgs.xcbuild}/bin/xcrun --show-sdk-version) > $out
+        echo -n $(${xcbuild}/bin/xcrun --show-sdk-version) > $out
         echo "macOS platform version: $(cat $out)"
       '';
       macosPlatformVersionStr = builtins.readFile "${macosPlatformVersion}";
