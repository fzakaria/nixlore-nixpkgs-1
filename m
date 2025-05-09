From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_015/100]_lightsoff:_46.0_=E2=86=92_48.rc?=
Date: Fri, 09 May 2025 02:51:18 +0000
Message-ID: <405453.patch.ce24a0d06987@nixpkgs.nixlore.dev>
In-Reply-To: <405453@nixpkgs.nixlore.dev>
References: <405453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405453/commits/ce24a0d0698732b9d7364003d7900924365cb5a9
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/lightsoff/-/compare/46.0...48.rc

Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/by-name/li/lightsoff/package.nix | 29 +++++++++++----------------
 1 file changed, 12 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/li/lightsoff/package.nix b/pkgs/by-name/li/lightsoff/package.nix
index 16887e030310..eb59d5de0cb8 100644
--- a/pkgs/by-name/li/lightsoff/package.nix
+++ b/pkgs/by-name/li/lightsoff/package.nix
@@ -4,18 +4,15 @@
   fetchurl,
   vala,
   pkg-config,
-  gtk3,
+  glib,
+  gtk4,
+  libadwaita,
   gnome,
-  adwaita-icon-theme,
   gdk-pixbuf,
-  librsvg,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
   gettext,
   itstool,
-  clutter,
-  clutter-gtk,
   libxml2,
-  appstream-glib,
   meson,
   ninja,
   python3,
@@ -23,20 +20,19 @@
 
 stdenv.mkDerivation rec {
   pname = "lightsoff";
-  version = "46.0";
+  version = "48.rc";
 
   src = fetchurl {
     url = "mirror://gnome/sources/lightsoff/${lib.versions.major version}/lightsoff-${version}.tar.xz";
-    hash = "sha256-ZysVMuBkX64C8oN6ltU57c/Uw7pPcuWR3HP+R567i5I=";
+    hash = "sha256-9A4CJzSWBg/9WLveDCH5lUCuI96KqmdWSVveBEa9LkE=";
   };
 
   nativeBuildInputs = [
     vala
     pkg-config
-    wrapGAppsHook3
+    wrapGAppsHook4
     itstool
     gettext
-    appstream-glib
     libxml2
     meson
     ninja
@@ -44,17 +40,16 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    gtk3
-    adwaita-icon-theme
-    gdk-pixbuf
-    librsvg
-    clutter
-    clutter-gtk
+    glib
+    gtk4
+    libadwaita
   ];
 
   postPatch = ''
     chmod +x build-aux/meson_post_install.py
     patchShebangs build-aux/meson_post_install.py
+    substituteInPlace build-aux/meson_post_install.py \
+      --replace-fail "gtk-update-icon-cache" "gtk4-update-icon-cache"
   '';
 
   passthru = {
