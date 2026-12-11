From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] opendungeons: 0-unstable-2024-07-27 -> 0.7.1-unstable-2026-11-17
Date: Fri, 11 Dec 2026 15:51:49 +0000
Message-ID: <600860.patch.b7fb5c887b7e@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/b7fb5c887b7e8f87839d36c47e468a967bfec4aa
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/op/opendungeons/package.nix | 23 ++++++++++-------------
 1 file changed, 10 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/op/opendungeons/package.nix b/pkgs/by-name/op/opendungeons/package.nix
index ccb6529ebe51..6ec3341720a7 100644
--- a/pkgs/by-name/op/opendungeons/package.nix
+++ b/pkgs/by-name/op/opendungeons/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  ogre_13,
+  ogre,
   cegui,
   fetchFromGitHub,
 
@@ -20,9 +20,11 @@
 }:
 
 let
-  ogre' = ogre_13.overrideAttrs (old: {
+  # same options as upstream's snapcraft.yaml
+  ogre' = ogre.overrideAttrs (old: {
     cmakeFlags = old.cmakeFlags ++ [
       "-DOGRE_RESOURCEMANAGER_STRICT=0"
+      (lib.cmakeBool "OGRE_NODELESS_POSITIONING" true)
     ];
   });
   cegui' = cegui.override {
@@ -31,13 +33,13 @@ let
 in
 stdenv.mkDerivation {
   pname = "opendungeons";
-  version = "0-unstable-2024-07-27";
+  version = "0.7.1-unstable-2026-11-17";
 
   src = fetchFromGitHub {
     owner = "paroj";
     repo = "OpenDungeons";
-    rev = "2574db9fbe99aeb6a058b7a27bc191da37978c95";
-    hash = "sha256-EeyLwZmaVzzbxPA4PIooVbw12wYb131x+rnIB8n4fgg=";
+    rev = "d9d0a6a1272ab2469f28d0ee9f4b557b2427cbc5";
+    hash = "sha256-xVV8wnnTNj2+E8r7qrkE0HMAbSdvBNMIqSA4zGY7vwc=";
   };
 
   patches = [
@@ -46,14 +48,9 @@ stdenv.mkDerivation {
   ];
 
   # source/utils/StackTraceUnix.cpp:122:2: error: #error Unsupported architecture.
-  postPatch =
-    lib.optionalString (!stdenv.hostPlatform.isx86_64) ''
-      cp source/utils/StackTrace{Stub,Unix}.cpp
-    ''
-    + ''
-      substituteInPlace CMakeLists.txt \
-        --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
-    '';
+  postPatch = lib.optionalString (!stdenv.hostPlatform.isx86_64) ''
+    cp source/utils/StackTrace{Stub,Unix}.cpp
+  '';
 
   strictDeps = true;
 
