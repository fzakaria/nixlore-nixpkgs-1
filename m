From: "Tim Oudesluijs-Zelle" <tim@oudesluijszelle.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] stack-client: format nix files with nixfmt
Date: Wed, 12 Feb 2025 21:34:16 +0000
Message-ID: <381552.patch.2a8973b997c3@nixpkgs.nixlore.dev>
In-Reply-To: <381552@nixpkgs.nixlore.dev>
References: <381552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381552/commits/2a8973b997c3822a78a260e5f9c815d9a04839fa
X-GitHub-Login: timoteuszelle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/st/default.nix                          |  5 +-
 pkgs/st/stack-client/default.nix             | 50 +++++++++++++++-----
 pkgs/st/stack-client/kdsingleapplication.nix | 22 +++++++--
 3 files changed, 59 insertions(+), 18 deletions(-)

diff --git a/pkgs/st/default.nix b/pkgs/st/default.nix
index a9a78dea9bb2..c8a262b5a06b 100644
--- a/pkgs/st/default.nix
+++ b/pkgs/st/default.nix
@@ -1,3 +1,4 @@
-{ callPackage }: {
-  stack-client = callPackage ./stack-client {};
+{ callPackage }:
+{
+  stack-client = callPackage ./stack-client { };
 }
diff --git a/pkgs/st/stack-client/default.nix b/pkgs/st/stack-client/default.nix
index c3faa3bfa470..352c6581c6aa 100644
--- a/pkgs/st/stack-client/default.nix
+++ b/pkgs/st/stack-client/default.nix
@@ -1,5 +1,17 @@
-{ lib, stdenv, fetchFromGitHub, fetchurl, cmake, pkg-config, extra-cmake-modules
-, qt6, zlib, sqlite, kdePackages, callPackage }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  cmake,
+  pkg-config,
+  extra-cmake-modules,
+  qt6,
+  zlib,
+  sqlite,
+  kdePackages,
+  callPackage,
+}:
 
 let
   kdsingleapplication = callPackage ./kdsingleapplication.nix { };
@@ -17,9 +29,16 @@ let
 
     preConfigure = "cd client";
 
-    nativeBuildInputs = [ cmake pkg-config qt6.wrapQtAppsHook ];
+    nativeBuildInputs = [
+      cmake
+      pkg-config
+      qt6.wrapQtAppsHook
+    ];
 
-    buildInputs = [ qt6.qtbase qt6.qttools ];
+    buildInputs = [
+      qt6.qtbase
+      qt6.qttools
+    ];
 
     meta = with lib; {
       description = "C++ Qt client library for Libre Graph API";
@@ -28,21 +47,30 @@ let
       platforms = platforms.linux;
     };
   };
-in stdenv.mkDerivation rec {
+in
+stdenv.mkDerivation rec {
   pname = "stack-client";
   version = "latest";
 
   src = fetchurl {
-    url =
-      "https://filehosting-client.transip.nl/packages/stack-source-latest.tar.gz";
+    url = "https://filehosting-client.transip.nl/packages/stack-source-latest.tar.gz";
     sha256 = "ac69699edb1618ef094e4b642fe72c87bf15e65026029486bef50826a746e19c";
   };
 
-  nativeBuildInputs =
-    [ cmake extra-cmake-modules qt6.qttools qt6.wrapQtAppsHook ];
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    qt6.qttools
+    qt6.wrapQtAppsHook
+  ];
 
-  buildInputs =
-    [ qt6.qtbase kdePackages.qtkeychain zlib sqlite libre-graph-api ];
+  buildInputs = [
+    qt6.qtbase
+    kdePackages.qtkeychain
+    zlib
+    sqlite
+    libre-graph-api
+  ];
 
   cmakeFlags = [
     "-DCMAKE_BUILD_TYPE=Release"
diff --git a/pkgs/st/stack-client/kdsingleapplication.nix b/pkgs/st/stack-client/kdsingleapplication.nix
index f43a4f7f26fd..771597719ac3 100644
--- a/pkgs/st/stack-client/kdsingleapplication.nix
+++ b/pkgs/st/stack-client/kdsingleapplication.nix
@@ -1,4 +1,11 @@
-{ lib, stdenv, fetchFromGitHub, cmake, extra-cmake-modules, qt6 }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  extra-cmake-modules,
+  qt6,
+}:
 
 stdenv.mkDerivation rec {
   pname = "kdsingleapplication-qt6";
@@ -11,11 +18,17 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-Ymm+qOZMWULg7u5xEpGzcAfIrbWBQ3jsndnFSnh6/PA=";
   };
 
-  nativeBuildInputs = [ cmake extra-cmake-modules qt6.wrapQtAppsHook ];
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    qt6.wrapQtAppsHook
+  ];
   buildInputs = [ qt6.qtbase ];
 
-  cmakeFlags =
-    [ "-DKDSingleApplication_QT6=ON" "-DKDSingleApplication_EXAMPLES=OFF" ];
+  cmakeFlags = [
+    "-DKDSingleApplication_QT6=ON"
+    "-DKDSingleApplication_EXAMPLES=OFF"
+  ];
 
   meta = with lib; {
     description = "Single instance application library for Qt6";
@@ -24,4 +37,3 @@ stdenv.mkDerivation rec {
     platforms = platforms.unix;
   };
 }
-
