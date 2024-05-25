From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] steam: fix cross compiling
Date: Sat, 25 May 2024 02:35:36 +0000
Message-ID: <314455.patch.71e5878d173d@nixpkgs.nixlore.dev>
In-Reply-To: <314455@nixpkgs.nixlore.dev>
References: <314455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314455/commits/71e5878d173d3f441bbb819bb80d9949fb8d22da
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/default.nix | 15 ++++++++++-----
 pkgs/games/steam/fhsenv.nix  |  4 ++--
 2 files changed, 12 insertions(+), 7 deletions(-)

diff --git a/pkgs/games/steam/default.nix b/pkgs/games/steam/default.nix
index 651c20491844..dc7967187d82 100644
--- a/pkgs/games/steam/default.nix
+++ b/pkgs/games/steam/default.nix
@@ -1,14 +1,19 @@
 { makeScopeWithSplicing', generateSplicesForMkScope
 , stdenv, buildFHSEnv, pkgsi686Linux, glxinfo
-}:
+, targetPlatform, buildPlatform, pkgsCross
+}@pkgs:
 
 let
+  isNative = targetPlatform == buildPlatform;
+  pkgsi686Linux = if isNative then pkgs.pkgsi686Linux else pkgsCross.gnu64.pkgsi686Linux;
+  buildFHSEnv = pkgs.buildFHSEnv.override { inherit pkgsi686Linux; };
+
   steamPackagesFun = self: let
     inherit (self) callPackage;
   in rec {
-    steamArch = if stdenv.hostPlatform.system == "x86_64-linux" then "amd64"
-                else if stdenv.hostPlatform.system == "i686-linux" then "i386"
-                else throw "Unsupported platform: ${stdenv.hostPlatform.system}";
+    steamArch = if targetPlatform.system == "x86_64-linux" then "amd64"
+                else if targetPlatform.system == "i686-linux" then "i386"
+                else throw "Unsupported platform: ${targetPlatform.system}";
 
     steam-runtime = callPackage ./runtime.nix { };
     steam-runtime-wrapped = callPackage ./runtime-wrapped.nix { };
@@ -22,7 +27,7 @@ let
         if self.steamArch == "amd64"
         then pkgsi686Linux.steamPackages.steam-runtime-wrapped
         else null;
-      inherit buildFHSEnv;
+      inherit buildFHSEnv pkgsi686Linux;
     };
     steam-fhsenv-small = steam-fhsenv.override { withGameSpecificLibraries = false; };
 
diff --git a/pkgs/games/steam/fhsenv.nix b/pkgs/games/steam/fhsenv.nix
index 559aee92c9f3..35991ab4d757 100644
--- a/pkgs/games/steam/fhsenv.nix
+++ b/pkgs/games/steam/fhsenv.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, writeShellScript, buildFHSEnv, steam, glxinfo-i686
+{ lib, stdenv, writeShellScript, buildFHSEnv, steam, glxinfo-i686, pkgsi686Linux
 , steam-runtime-wrapped, steam-runtime-wrapped-i686 ? null
 , extraPkgs ? pkgs: [ ] # extra packages to add to targetPkgs
 , extraLibraries ? pkgs: [ ] # extra packages to add to multiPkgs
@@ -296,7 +296,7 @@ in buildFHSEnv rec {
     exec steam ${extraArgs} "$@"
   '';
 
-  inherit privateTmp;
+  inherit privateTmp pkgsi686Linux;
 
   extraPreBwrapCmds = ''
     install -m 1777 -d /tmp/dumps
