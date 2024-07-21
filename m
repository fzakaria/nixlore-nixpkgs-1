From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] androidndkPkgs: Fix unsupported hardening flags
Date: Sun, 21 Jul 2024 01:00:03 +0000
Message-ID: <328791.patch.8d709fa3c65e@nixpkgs.nixlore.dev>
In-Reply-To: <328791@nixpkgs.nixlore.dev>
References: <328791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328791/commits/8d709fa3c65eb210b5e48c42edc13444eacf86ee
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got this error `clang-17: error: unsupported option '-fzero-call-used-regs=used-gpr' for target 'armv7-unknown-linux-android'`
---
 .../androidndk-pkgs/androidndk-pkgs.nix         |  3 ++-
 pkgs/development/androidndk-pkgs/default.nix    | 17 +++++++++++------
 2 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
index a8b172f4eb5d..ccf8b4591d38 100644
--- a/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
+++ b/pkgs/development/androidndk-pkgs/androidndk-pkgs.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, makeWrapper
 , runCommand, wrapBintoolsWith, wrapCCWith, autoPatchelfHook
-, buildAndroidndk, androidndk, targetAndroidndkPkgs
+, llvmPackages, buildAndroidndk, androidndk, targetAndroidndkPkgs
 }:
 
 let
@@ -63,6 +63,7 @@ rec {
     passthru = {
       inherit targetPrefix;
       isClang = true; # clang based cc, but bintools ld
+      inherit (llvmPackages.clang.cc) hardeningUnsupportedFlagsByTargetPlatform;
     };
     dontUnpack = true;
     dontBuild = true;
diff --git a/pkgs/development/androidndk-pkgs/default.nix b/pkgs/development/androidndk-pkgs/default.nix
index b11776acebf5..19ff487caac4 100644
--- a/pkgs/development/androidndk-pkgs/default.nix
+++ b/pkgs/development/androidndk-pkgs/default.nix
@@ -2,7 +2,7 @@
 }:
 
 let
-  makeNdkPkgs = ndkVersion:
+  makeNdkPkgs = ndkVersion: llvmPackages:
     let
       buildAndroidComposition = buildPackages.buildPackages.androidenv.composeAndroidPackages {
         includeNDK = true;
@@ -22,6 +22,10 @@ let
       inherit (pkgs)
         stdenv
         runCommand wrapBintoolsWith wrapCCWith;
+
+      # For hardeningUnsupportedFlagsByTargetPlatform
+      inherit llvmPackages;
+
       # buildPackages.foo rather than buildPackages.buildPackages.foo would work,
       # but for splicing messing up on infinite recursion for the variants we
       # *dont't* use. Using this workaround, but also making a test to ensure
@@ -33,9 +37,10 @@ let
 in
 
 {
-  "21" = makeNdkPkgs "21.0.6113669";
-  "23b" = makeNdkPkgs "23.1.7779620";
-  "24" = makeNdkPkgs "24.0.8215888";
-  "25" = makeNdkPkgs "25.2.9519653";
-  "26" = makeNdkPkgs "26.3.11579264";
+  "21" = makeNdkPkgs "21.0.6113669" pkgs.llvmPackages_14; # "9"
+  "23b" = makeNdkPkgs "23.1.7779620" pkgs.llvmPackages_14; # "12"
+  # Versions below 24 use a version not available in nixpkgs/old version which could be removed in the near future so use 14 for them as this is only used to get the hardening flags.
+  "24" = makeNdkPkgs "24.0.8215888" pkgs.llvmPackages_14;
+  "25" = makeNdkPkgs "25.2.9519653" pkgs.llvmPackages_14;
+  "26" = makeNdkPkgs "26.3.11579264" pkgs.llvmPackages_17;
 }
