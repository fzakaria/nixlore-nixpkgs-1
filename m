From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/93] gnome.gnome-klotski: Format with nixfmt
Date: Sun, 11 Aug 2024 14:14:21 +0000
Message-ID: <333917.patch.fc0c1ea497cd@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/fc0c1ea497cd136ecc8a7092636d0bb49fa56da5
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/games/gnome-klotski/default.nix     | 51 ++++++++++++++++---
 1 file changed, 43 insertions(+), 8 deletions(-)

diff --git a/pkgs/desktops/gnome/games/gnome-klotski/default.nix b/pkgs/desktops/gnome/games/gnome-klotski/default.nix
index c822d0e80c43..80b5fdc1b224 100644
--- a/pkgs/desktops/gnome/games/gnome-klotski/default.nix
+++ b/pkgs/desktops/gnome/games/gnome-klotski/default.nix
@@ -1,6 +1,25 @@
-{ lib, stdenv, fetchurl, pkg-config, vala, gnome, adwaita-icon-theme, gtk3, wrapGAppsHook3, appstream-glib, desktop-file-utils
-, glib, librsvg, libxml2, gettext, itstool, libgee, libgnome-games-support
-, meson, ninja, python3
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  vala,
+  gnome,
+  adwaita-icon-theme,
+  gtk3,
+  wrapGAppsHook3,
+  appstream-glib,
+  desktop-file-utils,
+  glib,
+  librsvg,
+  libxml2,
+  gettext,
+  itstool,
+  libgee,
+  libgnome-games-support,
+  meson,
+  ninja,
+  python3,
 }:
 
 stdenv.mkDerivation rec {
@@ -13,11 +32,27 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    pkg-config vala meson ninja python3 wrapGAppsHook3
-    gettext itstool libxml2 appstream-glib desktop-file-utils
+    pkg-config
+    vala
+    meson
+    ninja
+    python3
+    wrapGAppsHook3
+    gettext
+    itstool
+    libxml2
+    appstream-glib
+    desktop-file-utils
     adwaita-icon-theme
   ];
-  buildInputs = [ glib gtk3 librsvg libgee libgnome-games-support ];
+
+  buildInputs = [
+    glib
+    gtk3
+    librsvg
+    libgee
+    libgnome-games-support
+  ];
 
   postPatch = ''
     chmod +x build-aux/meson_post_install.py
@@ -26,8 +61,8 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
-      attrPath = "gnome.${pname}";
+      packageName = "gnome-klotski";
+      attrPath = "gnome.gnome-klotski";
     };
   };
 
