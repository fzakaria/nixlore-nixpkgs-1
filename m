From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] merkaartor: nixfmt-rfc-style
Date: Sun, 08 Sep 2024 20:59:46 +0000
Message-ID: <340598.patch.4c86b69a15dd@nixpkgs.nixlore.dev>
In-Reply-To: <340598@nixpkgs.nixlore.dev>
References: <340598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340598/commits/4c86b69a15dd979aedce673b7bd4a2a0fab8441f
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/merkaartor/package.nix | 48 ++++++++++++++++++--------
 1 file changed, 33 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/me/merkaartor/package.nix b/pkgs/by-name/me/merkaartor/package.nix
index 03029a055a1b..198992988741 100644
--- a/pkgs/by-name/me/merkaartor/package.nix
+++ b/pkgs/by-name/me/merkaartor/package.nix
@@ -1,16 +1,21 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, cmake
-, pkg-config
-, gdal
-, proj
-, protobuf
-, qt5
-, withGeoimage ? true, exiv2
-, withGpsdlib ? (!stdenv.isDarwin), gpsd
-, withLibproxy ? false, libproxy
-, withZbar ? false, zbar
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  gdal,
+  proj,
+  protobuf,
+  qt5,
+  withGeoimage ? true,
+  exiv2,
+  withGpsdlib ? (!stdenv.isDarwin),
+  gpsd,
+  withLibproxy ? false,
+  libproxy,
+  withZbar ? false,
+  zbar,
 }:
 
 stdenv.mkDerivation rec {
@@ -24,9 +29,22 @@ stdenv.mkDerivation rec {
     hash = "sha256-oxLGhIE1qJ9+GOztD1HvrLGRGVO3gyy7Rc6CyzKTFec=";
   };
 
-  nativeBuildInputs = [ cmake pkg-config qt5.qttools qt5.wrapQtAppsHook ];
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    qt5.qttools
+    qt5.wrapQtAppsHook
+  ];
 
-  buildInputs = [ gdal proj protobuf qt5.qtnetworkauth qt5.qtsvg qt5.qtwebengine ]
+  buildInputs =
+    [
+      gdal
+      proj
+      protobuf
+      qt5.qtnetworkauth
+      qt5.qtsvg
+      qt5.qtwebengine
+    ]
     ++ lib.optional withGeoimage exiv2
     ++ lib.optional withGpsdlib gpsd
     ++ lib.optional withLibproxy libproxy
