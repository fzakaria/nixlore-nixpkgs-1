From: "huantian" <davidtianli@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] tetrio-desktop: format with nixfmt
Date: Wed, 11 Sep 2024 21:03:38 +0000
Message-ID: <341251.patch.dfb10eff9edb@nixpkgs.nixlore.dev>
In-Reply-To: <341251@nixpkgs.nixlore.dev>
References: <341251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341251/commits/dfb10eff9edbd1c1ed771365463c1ac9875f8fd3
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/tetrio-desktop/package.nix    | 46 +++++++++----------
 .../by-name/te/tetrio-desktop/tetrio-plus.nix | 45 ++++++++++--------
 2 files changed, 49 insertions(+), 42 deletions(-)

diff --git a/pkgs/by-name/te/tetrio-desktop/package.nix b/pkgs/by-name/te/tetrio-desktop/package.nix
index 56e2f60acc86..a4e2e56a3e60 100644
--- a/pkgs/by-name/te/tetrio-desktop/package.nix
+++ b/pkgs/by-name/te/tetrio-desktop/package.nix
@@ -1,13 +1,14 @@
-{ stdenv
-, lib
-, fetchzip
-, dpkg
-, makeWrapper
-, callPackage
-, addDriverRunpath
-, electron
-, withTetrioPlus ? false
-, tetrio-plus ? null
+{
+  stdenv,
+  lib,
+  fetchzip,
+  dpkg,
+  makeWrapper,
+  callPackage,
+  addDriverRunpath,
+  electron,
+  withTetrioPlus ? false,
+  tetrio-plus ? null,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -27,19 +28,15 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase =
     let
       tetrio-plus' =
-        if tetrio-plus == null
-        then
-          callPackage ./tetrio-plus.nix
-            {
-              tetrio-src = finalAttrs.src;
-              tetrio-version = finalAttrs.version;
-            }
-        else tetrio-plus;
+        if tetrio-plus == null then
+          callPackage ./tetrio-plus.nix {
+            tetrio-src = finalAttrs.src;
+            tetrio-version = finalAttrs.version;
+          }
+        else
+          tetrio-plus;
 
-      asarPath =
-        if withTetrioPlus
-        then "${tetrio-plus'}/app.asar"
-        else "opt/TETR.IO/resources/app.asar";
+      asarPath = if withTetrioPlus then "${tetrio-plus'}/app.asar" else "opt/TETR.IO/resources/app.asar";
     in
     ''
       runHook preInstall
@@ -74,7 +71,10 @@ stdenv.mkDerivation (finalAttrs: {
       Play against friends and foes all over the world, or claim a spot on the leaderboards - the stacker future is yours!
     '';
     mainProgram = "tetrio";
-    maintainers = with lib.maintainers; [ wackbyte huantian ];
+    maintainers = with lib.maintainers; [
+      wackbyte
+      huantian
+    ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = [ lib.sourceTypes.binaryBytecode ];
   };
diff --git a/pkgs/by-name/te/tetrio-desktop/tetrio-plus.nix b/pkgs/by-name/te/tetrio-desktop/tetrio-plus.nix
index 9c12dd1b9a45..ee444b965f4e 100644
--- a/pkgs/by-name/te/tetrio-desktop/tetrio-plus.nix
+++ b/pkgs/by-name/te/tetrio-desktop/tetrio-plus.nix
@@ -1,20 +1,21 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, rustPlatform
-, rustc
-, wasm-pack
-, wasm-bindgen-cli
-, binaryen
-
-, fetchYarnDeps
-, yarn
-, fixup-yarn-lock
-, nodejs
-, asar
-
-, tetrio-src
-, tetrio-version
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  rustPlatform,
+  rustc,
+  wasm-pack,
+  wasm-bindgen-cli,
+  binaryen,
+
+  fetchYarnDeps,
+  yarn,
+  fixup-yarn-lock,
+  nodejs,
+  asar,
+
+  tetrio-src,
+  tetrio-version,
 }:
 
 let
@@ -76,7 +77,10 @@ let
       description = "Self contained toolkit for creating, editing, and previewing TPSE files";
       homepage = "https://gitlab.com/UniQMG/tpsecore";
       license = lib.licenses.mit;
-      maintainers = with lib.maintainers; [ huantian wackbyte ];
+      maintainers = with lib.maintainers; [
+        huantian
+        wackbyte
+      ];
       platforms = lib.platforms.linux;
     };
   };
@@ -160,7 +164,10 @@ stdenv.mkDerivation (finalAttrs: {
       # is a modified version of tetrio-desktop, which is unfree.
       lib.licenses.unfree
     ];
-    maintainers = with lib.maintainers; [ huantian wackbyte ];
+    maintainers = with lib.maintainers; [
+      huantian
+      wackbyte
+    ];
     platforms = lib.platforms.linux;
   };
 })
