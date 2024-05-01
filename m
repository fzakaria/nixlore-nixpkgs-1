From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] c-ares: refactor
Date: Wed, 01 May 2024 18:34:06 +0000
Message-ID: <308338.patch.4f174d6a33bb@nixpkgs.nixlore.dev>
In-Reply-To: <308338@nixpkgs.nixlore.dev>
References: <308338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308338/commits/4f174d6a33bbe4e0d3b7f74a1d3bc58e8ceddc9d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- finalAttrs
- use lib.* functions
- strictDeps
- no nested with
---
 pkgs/by-name/c-/c-ares/package.nix | 44 +++++++++++++++++-------------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/c-/c-ares/package.nix b/pkgs/by-name/c-/c-ares/package.nix
index 87b86036cff2..ad3750ae5bb4 100644
--- a/pkgs/by-name/c-/c-ares/package.nix
+++ b/pkgs/by-name/c-/c-ares/package.nix
@@ -1,9 +1,13 @@
-{ lib, stdenv, fetchurl, writeTextDir
-, withCMake ? true, cmake
-
-# sensitive downstream packages
-, curl
-, grpc # consumes cmake config
+{
+  lib,
+  cmake,
+  curl, # sensitive downstream package
+  fetchurl,
+  grpc, # sensitive downstream package; consumes cmake config
+  stdenv,
+  writeTextDir,
+  # Boolean flags
+  withCMake ? true,
 }:
 
 # Note: this package is used for bootstrapping fetchurl, and thus
@@ -11,36 +15,38 @@
 # cgit) that are needed here should be included directly in Nixpkgs as
 # files.
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "c-ares";
   version = "1.27.0";
 
   src = fetchurl {
-    url = "https://c-ares.org/download/${pname}-${version}.tar.gz";
+    url = "https://c-ares.org/download/c-ares-${finalAttrs.version}.tar.gz";
     hash = "sha256-CnK+ZpWZVcQ+KvL70DQY6Cor1UZGBOyaYhR+N6zrQgs=";
   };
 
-  outputs = [ "out" "dev" "man" ];
-
   nativeBuildInputs = lib.optionals withCMake [ cmake ];
 
-  cmakeFlags = [] ++ lib.optionals stdenv.hostPlatform.isStatic [
-    "-DCARES_SHARED=OFF"
-    "-DCARES_STATIC=ON"
+  cmakeFlags = lib.optionals withCMake [
+    (lib.cmakeBool "ARES_SHARED" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "ARES_STATIC" stdenv.hostPlatform.isStatic)
   ];
 
+  outputs = [ "out" "dev" "man" ];
+
   enableParallelBuilding = true;
 
+  strictDeps = true;
+
   passthru.tests = {
     inherit grpc;
     curl = (curl.override { c-aresSupport = true; }).tests.withCheck;
   };
 
-  meta = with lib; {
+  meta = {
+    homepage = "https://c-ares.org";
     description = "A C library for asynchronous DNS requests";
-    homepage = "https://c-ares.haxx.se";
-    changelog = "https://c-ares.org/changelog.html#${lib.replaceStrings [ "." ] [ "_" ] version}";
-    license = licenses.mit;
-    platforms = platforms.all;
+    changelog = "https://c-ares.org/changelog.html#${lib.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
   };
-}
+})
