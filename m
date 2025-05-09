From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] crystal: set SOURCE_DATE_EPOCH with src/SOURCE_DATE_EPOCH
Date: Fri, 09 May 2025 10:39:23 +0000
Message-ID: <405533.patch.d7c3f3824b64@nixpkgs.nixlore.dev>
In-Reply-To: <405533@nixpkgs.nixlore.dev>
References: <405533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405533/commits/d7c3f3824b64e4a09463df7342454404e1ed120e
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To fix `crystal --version` displayed timestamp
---
 pkgs/development/compilers/crystal/default.nix | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index f87a4a0ab37d..88cbd8aaab75 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -96,6 +96,7 @@ let
         "docs"
         "release=1"
       ],
+      hasEpochFile ? true, # Available since 1.13.0 https://github.com/crystal-lang/crystal/pull/14574
     }:
     stdenv.mkDerivation (finalAttrs: {
       pname = "crystal";
@@ -164,12 +165,16 @@ let
         '';
 
       # Defaults are 4
-      preBuild = ''
-        export CRYSTAL_WORKERS=$NIX_BUILD_CORES
-        export threads=$NIX_BUILD_CORES
-        export CRYSTAL_CACHE_DIR=$TMP
-        export MACOSX_DEPLOYMENT_TARGET=10.11
-      '';
+      preBuild =
+        ''
+          export CRYSTAL_WORKERS=$NIX_BUILD_CORES
+          export threads=$NIX_BUILD_CORES
+          export CRYSTAL_CACHE_DIR=$TMP
+          export MACOSX_DEPLOYMENT_TARGET=10.11
+        ''
+        + lib.optionalString hasEpochFile ''
+          export SOURCE_DATE_EPOCH="$(<src/SOURCE_DATE_EPOCH)"
+        '';
 
       strictDeps = true;
       nativeBuildInputs = [
@@ -299,6 +304,7 @@ rec {
     sha256 = "sha256-BBEDWqFtmFUNj0kuGBzv71YHO3KjxV4d2ySTCD4HhLc=";
     binary = binaryCrystal_1_10;
     llvmPackages = llvmPackages_15;
+    hasEpochFile = false;
   };
 
   crystal_1_14 = generic {
