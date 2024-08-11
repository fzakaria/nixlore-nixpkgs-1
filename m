From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/93] gnome.gnome-sound-recorder: Format with nixfmt
Date: Sun, 11 Aug 2024 14:13:52 +0000
Message-ID: <333917.patch.b7e102ce3c69@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/b7e102ce3c693bfdb812daa1ff5e7811bde88880
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../apps/gnome-sound-recorder/default.nix     | 69 ++++++++++---------
 1 file changed, 36 insertions(+), 33 deletions(-)

diff --git a/pkgs/desktops/gnome/apps/gnome-sound-recorder/default.nix b/pkgs/desktops/gnome/apps/gnome-sound-recorder/default.nix
index 994dcf78854a..31aeadec7968 100644
--- a/pkgs/desktops/gnome/apps/gnome-sound-recorder/default.nix
+++ b/pkgs/desktops/gnome/apps/gnome-sound-recorder/default.nix
@@ -1,21 +1,22 @@
-{ stdenv
-, lib
-, fetchurl
-, pkg-config
-, gettext
-, gobject-introspection
-, wrapGAppsHook4
-, gjs
-, glib
-, gtk4
-, gdk-pixbuf
-, gst_all_1
-, gnome
-, meson
-, ninja
-, python3
-, desktop-file-utils
-, libadwaita
+{
+  stdenv,
+  lib,
+  fetchurl,
+  pkg-config,
+  gettext,
+  gobject-introspection,
+  wrapGAppsHook4,
+  gjs,
+  glib,
+  gtk4,
+  gdk-pixbuf,
+  gst_all_1,
+  gnome,
+  meson,
+  ninja,
+  python3,
+  desktop-file-utils,
+  libadwaita,
 }:
 
 stdenv.mkDerivation rec {
@@ -23,7 +24,7 @@ stdenv.mkDerivation rec {
   version = "43.beta";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.major version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/gnome-sound-recorder/${lib.versions.major version}/gnome-sound-recorder-${version}.tar.xz";
     sha256 = "bbbbmjsbUv0KtU+aW/Tymctx5SoTrF/fw+dOtGmFpOY=";
   };
 
@@ -38,18 +39,20 @@ stdenv.mkDerivation rec {
     desktop-file-utils
   ];
 
-  buildInputs = [
-    gjs
-    glib
-    gtk4
-    gdk-pixbuf
-    libadwaita
-  ] ++ (with gst_all_1; [
-    gstreamer
-    gst-plugins-base
-    gst-plugins-good
-    gst-plugins-bad # for gstreamer-player-1.0
-  ]);
+  buildInputs =
+    [
+      gjs
+      glib
+      gtk4
+      gdk-pixbuf
+      libadwaita
+    ]
+    ++ (with gst_all_1; [
+      gstreamer
+      gst-plugins-base
+      gst-plugins-good
+      gst-plugins-bad # for gstreamer-player-1.0
+    ]);
 
   postPatch = ''
     chmod +x build-aux/meson_post_install.py
@@ -60,8 +63,8 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
-      attrPath = "gnome.${pname}";
+      packageName = "gnome-sound-recorder";
+      attrPath = "gnome.gnome-sound-recorder";
     };
   };
 
