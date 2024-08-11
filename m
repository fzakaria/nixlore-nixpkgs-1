From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/93] gnome.four-in-a-row: Format with nixfmt
Date: Sun, 11 Aug 2024 14:14:17 +0000
Message-ID: <333917.patch.cc3c481aa355@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/cc3c481aa3553fb5d7e149dd56cd3de1028d486f
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/games/four-in-a-row/default.nix     | 43 ++++++++++++++++---
 1 file changed, 36 insertions(+), 7 deletions(-)

diff --git a/pkgs/desktops/gnome/games/four-in-a-row/default.nix b/pkgs/desktops/gnome/games/four-in-a-row/default.nix
index ed862db922fb..a64a6252fd05 100644
--- a/pkgs/desktops/gnome/games/four-in-a-row/default.nix
+++ b/pkgs/desktops/gnome/games/four-in-a-row/default.nix
@@ -1,21 +1,50 @@
-{ lib, stdenv, fetchurl, pkg-config, gnome, adwaita-icon-theme, gtk3, wrapGAppsHook3
-, gettext, meson, gsound, librsvg, itstool, vala
-, python3, ninja, desktop-file-utils }:
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gnome,
+  adwaita-icon-theme,
+  gtk3,
+  wrapGAppsHook3,
+  gettext,
+  meson,
+  gsound,
+  librsvg,
+  itstool,
+  vala,
+  python3,
+  ninja,
+  desktop-file-utils,
+}:
 
 stdenv.mkDerivation rec {
   pname = "four-in-a-row";
   version = "3.38.1";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/four-in-a-row/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/four-in-a-row/${lib.versions.majorMinor version}/four-in-a-row-${version}.tar.xz";
     sha256 = "10ji60bdfdzb6wk5dkwjc3yww7hqi3yjcx1k1z7x2521h2dpdli1";
   };
 
   nativeBuildInputs = [
-    pkg-config wrapGAppsHook3 gettext meson itstool vala
-    ninja python3 desktop-file-utils
+    pkg-config
+    wrapGAppsHook3
+    gettext
+    meson
+    itstool
+    vala
+    ninja
+    python3
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    gtk3
+    gsound
+    librsvg
+    adwaita-icon-theme
   ];
-  buildInputs = [ gtk3 gsound librsvg adwaita-icon-theme ];
 
   postPatch = ''
     chmod +x build-aux/meson_post_install.py
