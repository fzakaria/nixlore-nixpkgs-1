From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] latencytop: Adds opt-out for gtk support
Date: Wed, 18 Oct 2023 04:38:41 +0000
Message-ID: <261765.patch.4cd1e2cccea8@nixpkgs.nixlore.dev>
In-Reply-To: <261765@nixpkgs.nixlore.dev>
References: <261765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261765/commits/4cd1e2cccea89dc543adf9e9ed598a67d8565568
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/latencytop/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/latencytop/default.nix b/pkgs/os-specific/linux/latencytop/default.nix
index a48abf85831f..0072509930a8 100644
--- a/pkgs/os-specific/linux/latencytop/default.nix
+++ b/pkgs/os-specific/linux/latencytop/default.nix
@@ -1,4 +1,5 @@
-{ lib, stdenv, fetchurl, ncurses, glib, pkg-config, gtk2, util-linux }:
+{ lib, stdenv, fetchurl, ncurses, glib, pkg-config, util-linux
+, gtkSupport ? true, gtk2 }:
 
 stdenv.mkDerivation rec {
   pname = "latencytop";
@@ -9,6 +10,8 @@ stdenv.mkDerivation rec {
 
     # Fix #171609
     substituteInPlace fsync.c --replace /bin/mount ${util-linux}/bin/mount
+  '' + lib.optionalString (!gtkSupport) ''
+    sed -i '/HAS_GTK_GUI = 1/d' Makefile
   '';
 
   preInstall = "mkdir -p $out/sbin";
@@ -20,7 +23,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ ncurses glib gtk2 ];
+  buildInputs = [ ncurses glib ] ++ lib.optional gtkSupport gtk2;
 
   meta = {
     homepage = "http://latencytop.org";
