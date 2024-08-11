From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/93] gnome.gnome-characters: Format with nixfmt
Date: Sun, 11 Aug 2024 14:13:37 +0000
Message-ID: <333917.patch.19a51d23df27@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/19a51d23df27887b57998cff9f702ebf80784041
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/apps/gnome-characters/default.nix   | 46 +++++++++----------
 1 file changed, 23 insertions(+), 23 deletions(-)

diff --git a/pkgs/desktops/gnome/apps/gnome-characters/default.nix b/pkgs/desktops/gnome/apps/gnome-characters/default.nix
index 9a6676ad4c29..3a0edd4050cf 100644
--- a/pkgs/desktops/gnome/apps/gnome-characters/default.nix
+++ b/pkgs/desktops/gnome/apps/gnome-characters/default.nix
@@ -1,22 +1,23 @@
-{ lib
-, stdenv
-, fetchurl
-, meson
-, ninja
-, pkg-config
-, gettext
-, gnome
-, glib
-, gtk4
-, pango
-, wrapGAppsHook4
-, desktop-file-utils
-, gobject-introspection
-, gjs
-, libunistring
-, libadwaita
-, gsettings-desktop-schemas
-, gnome-desktop
+{
+  lib,
+  stdenv,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  gettext,
+  gnome,
+  glib,
+  gtk4,
+  pango,
+  wrapGAppsHook4,
+  desktop-file-utils,
+  gobject-introspection,
+  gjs,
+  libunistring,
+  libadwaita,
+  gsettings-desktop-schemas,
+  gnome-desktop,
 }:
 
 stdenv.mkDerivation rec {
@@ -24,7 +25,7 @@ stdenv.mkDerivation rec {
   version = "46.0";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/gnome-characters/${lib.versions.major version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/gnome-characters/${lib.versions.major version}/gnome-characters-${version}.tar.xz";
     hash = "sha256-pOjixRC/SCBLmZSk581TeEQkbnTIqYb52+BOIj9dgnw=";
   };
 
@@ -38,7 +39,6 @@ stdenv.mkDerivation rec {
     wrapGAppsHook4
   ];
 
-
   buildInputs = [
     gjs
     glib
@@ -62,8 +62,8 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
-      attrPath = "gnome.${pname}";
+      packageName = "gnome-characters";
+      attrPath = "gnome.gnome-characters";
     };
   };
 
