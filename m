From: "Kiara Grouwstra" <kiara.grouwstra@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swaybg: wrap for webp support
Date: Sun, 23 Jun 2024 21:58:42 +0000
Message-ID: <322045.patch.548c2a44797d@nixpkgs.nixlore.dev>
In-Reply-To: <322045@nixpkgs.nixlore.dev>
References: <322045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322045/commits/548c2a44797d9208e3bef5b8a6d3cc998bf7e1c0
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes #321983
---
 pkgs/by-name/sw/swaybg/package.nix | 30 +++++++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/sw/swaybg/package.nix b/pkgs/by-name/sw/swaybg/package.nix
index 6536847abbe4..41aebc057a95 100644
--- a/pkgs/by-name/sw/swaybg/package.nix
+++ b/pkgs/by-name/sw/swaybg/package.nix
@@ -1,7 +1,7 @@
-{ lib, stdenv, fetchFromGitHub
-, meson, ninja, pkg-config, scdoc
-, wayland, wayland-protocols, cairo, gdk-pixbuf
-, wayland-scanner
+{ lib, stdenv, fetchFromGitHub, gnome, libheif, libjxl
+, librsvg, makeWrapper, meson, ninja, pkg-config
+, scdoc, wayland, wayland-protocols, cairo, gdk-pixbuf
+, wayland-scanner, webp-pixbuf-loader, wrapGAppsNoGuiHook
 }:
 
 stdenv.mkDerivation rec {
@@ -17,13 +17,33 @@ stdenv.mkDerivation rec {
 
   strictDeps = true;
   depsBuildBuild = [ pkg-config ];
-  nativeBuildInputs = [ meson ninja pkg-config scdoc wayland-scanner ];
+  nativeBuildInputs = [ meson ninja pkg-config scdoc wayland-scanner makeWrapper wrapGAppsNoGuiHook ];
   buildInputs = [ wayland wayland-protocols cairo gdk-pixbuf ];
 
   mesonFlags = [
     "-Dgdk-pixbuf=enabled" "-Dman-pages=enabled"
   ];
 
+  preFixup = ''
+    makeWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/swaybg ''${makeWrapperArgs[@]}
+  '';
+
+  postInstall = ''
+    # Pull in WebP and JXL support
+    export GDK_PIXBUF_MODULE_FILE="${gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
+      extraLoaders = [
+        libjxl
+        librsvg
+        webp-pixbuf-loader
+        libheif.out
+      ];
+    }}"
+  '';
+
   meta = with lib; {
     description = "Wallpaper tool for Wayland compositors";
     inherit (src.meta) homepage;
