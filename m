From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 81/93] gnome.gdm: Format with nixfmt
Date: Sun, 11 Aug 2024 14:14:51 +0000
Message-ID: <333917.patch.214a26c550d5@nixpkgs.nixlore.dev>
In-Reply-To: <333917@nixpkgs.nixlore.dev>
References: <333917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333917/commits/214a26c550d5edc19cec7227baf12e3f5787c87e
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/core/gdm/default.nix | 78 +++++++++++++-----------
 1 file changed, 44 insertions(+), 34 deletions(-)

diff --git a/pkgs/desktops/gnome/core/gdm/default.nix b/pkgs/desktops/gnome/core/gdm/default.nix
index 3bf5ca788e02..23d1a317167f 100644
--- a/pkgs/desktops/gnome/core/gdm/default.nix
+++ b/pkgs/desktops/gnome/core/gdm/default.nix
@@ -1,35 +1,36 @@
-{ lib
-, stdenv
-, fetchurl
-, fetchpatch
-, substituteAll
-, meson
-, ninja
-, pkg-config
-, glib
-, json-glib
-, itstool
-, xorg
-, accountsservice
-, libX11
-, gnome
-, systemd
-, dconf
-, gtk3
-, libcanberra-gtk3
-, pam
-, libgudev
-, libselinux
-, keyutils
-, audit
-, gobject-introspection
-, plymouth
-, coreutils
-, xorgserver
-, xwayland
-, dbus
-, nixos-icons
-, runCommand
+{
+  lib,
+  stdenv,
+  fetchurl,
+  fetchpatch,
+  substituteAll,
+  meson,
+  ninja,
+  pkg-config,
+  glib,
+  json-glib,
+  itstool,
+  xorg,
+  accountsservice,
+  libX11,
+  gnome,
+  systemd,
+  dconf,
+  gtk3,
+  libcanberra-gtk3,
+  pam,
+  libgudev,
+  libselinux,
+  keyutils,
+  audit,
+  gobject-introspection,
+  plymouth,
+  coreutils,
+  xorgserver,
+  xwayland,
+  dbus,
+  nixos-icons,
+  runCommand,
 }:
 
 let
@@ -45,7 +46,10 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "gdm";
   version = "46.2";
 
-  outputs = [ "out" "dev" ];
+  outputs = [
+    "out"
+    "dev"
+  ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/gdm/${lib.versions.major finalAttrs.version}/gdm-${finalAttrs.version}.tar.xz";
@@ -103,7 +107,13 @@ stdenv.mkDerivation (finalAttrs: {
     # Change hardcoded paths to nix store paths.
     (substituteAll {
       src = ./fix-paths.patch;
-      inherit coreutils plymouth xorgserver xwayland dbus;
+      inherit
+        coreutils
+        plymouth
+        xorgserver
+        xwayland
+        dbus
+        ;
     })
 
     # The following patches implement certain environment variables in GDM which are set by
