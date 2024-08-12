From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] libwacom: nixfmt
Date: Mon, 12 Aug 2024 20:01:59 +0000
Message-ID: <334218.patch.f28114421f4d@nixpkgs.nixlore.dev>
In-Reply-To: <334218@nixpkgs.nixlore.dev>
References: <334218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334218/commits/f28114421f4d0e6fd3a1b7ea5417b3f92877a07f
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libwacom/default.nix            | 49 +++++++++++--------
 1 file changed, 28 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/libraries/libwacom/default.nix b/pkgs/development/libraries/libwacom/default.nix
index 0e9a0d54e178..281b23cfe1aa 100644
--- a/pkgs/development/libraries/libwacom/default.nix
+++ b/pkgs/development/libraries/libwacom/default.nix
@@ -1,22 +1,26 @@
-{ stdenv
-, lib
-, fetchFromGitHub
-, meson
-, ninja
-, glib
-, pkg-config
-, udev
-, libevdev
-, libgudev
-, python3
-, valgrind
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  glib,
+  pkg-config,
+  udev,
+  libevdev,
+  libgudev,
+  python3,
+  valgrind,
 }:
 
 stdenv.mkDerivation rec {
   pname = "libwacom";
   version = "2.12.2";
 
-  outputs = [ "out" "dev" ];
+  outputs = [
+    "out"
+    "dev"
+  ];
 
   src = fetchFromGitHub {
     owner = "linuxwacom";
@@ -43,9 +47,10 @@ stdenv.mkDerivation rec {
     libgudev
   ];
 
-  doCheck = stdenv.hostPlatform == stdenv.buildPlatform
-            && lib.meta.availableOn stdenv.hostPlatform valgrind
-            && !stdenv.hostPlatform.isPower  # one test times out
+  doCheck =
+    stdenv.hostPlatform == stdenv.buildPlatform
+    && lib.meta.availableOn stdenv.hostPlatform valgrind
+    && !stdenv.hostPlatform.isPower # one test times out
   ;
 
   mesonFlags = [
@@ -55,11 +60,13 @@ stdenv.mkDerivation rec {
 
   nativeCheckInputs = [
     valgrind
-    (python3.withPackages (ps: with ps; [
-      ps.libevdev
-      pytest
-      pyudev
-    ]))
+    (python3.withPackages (
+      ps: with ps; [
+        ps.libevdev
+        pytest
+        pyudev
+      ]
+    ))
   ];
 
   meta = with lib; {
