From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] azpainter: format with nixfmt-rfc-style
Date: Tue, 15 Oct 2024 09:35:47 +0000
Message-ID: <348744.patch.f671edcf3efe@nixpkgs.nixlore.dev>
In-Reply-To: <348744@nixpkgs.nixlore.dev>
References: <348744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348744/commits/f671edcf3efe05d3c3755793312f1aa57d13819c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/az/azpainter/package.nix | 42 ++++++++++++++++++++-------
 1 file changed, 31 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/az/azpainter/package.nix b/pkgs/by-name/az/azpainter/package.nix
index 8400becbc1cd..024a6a460832 100644
--- a/pkgs/by-name/az/azpainter/package.nix
+++ b/pkgs/by-name/az/azpainter/package.nix
@@ -1,10 +1,23 @@
-{ lib, stdenv, fetchFromGitLab
-, desktop-file-utils, shared-mime-info, ninja, pkg-config
-, libiconv
-, libX11, libXcursor, libXext, libXi
-, freetype, fontconfig
-, libjpeg, libpng, libtiff, libwebp
-, zlib
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  desktop-file-utils,
+  shared-mime-info,
+  ninja,
+  pkg-config,
+  libiconv,
+  libX11,
+  libXcursor,
+  libXext,
+  libXi,
+  freetype,
+  fontconfig,
+  libjpeg,
+  libpng,
+  libtiff,
+  libwebp,
+  zlib,
 }:
 
 stdenv.mkDerivation rec {
@@ -20,15 +33,22 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     desktop-file-utils # for update-desktop-database
-    shared-mime-info   # for update-mime-info
+    shared-mime-info # for update-mime-info
     ninja
     pkg-config
   ];
 
   buildInputs = [
-    libX11 libXcursor libXext libXi
-    freetype fontconfig
-    libjpeg libpng libtiff libwebp
+    libX11
+    libXcursor
+    libXext
+    libXi
+    freetype
+    fontconfig
+    libjpeg
+    libpng
+    libtiff
+    libwebp
     zlib
   ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
