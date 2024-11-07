From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] binary: run meson checks
Date: Thu, 07 Nov 2024 19:30:42 +0000
Message-ID: <354299.patch.9c8c11f5c2d1@nixpkgs.nixlore.dev>
In-Reply-To: <354299@nixpkgs.nixlore.dev>
References: <354299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354299/commits/9c8c11f5c2d1dc232f26335c3e5a98805ce7458b
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also clean up a few things
---
 pkgs/by-name/bi/binary/package.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bi/binary/package.nix b/pkgs/by-name/bi/binary/package.nix
index 311393c9049b..2838820a4618 100644
--- a/pkgs/by-name/bi/binary/package.nix
+++ b/pkgs/by-name/bi/binary/package.nix
@@ -1,23 +1,24 @@
 {
   lib,
-  fetchFromGitHub,
-  python3Packages,
   appstream,
   blueprint-compiler,
   desktop-file-utils,
+  fetchFromGitHub,
   glib,
   gobject-introspection,
+  gtk4,
   libadwaita,
   meson,
   ninja,
   pkg-config,
+  python3Packages,
   wrapGAppsHook4,
 }:
 
 python3Packages.buildPythonApplication rec {
   pname = "binary";
   version = "5.1";
-  format = "other";
+  pyproject = false;
 
   src = fetchFromGitHub {
     owner = "fizzyizzy05";
@@ -26,12 +27,15 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-HBmWaT0cjYz3UAO1r5chFW7KARpL1EnY8wEeR9etPE0=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     appstream
     blueprint-compiler
-    desktop-file-utils
-    glib # need glib-compile-schemas
+    desktop-file-utils # for `desktop-file-validate`
+    glib # for `glib-compile-schemas`
     gobject-introspection
+    gtk4 # for `gtk-update-icon-cache`
     meson
     ninja
     pkg-config
@@ -45,6 +49,13 @@ python3Packages.buildPythonApplication rec {
   dontWrapGApps = true;
   makeWrapperArgs = [ "\${gappsWrapperArgs[@]}" ];
 
+  # NOTE: `postCheck` is intentionally not used here, as the entire checkPhase
+  # is skipped by `buildPythonApplication`
+  # https://github.com/NixOS/nixpkgs/blob/9d4343b7b27a3e6f08fc22ead568233ff24bbbde/pkgs/development/interpreters/python/mk-python-derivation.nix#L296
+  postInstallCheck = ''
+    mesonCheckPhase
+  '';
+
   meta = {
     description = "Small and simple app to convert numbers to a different base";
     homepage = "https://github.com/fizzyizzy05/binary";
