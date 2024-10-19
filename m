From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] viewnior: add webp support
Date: Sat, 19 Oct 2024 17:10:52 +0000
Message-ID: <349819.patch.40a4bd08fe59@nixpkgs.nixlore.dev>
In-Reply-To: <349819@nixpkgs.nixlore.dev>
References: <349819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/349819/commits/40a4bd08fe59dd3c24807b28b19cecbcd48d5bc4
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and fix

```
(viewnior:2739789): Gtk-WARNING **: 23:12:19.403: Could not load a pixbuf from icon theme.
This may indicate that pixbuf loaders or the mime database could not be found.
```
---
 pkgs/applications/graphics/viewnior/default.nix | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/graphics/viewnior/default.nix b/pkgs/applications/graphics/viewnior/default.nix
index 70d28b6e5aee..8f7b72db2f50 100644
--- a/pkgs/applications/graphics/viewnior/default.nix
+++ b/pkgs/applications/graphics/viewnior/default.nix
@@ -1,5 +1,5 @@
 { lib, stdenv, fetchFromGitHub, fetchpatch, meson, ninja, pkg-config, desktop-file-utils, gtk3, libpng, exiv2, lcms
-, intltool, gettext, shared-mime-info, glib, gdk-pixbuf, perl}:
+, intltool, gettext, shared-mime-info, glib, gdk-pixbuf, perl, wrapGAppsHook3, webp-pixbuf-loader, gnome, librsvg}:
 
 stdenv.mkDerivation rec {
   pname = "viewnior-gtk3";
@@ -22,6 +22,7 @@ stdenv.mkDerivation rec {
     desktop-file-utils
     intltool
     gettext
+    wrapGAppsHook3
   ];
 
   buildInputs = [
@@ -35,6 +36,17 @@ stdenv.mkDerivation rec {
     perl
   ];
 
+  postInstall = ''
+    export GDK_PIXBUF_MODULE_FILE="${
+      gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
+        extraLoaders = [
+          webp-pixbuf-loader
+          librsvg
+        ];
+      }
+    }"
+  '';
+
   meta = with lib; {
     description = "Fast and simple image viewer";
     longDescription =
