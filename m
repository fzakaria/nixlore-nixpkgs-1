From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] nmapsi4: reformat
Date: Sun, 21 Jul 2024 18:38:05 +0000
Message-ID: <328957.patch.598c87675a59@nixpkgs.nixlore.dev>
In-Reply-To: <328957@nixpkgs.nixlore.dev>
References: <328957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328957/commits/598c87675a59bad9c0d79e1eae1e1dfc6964d344
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nm/nmapsi4/package.nix | 34 +++++++++++++++++++----------
 1 file changed, 22 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/nm/nmapsi4/package.nix b/pkgs/by-name/nm/nmapsi4/package.nix
index 9faf7eb46e02..a9574b4baa01 100644
--- a/pkgs/by-name/nm/nmapsi4/package.nix
+++ b/pkgs/by-name/nm/nmapsi4/package.nix
@@ -1,10 +1,12 @@
-{ lib, stdenv
-, fetchFromGitHub
-, cmake
-, pkg-config
-, dnsutils
-, nmap
-, libsForQt5
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  dnsutils,
+  nmap,
+  libsForQt5,
 }:
 
 stdenv.mkDerivation rec {
@@ -18,9 +20,17 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-q3XfwJ4TGK4E58haN0Q0xRH4GDpKD8VZzyxHe/VwBqY=";
   };
 
-  nativeBuildInputs = [ cmake pkg-config libsForQt5.wrapQtAppsHook ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+  ];
 
-  buildInputs = with libsForQt5; [ qtbase qtscript qtwebengine ];
+  buildInputs = with libsForQt5; [
+    qtbase
+    qtscript
+    qtwebengine
+  ];
 
   postPatch = ''
     substituteInPlace src/platform/digmanager.cpp \
@@ -48,11 +58,11 @@ stdenv.mkDerivation rec {
     done
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Qt frontend for nmap";
     mainProgram = "nmapsi4";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ peterhoeg ];
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ peterhoeg ];
     inherit (src.meta) homepage;
   };
 }
