From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libfakekey: format to nixfmt-rfc-style
Date: Fri, 26 Jul 2024 07:02:16 +0000
Message-ID: <330093.patch.43696936e025@nixpkgs.nixlore.dev>
In-Reply-To: <330093@nixpkgs.nixlore.dev>
References: <330093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330093/commits/43696936e0254a88c87512218b7173405f96cf88
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/libfakekey/default.nix          | 30 +++++++++++++++++--
 1 file changed, 27 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libfakekey/default.nix b/pkgs/development/libraries/libfakekey/default.nix
index bd05a528d5a3..008611594b46 100644
--- a/pkgs/development/libraries/libfakekey/default.nix
+++ b/pkgs/development/libraries/libfakekey/default.nix
@@ -1,4 +1,16 @@
-{ lib, stdenv, fetchgit, automake, autoconf, libtool, libX11, libXi, libXtst, pkg-config, xorgproto }:
+{
+  lib,
+  stdenv,
+  fetchgit,
+  automake,
+  autoconf,
+  libtool,
+  libX11,
+  libXi,
+  libXtst,
+  pkg-config,
+  xorgproto,
+}:
 
 stdenv.mkDerivation rec {
   pname = "libfakekey";
@@ -12,8 +24,20 @@ stdenv.mkDerivation rec {
 
   preConfigure = "./autogen.sh";
 
-  nativeBuildInputs = [ automake autoconf pkg-config libtool ];
-  buildInputs = [ libX11 libXi libXtst xorgproto ];
+  nativeBuildInputs = [
+    automake
+    autoconf
+    pkg-config
+    libtool
+  ];
+
+  buildInputs = [
+    libX11
+    libXi
+    libXtst
+    xorgproto
+  ];
+
   NIX_LDFLAGS = "-lX11";
 
   meta = with lib; {
