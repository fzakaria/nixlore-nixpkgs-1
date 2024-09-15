From: "Ali Rizvi" <perm-iterate-0b@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lxqt-build-tools: cleanup drv + nixfmt-rfc-style
Date: Sun, 15 Sep 2024 00:11:13 +0000
Message-ID: <341934.patch.bf429e57dc2c@nixpkgs.nixlore.dev>
In-Reply-To: <341934@nixpkgs.nixlore.dev>
References: <341934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341934/commits/bf429e57dc2c169da223548faf23fdbebd965636
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lxqt/lxqt-build-tools/default.nix         | 64 ++++++++++---------
 1 file changed, 33 insertions(+), 31 deletions(-)

diff --git a/pkgs/desktops/lxqt/lxqt-build-tools/default.nix b/pkgs/desktops/lxqt/lxqt-build-tools/default.nix
index 418738f5853b..c7f7e9dac1d1 100644
--- a/pkgs/desktops/lxqt/lxqt-build-tools/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-build-tools/default.nix
@@ -1,42 +1,41 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, pkg-config
-, pcre
-, qtbase
-, glib
-, perl
-, wrapQtAppsHook
-, gitUpdater
-, version ? "2.0.0"
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  pcre,
+  qtbase,
+  glib,
+  perl,
+  wrapQtAppsHook,
+  gitUpdater,
+  version ? "2.0.0",
 }:
-
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "lxqt-build-tools";
   inherit version;
 
+  setupHook = ./setup-hook.sh;
+  passthru.updateScript = gitUpdater { };
+
   src = fetchFromGitHub {
     owner = "lxqt";
-    repo = pname;
+    repo = finalAttrs.pname;
     rev = version;
-    hash = {
-      "0.13.0" = "sha256-4/hVlEdqqqd6CNitCRkIzsS1R941vPJdirIklp4acXA=";
-      "2.0.0" = "sha256-ZFvnIumP03Mp+4OHPe1yMVsSYhMmYUY1idJGCAy5IhA=";
-    }."${version}";
+    hash =
+      {
+        "0.13.0" = "sha256-4/hVlEdqqqd6CNitCRkIzsS1R941vPJdirIklp4acXA=";
+        "2.0.0" = "sha256-ZFvnIumP03Mp+4OHPe1yMVsSYhMmYUY1idJGCAy5IhA=";
+      }
+      ."${version}";
   };
 
-  postPatch = ''
-    # Nix clang on darwin identifies as 'Clang', not 'AppleClang'
-    # Without this, dependants fail to link.
-    substituteInPlace cmake/modules/LXQtCompilerSettings.cmake \
-      --replace-fail AppleClang Clang
-  '';
-
   nativeBuildInputs = [
+    finalAttrs.setupHook
+
     cmake
     pkg-config
-    setupHook
     wrapQtAppsHook
   ];
 
@@ -50,7 +49,12 @@ stdenv.mkDerivation rec {
     perl # needed by LXQtTranslateDesktop.cmake
   ];
 
-  setupHook = ./setup-hook.sh;
+  postPatch = ''
+    # Nix clang on darwin identifies as 'Clang', not 'AppleClang'
+    # Without this, dependants fail to link.
+    substituteInPlace cmake/modules/LXQtCompilerSettings.cmake \
+      --replace-fail AppleClang Clang
+  '';
 
   # We're dependent on this macro doing add_definitions in most places
   # But we have the setup-hook to set the values.
@@ -58,8 +62,6 @@ stdenv.mkDerivation rec {
     cp ${./LXQtConfigVars.cmake} $out/share/cmake/lxqt${lib.optionalString (lib.versionAtLeast version "2.0.0") "2"}-build-tools/modules/LXQtConfigVars.cmake
   '';
 
-  passthru.updateScript = gitUpdater { };
-
   meta = with lib; {
     homepage = "https://github.com/lxqt/lxqt-build-tools";
     description = "Various packaging tools and scripts for LXQt applications";
@@ -68,4 +70,4 @@ stdenv.mkDerivation rec {
     platforms = with platforms; unix;
     maintainers = teams.lxqt.members;
   };
-}
+})
