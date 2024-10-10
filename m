From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-desktop: add withSystemd option
Date: Thu, 10 Oct 2024 15:18:09 +0000
Message-ID: <347755.patch.5390ab401d3b@nixpkgs.nixlore.dev>
In-Reply-To: <347755@nixpkgs.nixlore.dev>
References: <347755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347755/commits/5390ab401d3b64901b5bc0545227d71561d21037
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 7f2a6f17fccf ("xdg-desktop-portal-gtk: Enable all default
portals unconditionally"), building gnome-desktop is necessary to
build xdg-desktop-portal-gtk, but it wasn't possible for systems that
can't use systemd.

I've called the option "withSystemd" as it's the most common name for
this kind of option in Nixpkgs.
---
 pkgs/development/libraries/gnome-desktop/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gnome-desktop/default.nix b/pkgs/development/libraries/gnome-desktop/default.nix
index 381da5b8f9fd..d565b6ab79c4 100644
--- a/pkgs/development/libraries/gnome-desktop/default.nix
+++ b/pkgs/development/libraries/gnome-desktop/default.nix
@@ -18,11 +18,13 @@
 , wayland
 , libseccomp
 , systemd
+, udev
 , bubblewrap
 , gobject-introspection
 , gtk-doc
 , docbook-xsl-nons
 , gsettings-desktop-schemas
+, withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd
 }:
 
 stdenv.mkDerivation rec {
@@ -64,11 +66,13 @@ stdenv.mkDerivation rec {
     gtk3
     gtk4
     glib
+  ] ++ lib.optionals withSystemd [
+    systemd
   ] ++ lib.optionals stdenv.hostPlatform.isLinux [
     bubblewrap
     wayland
     libseccomp
-    systemd
+    udev
   ];
 
   propagatedBuildInputs = [
@@ -78,8 +82,8 @@ stdenv.mkDerivation rec {
   mesonFlags = [
     "-Dgtk_doc=true"
     "-Ddesktop_docs=false"
+    (lib.mesonEnable "systemd" withSystemd)
   ] ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
-    "-Dsystemd=disabled"
     "-Dudev=disabled"
   ];
 
