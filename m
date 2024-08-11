From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/93] gnome.polari: Format with nixfmt
Date: Sun, 11 Aug 2024 14:13:56 +0000
Message-ID: <333917.patch.5efca33abd5b@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/5efca33abd5b076624013abb99b31c8f87468c3b
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/apps/polari/default.nix | 65 ++++++++++-----------
 1 file changed, 32 insertions(+), 33 deletions(-)

diff --git a/pkgs/desktops/gnome/apps/polari/default.nix b/pkgs/desktops/gnome/apps/polari/default.nix
index 65ff3851e6ae..bf4fe474121e 100644
--- a/pkgs/desktops/gnome/apps/polari/default.nix
+++ b/pkgs/desktops/gnome/apps/polari/default.nix
@@ -1,30 +1,31 @@
-{ stdenv
-, lib
-, itstool
-, fetchurl
-, gdk-pixbuf
-, telepathy-glib
-, gjs
-, meson
-, ninja
-, gettext
-, telepathy-idle
-, libxml2
-, desktop-file-utils
-, pkg-config
-, gtk4
-, tracker
-, libadwaita
-, gtk3
-, glib
-, libsecret
-, libsoup_3
-, webkitgtk_4_1
-, gobject-introspection
-, gnome
-, wrapGAppsHook4
-, gspell
-, gsettings-desktop-schemas
+{
+  stdenv,
+  lib,
+  itstool,
+  fetchurl,
+  gdk-pixbuf,
+  telepathy-glib,
+  gjs,
+  meson,
+  ninja,
+  gettext,
+  telepathy-idle,
+  libxml2,
+  desktop-file-utils,
+  pkg-config,
+  gtk4,
+  tracker,
+  libadwaita,
+  gtk3,
+  glib,
+  libsecret,
+  libsoup_3,
+  webkitgtk_4_1,
+  gobject-introspection,
+  gnome,
+  wrapGAppsHook4,
+  gspell,
+  gsettings-desktop-schemas,
 }:
 
 stdenv.mkDerivation rec {
@@ -32,7 +33,7 @@ stdenv.mkDerivation rec {
   version = "46.0";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.major version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/polari/${lib.versions.major version}/polari-${version}.tar.xz";
     hash = "sha256-0rFwnjeRiSlPU9TvFfA/i8u76MUvD0FeYvfV8Aw2CjE=";
   };
 
@@ -43,9 +44,7 @@ stdenv.mkDerivation rec {
     ./make-thumbnailer-wrappable.patch
   ];
 
-  propagatedUserEnvPkgs = [
-    telepathy-idle
-  ];
+  propagatedUserEnvPkgs = [ telepathy-idle ];
 
   nativeBuildInputs = [
     meson
@@ -81,8 +80,8 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
-      attrPath = "gnome.${pname}";
+      packageName = "polari";
+      attrPath = "gnome.polari";
     };
   };
 
