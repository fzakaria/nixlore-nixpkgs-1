From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gtk4: 4.14.5 -> 4.16.1
Date: Tue, 24 Sep 2024 03:12:27 +0000
Message-ID: <344108.patch.14262dbdffd0@nixpkgs.nixlore.dev>
In-Reply-To: <344108@nixpkgs.nixlore.dev>
References: <344108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344108/commits/14262dbdffd04708ba886a7dc5a062324990a62a
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog-Reviewed-By: ocfox <i@ocfox.me>
---
 pkgs/development/libraries/gtk/4.x.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
index 3a144b2de3ac..b371c3bccdb5 100644
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ b/pkgs/development/libraries/gtk/4.x.nix
@@ -46,6 +46,7 @@
 , wayland
 , wayland-protocols
 , wayland-scanner
+, docutils
 , xineramaSupport ? stdenv.isLinux
 , cupsSupport ? stdenv.isLinux
 , compileSchemas ? stdenv.hostPlatform.emulatorAvailable buildPackages
@@ -69,7 +70,7 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gtk4";
-  version = "4.14.5";
+  version = "4.16.1";
 
   outputs = [ "out" "dev" ] ++ lib.optionals x11Support [ "devdoc" ];
   outputBin = "dev";
@@ -81,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = with finalAttrs; "mirror://gnome/sources/gtk/${lib.versions.majorMinor version}/gtk-${version}.tar.xz";
-    hash = "sha256-VUfyufAGsTOZPgcLh8F4BOBR79o5E/6soRCPor5B4k0=";
+    hash = "sha256-kmoeq9SB+b+iVTj5UBb9/Pr5Y7L5C0CuaekN71SZIVw=";
   };
 
   depsBuildBuild = [
@@ -98,6 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
     python3
     sassc
     gi-docgen
+    docutils # for rst2man, rst2html5
     libxml2 # for xmllint
   ] ++ lib.optionals (compileSchemas && !stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     mesonEmulatorHook
