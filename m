From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nix: simplify conditional overrides for boehmgc and aws-sdk-cpp
Date: Tue, 10 Dec 2024 06:23:37 +0000
Message-ID: <363834.patch.68ac674082bc@nixpkgs.nixlore.dev>
In-Reply-To: <363834@nixpkgs.nixlore.dev>
References: <363834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363834/commits/68ac674082bce1626a8334b3ab4bf92a8779083f
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index a4598e233cd9..b88fbeb4cba9 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -1,13 +1,11 @@
 { lib
 , config
-, stdenv
 , aws-sdk-cpp
 , boehmgc
 , callPackage
 , fetchFromGitHub
 , fetchpatch2
 , runCommand
-, buildPackages
 , Security
 
 , storeDir ? "/nix/store"
@@ -15,9 +13,9 @@
 , confDir ? "/etc"
 }:
 let
-  boehmgc-nix_2_3 = boehmgc.override { enableLargeConfig = true; };
-
-  boehmgc-nix = boehmgc-nix_2_3.overrideAttrs (drv: {
+  boehmgc-nix = boehmgc.override {
+    enableLargeConfig = true;
+  }.overrideAttrs (drv: {
     patches = (drv.patches or [ ]) ++ [
       # Part of the GC solution in https://github.com/NixOS/nix/pull/4944
       ./patches/boehmgc-coroutine-sp-fallback.patch
@@ -90,7 +88,7 @@ let
       {
         inherit Security storeDir stateDir confDir;
         boehmgc = boehmgc-nix;
-        aws-sdk-cpp = if lib.versionAtLeast args.version "2.12pre" then aws-sdk-cpp-nix else aws-sdk-cpp-old-nix;
+        aws-sdk-cpp = aws-sdk-cpp-nix;
       };
 
   # https://github.com/NixOS/nix/pull/7585
@@ -142,7 +140,10 @@ in lib.makeExtensible (self: ({
     ];
     self_attribute_name = "nix_2_3";
     maintainers = with lib.maintainers; [ flokli ];
-  }).override { boehmgc = boehmgc-nix_2_3; }).overrideAttrs {
+  }).override {
+    boehmgc = boehmgc.override { enableLargeConfig = true; };
+    aws-sdk-cpp = aws-sdk-cpp-old-nix;
+  }).overrideAttrs {
     # https://github.com/NixOS/nix/issues/10222
     # spurious test/add.sh failures
     enableParallelChecking = false;
