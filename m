From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/93] gnome.gnome-software: Format with nixfmt
Date: Sun, 11 Aug 2024 14:14:07 +0000
Message-ID: <333917.patch.4f1ded697ab7@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/4f1ded697ab711d758d574972a9ed1be6027b392
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gnome/core/gnome-software/default.nix     | 89 +++++++++----------
 1 file changed, 43 insertions(+), 46 deletions(-)

diff --git a/pkgs/desktops/gnome/core/gnome-software/default.nix b/pkgs/desktops/gnome/core/gnome-software/default.nix
index 3a6748723636..c7d2dc271f7a 100644
--- a/pkgs/desktops/gnome/core/gnome-software/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-software/default.nix
@@ -1,43 +1,44 @@
-{ lib
-, stdenv
-, fetchurl
-, substituteAll
-, pkg-config
-, meson
-, ninja
-, gettext
-, gnome
-, wrapGAppsHook4
-, packagekit
-, ostree
-, glib
-, appstream
-, libsoup_3
-, libadwaita
-, polkit
-, isocodes
-, gspell
-, libxslt
-, gobject-introspection
-, flatpak
-, fwupd
-, gtk4
-, gsettings-desktop-schemas
-, gnome-desktop
-, libgudev
-, libxmlb
-, malcontent
-, json-glib
-, glib-networking
-, libsecret
-, valgrind-light
-, docbook-xsl-nons
-, docbook_xml_dtd_42
-, docbook_xml_dtd_43
-, gtk-doc
-, desktop-file-utils
-, libsysprof-capture
-, gst_all_1
+{
+  lib,
+  stdenv,
+  fetchurl,
+  substituteAll,
+  pkg-config,
+  meson,
+  ninja,
+  gettext,
+  gnome,
+  wrapGAppsHook4,
+  packagekit,
+  ostree,
+  glib,
+  appstream,
+  libsoup_3,
+  libadwaita,
+  polkit,
+  isocodes,
+  gspell,
+  libxslt,
+  gobject-introspection,
+  flatpak,
+  fwupd,
+  gtk4,
+  gsettings-desktop-schemas,
+  gnome-desktop,
+  libgudev,
+  libxmlb,
+  malcontent,
+  json-glib,
+  glib-networking,
+  libsecret,
+  valgrind-light,
+  docbook-xsl-nons,
+  docbook_xml_dtd_42,
+  docbook_xml_dtd_43,
+  gtk-doc,
+  desktop-file-utils,
+  libsysprof-capture,
+  gst_all_1,
 }:
 
 let
@@ -99,16 +100,12 @@ stdenv.mkDerivation (finalAttrs: {
     # For video screenshots
     gst_all_1.gst-plugins-base
     gst_all_1.gst-plugins-good
-  ] ++ lib.optionals withFwupd [
-    fwupd
-  ];
+  ] ++ lib.optionals withFwupd [ fwupd ];
 
   mesonFlags = [
     # Requires /etc/machine-id, D-Bus system bus, etc.
     "-Dtests=false"
-  ] ++ lib.optionals (!withFwupd) [
-    "-Dfwupd=false"
-  ];
+  ] ++ lib.optionals (!withFwupd) [ "-Dfwupd=false" ];
 
   passthru = {
     updateScript = gnome.updateScript {
