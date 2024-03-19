From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/67] Avoid top-level `with ...;` in pkgs/development/haskell-modules/configuration-arm.nix
Date: Tue, 19 Mar 2024 23:07:20 +0000
Message-ID: <297289.patch.79cfcdae50ed@nixpkgs.nixlore.dev>
In-Reply-To: <297289@nixpkgs.nixlore.dev>
References: <297289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/297289/commits/79cfcdae50ed3d8a36e4ca90dc8d2e188f314aec
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-arm.nix        | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-arm.nix b/pkgs/development/haskell-modules/configuration-arm.nix
index 5a9f923ad00e..be21f5388e2c 100644
--- a/pkgs/development/haskell-modules/configuration-arm.nix
+++ b/pkgs/development/haskell-modules/configuration-arm.nix
@@ -22,10 +22,16 @@
 { pkgs, haskellLib }:
 
 let
-  inherit (pkgs) lib;
-in
+  inherit (pkgs.lib) groupBy optionalAttrs;
 
-with haskellLib;
+  inherit (haskellLib)
+    doDistribute
+    dontCheck
+    dontHaddock
+    overrideCabal
+    triggerRebuild
+    ;
+in
 
 self: super: {
   # COMMON ARM OVERRIDES
@@ -43,7 +49,7 @@ self: super: {
     librarySystemDepends = librarySystemDepends ++ [pkgs.wiringpi];
   }) super.wiringPi;
 
-} // lib.optionalAttrs pkgs.stdenv.hostPlatform.isAarch64 {
+} // optionalAttrs pkgs.stdenv.hostPlatform.isAarch64 {
   # AARCH64-SPECIFIC OVERRIDES
 
   # Corrupted store path https://github.com/NixOS/nixpkgs/pull/272097#issuecomment-1848414265
@@ -121,7 +127,7 @@ self: super: {
   hls-rename-plugin = dontCheck super.hls-rename-plugin;
   hls-fourmolu-plugin = dontCheck super.hls-fourmolu-plugin;
   hls-floskell-plugin = dontCheck super.hls-floskell-plugin;
-} // lib.optionalAttrs pkgs.stdenv.hostPlatform.isAarch32 {
+} // optionalAttrs pkgs.stdenv.hostPlatform.isAarch32 {
   # AARCH32-SPECIFIC OVERRIDES
 
   # KAT/ECB/D2 test segfaults on armv7l
