From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qcm: 1.0.5 -> 1.1.2
Date: Mon, 14 Oct 2024 08:44:30 +0000
Message-ID: <348485.patch.b9c2a2ca2a85@nixpkgs.nixlore.dev>
In-Reply-To: <348485@nixpkgs.nixlore.dev>
References: <348485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348485/commits/b9c2a2ca2a85347a704465251592fb4f5078d75b
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hypengw/Qcm/compare/v1.0.5...v1.1.1
Changelog:
https://github.com/hypengw/Qcm/releases/tag/v1.1.0
https://github.com/hypengw/Qcm/releases/tag/v1.1.1
---
 pkgs/by-name/qc/qcm/package.nix | 31 +++++++++++++++++--------------
 1 file changed, 17 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/qc/qcm/package.nix b/pkgs/by-name/qc/qcm/package.nix
index c3a6bd8ca47d..9b8d9c92caa7 100644
--- a/pkgs/by-name/qc/qcm/package.nix
+++ b/pkgs/by-name/qc/qcm/package.nix
@@ -1,27 +1,30 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, pkg-config
-, qt6
-, curl
-, ffmpeg
-, cubeb
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  qt6,
+  curl,
+  ffmpeg,
+  cubeb,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qcm";
-  version = "1.0.5";
+  version = "1.1.2";
 
   src = fetchFromGitHub {
     owner = "hypengw";
     repo = "Qcm";
     rev = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-/FOT2xK01JbJbTd5AT5Dk/5EF9qUyLvPTnw8PMtHYoQ=";
+    hash = "sha256-41GsG+NKCMw+LuRUf31ilRso/SkKYVV3IrMSviOZdWs=";
   };
 
-  patches = [ ./remove_cubeb_vendor.patch ];
+  patches = [
+    ./remove_cubeb_vendor.patch
+  ];
 
   nativeBuildInputs = [
     cmake
@@ -32,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     qt6.qtbase
     qt6.qtdeclarative
+    qt6.qtsvg
     qt6.qtwayland
     curl
     ffmpeg
@@ -40,8 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Correct qml import path
   postInstall = ''
-    mkdir $out/lib/qt-6
-    mv $out/lib/qml $out/lib/qt-6/qml
+    mv $out/lib/qt6 $out/lib/qt-6
   '';
 
   qtWrapperArgs = [
