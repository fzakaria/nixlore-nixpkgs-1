From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] process-cpp: nixfmt
Date: Mon, 19 Aug 2024 09:59:02 +0000
Message-ID: <335777.patch.29058a4be2bb@nixpkgs.nixlore.dev>
In-Reply-To: <335777@nixpkgs.nixlore.dev>
References: <335777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335777/commits/29058a4be2bb175873e86c5c8451de079c7d966c
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/process-cpp/package.nix | 43 +++++++++++++------------
 1 file changed, 23 insertions(+), 20 deletions(-)

diff --git a/pkgs/by-name/pr/process-cpp/package.nix b/pkgs/by-name/pr/process-cpp/package.nix
index 8b6ac5676c43..eb9638e74ab1 100644
--- a/pkgs/by-name/pr/process-cpp/package.nix
+++ b/pkgs/by-name/pr/process-cpp/package.nix
@@ -1,15 +1,16 @@
-{ lib
-, stdenv
-, fetchFromGitLab
-, testers
-, gitUpdater
-, cmake
-, coreutils
-, boost
-, gtest
-, lomiri
-, properties-cpp
-, pkg-config
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  testers,
+  gitUpdater,
+  cmake,
+  coreutils,
+  boost,
+  gtest,
+  lomiri,
+  properties-cpp,
+  pkg-config,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -52,13 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
     properties-cpp
   ];
 
-  checkInputs = [
-    gtest
-  ];
+  checkInputs = [ gtest ];
 
-  cmakeFlags = [
-    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck)
-  ];
+  cmakeFlags = [ (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doCheck) ];
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
 
@@ -70,8 +67,14 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Simple convenience library for handling processes in C++11";
     homepage = "https://gitlab.com/ubports/development/core/lib-cpp/process-cpp";
-    license = with lib.licenses; [ gpl3Only lgpl3Only ];
-    maintainers = with lib.maintainers; [ onny OPNA2608 ];
+    license = with lib.licenses; [
+      gpl3Only
+      lgpl3Only
+    ];
+    maintainers = with lib.maintainers; [
+      onny
+      OPNA2608
+    ];
     platforms = lib.platforms.linux;
     pkgConfigModules = [ "process-cpp" ];
   };
