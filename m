From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 90/93] gnome.gtkhtml: Format with nixfmt
Date: Sun, 11 Aug 2024 14:15:00 +0000
Message-ID: <333917.patch.bd70d3211c2f@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/bd70d3211c2f7c29c35e613ebc10b0abe8df41ed
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/misc/gtkhtml/default.nix | 45 ++++++++++++++++----
 1 file changed, 36 insertions(+), 9 deletions(-)

diff --git a/pkgs/desktops/gnome/misc/gtkhtml/default.nix b/pkgs/desktops/gnome/misc/gtkhtml/default.nix
index 34dca7091557..8a3eaae91057 100644
--- a/pkgs/desktops/gnome/misc/gtkhtml/default.nix
+++ b/pkgs/desktops/gnome/misc/gtkhtml/default.nix
@@ -1,12 +1,25 @@
-{ lib, stdenv, fetchurl, fetchpatch, autoreconfHook, pkg-config, gtk3, intltool
-, gnome, adwaita-icon-theme, enchant, isocodes, gsettings-desktop-schemas }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  autoreconfHook,
+  pkg-config,
+  gtk3,
+  intltool,
+  gnome,
+  adwaita-icon-theme,
+  enchant,
+  isocodes,
+  gsettings-desktop-schemas,
+}:
 
 stdenv.mkDerivation rec {
   pname = "gtkhtml";
   version = "4.10.0";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/gtkhtml/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/gtkhtml/${lib.versions.majorMinor version}/gtkhtml-${version}.tar.xz";
     sha256 = "ca3b6424fb2c7ac5d9cb8fdafb69318fa2e825c9cf6ed17d1e38d9b29e5606c3";
   };
 
@@ -14,7 +27,7 @@ stdenv.mkDerivation rec {
     # Enables enchant2 support.
     # Upstream is dead, no further releases are coming.
     (fetchpatch {
-      name ="enchant-2.patch";
+      name = "enchant-2.patch";
       url = "https://aur.archlinux.org/cgit/aur.git/plain/enchant-2.patch?h=gtkhtml4&id=0218303a63d64c04d6483a6fe9bb55063fcfaa43";
       sha256 = "f0OToWGHZwxvqf+0qosfA9FfwJ/IXfjIPP5/WrcvArI=";
       extraPrefix = "";
@@ -22,14 +35,28 @@ stdenv.mkDerivation rec {
   ];
 
   passthru = {
-    updateScript = gnome.updateScript { packageName = "gtkhtml"; attrPath = "gnome.gtkhtml"; };
+    updateScript = gnome.updateScript {
+      packageName = "gtkhtml";
+      attrPath = "gnome.gtkhtml";
+    };
   };
 
-  nativeBuildInputs = [ autoreconfHook pkg-config intltool ];
-  buildInputs = [ gtk3 adwaita-icon-theme
-                  gsettings-desktop-schemas ];
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    intltool
+  ];
+
+  buildInputs = [
+    gtk3
+    adwaita-icon-theme
+    gsettings-desktop-schemas
+  ];
 
-  propagatedBuildInputs = [ enchant isocodes ];
+  propagatedBuildInputs = [
+    enchant
+    isocodes
+  ];
 
   meta = with lib; {
     platforms = platforms.linux;
