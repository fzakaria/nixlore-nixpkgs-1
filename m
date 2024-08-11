From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/93] gnome.gnome-boxes: Format with nixfmt
Date: Sun, 11 Aug 2024 14:13:35 +0000
Message-ID: <333917.patch.f6245d22dc13@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/f6245d22dc133c5ce612170830cc19704433b667
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/apps/gnome-boxes/default.nix        | 114 +++++++++---------
 1 file changed, 60 insertions(+), 54 deletions(-)

diff --git a/pkgs/desktops/gnome/apps/gnome-boxes/default.nix b/pkgs/desktops/gnome/apps/gnome-boxes/default.nix
index 613dbe758f24..580a761bed7b 100644
--- a/pkgs/desktops/gnome/apps/gnome-boxes/default.nix
+++ b/pkgs/desktops/gnome/apps/gnome-boxes/default.nix
@@ -1,50 +1,51 @@
-{ stdenv
-, lib
-, fetchurl
-, meson
-, ninja
-, wrapGAppsHook3
-, pkg-config
-, gettext
-, itstool
-, libvirt-glib
-, glib
-, gobject-introspection
-, libxml2
-, gtk3
-, libvirt
-, spice-gtk
-, spice-protocol
-, libhandy
-, libsoup_3
-, libosinfo
-, systemd
-, vala
-, libcap
-, yajl
-, gmp
-, gdbm
-, cyrus_sasl
-, gnome
-, adwaita-icon-theme
-, librsvg
-, desktop-file-utils
-, mtools
-, cdrkit
-, libcdio
-, libusb1
-, libarchive
-, acl
-, libgudev
-, libcap_ng
-, numactl
-, libapparmor
-, json-glib
-, webkitgtk_4_1
-, vte
-, glib-networking
-, qemu-utils
-, libportal-gtk3
+{
+  stdenv,
+  lib,
+  fetchurl,
+  meson,
+  ninja,
+  wrapGAppsHook3,
+  pkg-config,
+  gettext,
+  itstool,
+  libvirt-glib,
+  glib,
+  gobject-introspection,
+  libxml2,
+  gtk3,
+  libvirt,
+  spice-gtk,
+  spice-protocol,
+  libhandy,
+  libsoup_3,
+  libosinfo,
+  systemd,
+  vala,
+  libcap,
+  yajl,
+  gmp,
+  gdbm,
+  cyrus_sasl,
+  gnome,
+  adwaita-icon-theme,
+  librsvg,
+  desktop-file-utils,
+  mtools,
+  cdrkit,
+  libcdio,
+  libusb1,
+  libarchive,
+  acl,
+  libgudev,
+  libcap_ng,
+  numactl,
+  libapparmor,
+  json-glib,
+  webkitgtk_4_1,
+  vte,
+  glib-networking,
+  qemu-utils,
+  libportal-gtk3,
 }:
 
 stdenv.mkDerivation rec {
@@ -52,7 +53,7 @@ stdenv.mkDerivation rec {
   version = "46.1";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/${pname}/${lib.versions.major version}/${pname}-${version}.tar.xz";
+    url = "mirror://gnome/sources/gnome-boxes/${lib.versions.major version}/gnome-boxes-${version}.tar.xz";
     hash = "sha256-kAwXf2diZANwpmNM+efTzYIH5Jg2eopmemtzGwQRYDY=";
   };
 
@@ -80,9 +81,7 @@ stdenv.mkDerivation rec {
   ];
 
   # Required for USB redirection PolicyKit rules file
-  propagatedUserEnvPkgs = [
-    spice-gtk
-  ];
+  propagatedUserEnvPkgs = [ spice-gtk ];
 
   buildInputs = [
     acl
@@ -118,13 +117,20 @@ stdenv.mkDerivation rec {
   ];
 
   preFixup = ''
-    gappsWrapperArgs+=(--prefix PATH : "${lib.makeBinPath [ mtools cdrkit libcdio qemu-utils ]}")
+    gappsWrapperArgs+=(--prefix PATH : "${
+      lib.makeBinPath [
+        mtools
+        cdrkit
+        libcdio
+        qemu-utils
+      ]
+    }")
   '';
 
   passthru = {
     updateScript = gnome.updateScript {
-      packageName = pname;
-      attrPath = "gnome.${pname}";
+      packageName = "gnome-boxes";
+      attrPath = "gnome.gnome-boxes";
     };
   };
 
