From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/93] gnome.gnome-color-manager: Format with nixfmt
Date: Sun, 11 Aug 2024 14:14:05 +0000
Message-ID: <333917.patch.3839d9787be9@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/3839d9787be953b9f5bbe7b2e2ba1bc7fac44801
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../core/gnome-color-manager/default.nix      | 50 +++++++++----------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/desktops/gnome/core/gnome-color-manager/default.nix b/pkgs/desktops/gnome/core/gnome-color-manager/default.nix
index 81681925b4cd..afdf6cf3fe92 100644
--- a/pkgs/desktops/gnome/core/gnome-color-manager/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-color-manager/default.nix
@@ -1,22 +1,24 @@
-{ lib, stdenv
-, fetchurl
-, meson
-, ninja
-, pkg-config
-, gettext
-, itstool
-, desktop-file-utils
-, gnome
-, glib
-, gtk3
-, libexif
-, libtiff
-, colord
-, colord-gtk
-, libcanberra-gtk3
-, lcms2
-, vte
-, exiv2
+{
+  lib,
+  stdenv,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  gettext,
+  itstool,
+  desktop-file-utils,
+  gnome,
+  glib,
+  gtk3,
+  libexif,
+  libtiff,
+  colord,
+  colord-gtk,
+  libcanberra-gtk3,
+  lcms2,
+  vte,
+  exiv2,
 }:
 
 stdenv.mkDerivation rec {
@@ -24,13 +26,11 @@ stdenv.mkDerivation rec {
   version = "3.32.0";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/gnome-color-manager/${lib.versions.majorMinor version}/gnome-color-manager-${version}.tar.xz";
     sha256 = "1vpxa2zjz3lkq9ldjg0fl65db9s6b4kcs8nyaqfz3jygma7ifg3w";
   };
 
-  patches = [
-    ./0001-Fix-build-with-Exiv2-0.28.patch
-  ];
+  patches = [ ./0001-Fix-build-with-Exiv2-0.28.patch ];
 
   nativeBuildInputs = [
     meson
@@ -59,8 +59,8 @@ stdenv.mkDerivation rec {
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
-      attrPath = "gnome.${pname}";
+      packageName = "gnome-color-manager";
+      attrPath = "gnome.gnome-color-manager";
       freeze = true;
     };
   };
