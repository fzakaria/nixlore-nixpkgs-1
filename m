From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] caprine-bin: fix inherit
Date: Thu, 03 Jul 2025 16:01:01 +0000
Message-ID: <422131.patch.782e7e7b221e@nixpkgs.nixlore.dev>
In-Reply-To: <422131@nixpkgs.nixlore.dev>
References: <422131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422131/commits/782e7e7b221ee6fa7b3dc6523299604d9d983b48
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

clps2-compiler: fix inherit

git-vendor: fix inherit

gn: fix inherit section

lorri: fix inherit section

nix-serve: fix inherit section

pridefetch: fix inherit section
---
 pkgs/by-name/ca/caprine-bin/build-from-appimage.nix | 4 ++--
 pkgs/by-name/ca/caprine-bin/build-from-dmg.nix      | 4 ++--
 pkgs/by-name/cl/clps2c-compiler/package.nix         | 2 +-
 pkgs/by-name/gi/git-vendor/package.nix              | 2 +-
 pkgs/by-name/gn/gn/generic.nix                      | 4 ++--
 pkgs/by-name/lo/lorri/package.nix                   | 2 +-
 pkgs/by-name/ni/nix-serve/package.nix               | 2 +-
 pkgs/by-name/pr/pridefetch/package.nix              | 2 +-
 8 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ca/caprine-bin/build-from-appimage.nix b/pkgs/by-name/ca/caprine-bin/build-from-appimage.nix
index 51307ae91d12..82f1ff8b61b8 100644
--- a/pkgs/by-name/ca/caprine-bin/build-from-appimage.nix
+++ b/pkgs/by-name/ca/caprine-bin/build-from-appimage.nix
@@ -4,7 +4,7 @@
   xorg,
   pname,
   version,
-  sha256,
+  hash,
   metaCommon ? { },
 }:
 
@@ -12,7 +12,7 @@ let
   src = fetchurl {
     url = "https://github.com/sindresorhus/caprine/releases/download/v${version}/Caprine-${version}.AppImage";
     name = "Caprine-${version}.AppImage";
-    inherit sha256;
+    inherit hash;
   };
   extracted = appimageTools.extractType2 { inherit pname version src; };
 in
diff --git a/pkgs/by-name/ca/caprine-bin/build-from-dmg.nix b/pkgs/by-name/ca/caprine-bin/build-from-dmg.nix
index dce0b0b6395f..279480c46014 100644
--- a/pkgs/by-name/ca/caprine-bin/build-from-dmg.nix
+++ b/pkgs/by-name/ca/caprine-bin/build-from-dmg.nix
@@ -5,7 +5,7 @@
   undmg,
   pname,
   version,
-  sha256,
+  hash,
   metaCommon ? { },
 }:
 
@@ -15,7 +15,7 @@ stdenvNoCC.mkDerivation {
   src = fetchurl {
     url = "https://github.com/sindresorhus/caprine/releases/download/v${version}/Caprine-${version}.dmg";
     name = "Caprine-${version}.dmg";
-    inherit sha256;
+    inherit hash;
   };
 
   sourceRoot = "Caprine.app";
diff --git a/pkgs/by-name/cl/clps2c-compiler/package.nix b/pkgs/by-name/cl/clps2c-compiler/package.nix
index 29336fa9b71c..4dc7fe9f1a18 100644
--- a/pkgs/by-name/cl/clps2c-compiler/package.nix
+++ b/pkgs/by-name/cl/clps2c-compiler/package.nix
@@ -17,7 +17,7 @@ let
       inherit owner;
       repo = "keystone";
       rev = keystone-rev;
-      sha256 = keystone-sha256;
+      hash = keystone-hash;
     }
   );
   keystone-override = keystone.overrideAttrs (old: {
diff --git a/pkgs/by-name/gi/git-vendor/package.nix b/pkgs/by-name/gi/git-vendor/package.nix
index 0617255fcf3b..73abd69f549e 100644
--- a/pkgs/by-name/gi/git-vendor/package.nix
+++ b/pkgs/by-name/gi/git-vendor/package.nix
@@ -19,7 +19,7 @@ stdenv.mkDerivation {
     owner = "brettlangdon";
     repo = "git-vendor";
     rev = "v${version}";
-    inherit sha256;
+    inherit hash;
   };
 
   outputs = [
diff --git a/pkgs/by-name/gn/gn/generic.nix b/pkgs/by-name/gn/gn/generic.nix
index 37f2fe251513..24dde880349a 100644
--- a/pkgs/by-name/gn/gn/generic.nix
+++ b/pkgs/by-name/gn/gn/generic.nix
@@ -14,7 +14,7 @@
   rev,
   revNum,
   version,
-  sha256,
+  hash,
 }:
 
 let
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
   src = fetchgit {
     # Note: The TAR-Archives (+archive/${rev}.tar.gz) are not deterministic!
     url = "https://gn.googlesource.com/gn";
-    inherit rev sha256;
+    inherit rev hash;
   };
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/lo/lorri/package.nix b/pkgs/by-name/lo/lorri/package.nix
index 39302b150dac..796852ea9635 100644
--- a/pkgs/by-name/lo/lorri/package.nix
+++ b/pkgs/by-name/lo/lorri/package.nix
@@ -25,7 +25,7 @@ in
     owner = "nix-community";
     repo = "lorri";
     rev = version;
-    inherit sha256;
+    inherit hash;
   };
 
   outputs = [
diff --git a/pkgs/by-name/ni/nix-serve/package.nix b/pkgs/by-name/ni/nix-serve/package.nix
index 4982777732df..f4a18dd8f336 100644
--- a/pkgs/by-name/ni/nix-serve/package.nix
+++ b/pkgs/by-name/ni/nix-serve/package.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "edolstra";
     repo = "nix-serve";
-    inherit rev sha256;
+    inherit rev hash;
   };
 
   patches = [
diff --git a/pkgs/by-name/pr/pridefetch/package.nix b/pkgs/by-name/pr/pridefetch/package.nix
index 4ddc3720f750..a33dd13e7f5c 100644
--- a/pkgs/by-name/pr/pridefetch/package.nix
+++ b/pkgs/by-name/pr/pridefetch/package.nix
@@ -16,7 +16,7 @@ let
     owner = "SpyHoodle";
     repo = "pridefetch";
     rev = "v" + version;
-    inherit sha256;
+    inherit hash;
   };
 in
 
