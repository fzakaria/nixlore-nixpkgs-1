From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fox: format with nixfmt-rfc-style
Date: Sun, 10 Nov 2024 18:58:53 +0000
Message-ID: <355040.patch.3b553ac37d82@nixpkgs.nixlore.dev>
In-Reply-To: <355040@nixpkgs.nixlore.dev>
References: <355040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355040/commits/3b553ac37d821ba2d8211cfdad4511d64cc0b6c8
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fox/default.nix | 48 ++++++++++++++--------
 1 file changed, 31 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/libraries/fox/default.nix b/pkgs/development/libraries/fox/default.nix
index 5f5d7ecd0821..26ecbc9ed7fd 100644
--- a/pkgs/development/libraries/fox/default.nix
+++ b/pkgs/development/libraries/fox/default.nix
@@ -1,17 +1,18 @@
-{ lib
-, stdenv
-, fetchurl
-, libpng
-, libjpeg
-, libtiff
-, zlib
-, bzip2
-, mesa_glu
-, libXcursor
-, libXext
-, libXrandr
-, libXft
-, cups
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libpng,
+  libjpeg,
+  libtiff,
+  zlib,
+  bzip2,
+  mesa_glu,
+  libXcursor,
+  libXext,
+  libXrandr,
+  libXft,
+  cups,
 }:
 
 stdenv.mkDerivation rec {
@@ -23,9 +24,22 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-bu+IEqNkv9OAf96dPYre3CP759pjalVIbYyc3QSQW2w=";
   };
 
-  buildInputs = [ libpng libjpeg libtiff zlib bzip2 mesa_glu libXcursor libXext libXrandr libXft ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    cups
-  ];
+  buildInputs =
+    [
+      libpng
+      libjpeg
+      libtiff
+      zlib
+      bzip2
+      mesa_glu
+      libXcursor
+      libXext
+      libXrandr
+      libXft
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      cups
+    ];
 
   doCheck = true;
 
