From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 71/93] gnome.lightsoff: Format with nixfmt
Date: Sun, 11 Aug 2024 14:14:41 +0000
Message-ID: <333917.patch.2ef7b97c0e91@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/2ef7b97c0e914028417f1f5989843bab71b0e7b9
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/games/lightsoff/default.nix         | 49 ++++++++++++++++---
 1 file changed, 42 insertions(+), 7 deletions(-)

diff --git a/pkgs/desktops/gnome/games/lightsoff/default.nix b/pkgs/desktops/gnome/games/lightsoff/default.nix
index c11c325194c3..5ff76e1d7a1b 100644
--- a/pkgs/desktops/gnome/games/lightsoff/default.nix
+++ b/pkgs/desktops/gnome/games/lightsoff/default.nix
@@ -1,21 +1,56 @@
-{ lib, stdenv, fetchurl, vala, pkg-config, gtk3, gnome, adwaita-icon-theme, gdk-pixbuf, librsvg, wrapGAppsHook3
-, gettext, itstool, clutter, clutter-gtk, libxml2, appstream-glib
-, meson, ninja, python3 }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  vala,
+  pkg-config,
+  gtk3,
+  gnome,
+  adwaita-icon-theme,
+  gdk-pixbuf,
+  librsvg,
+  wrapGAppsHook3,
+  gettext,
+  itstool,
+  clutter,
+  clutter-gtk,
+  libxml2,
+  appstream-glib,
+  meson,
+  ninja,
+  python3,
+}:
 
 stdenv.mkDerivation rec {
   pname = "lightsoff";
   version = "46.0";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/lightsoff/${lib.versions.major version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/lightsoff/${lib.versions.major version}/lightsoff-${version}.tar.xz";
     hash = "sha256-ZysVMuBkX64C8oN6ltU57c/Uw7pPcuWR3HP+R567i5I=";
   };
 
   nativeBuildInputs = [
-    vala pkg-config wrapGAppsHook3 itstool gettext appstream-glib libxml2
-    meson ninja python3
+    vala
+    pkg-config
+    wrapGAppsHook3
+    itstool
+    gettext
+    appstream-glib
+    libxml2
+    meson
+    ninja
+    python3
+  ];
+
+  buildInputs = [
+    gtk3
+    adwaita-icon-theme
+    gdk-pixbuf
+    librsvg
+    clutter
+    clutter-gtk
   ];
-  buildInputs = [ gtk3 adwaita-icon-theme gdk-pixbuf librsvg clutter clutter-gtk ];
 
   postPatch = ''
     chmod +x build-aux/meson_post_install.py
