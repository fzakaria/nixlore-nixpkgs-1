From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gobject-introspection: pull upstream fix for glibc-2.41 on clang
Date: Sun, 16 Mar 2025 22:18:31 +0000
Message-ID: <390512.patch.ee4d47df3cd6@nixpkgs.nixlore.dev>
In-Reply-To: <390512@nixpkgs.nixlore.dev>
References: <390512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390512/commits/ee4d47df3cd6c03a6de1c0d87f65ef1eeef50aea
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `webkitgtk` fails to build as:

    byteswap.h:35: syntax error, unexpected '{', expecting ',' or ';' in '{' at '{'
---
 .../libraries/gobject-introspection/default.nix          | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
index ef4ad0c3af4a..08673ee1df73 100644
--- a/pkgs/development/libraries/gobject-introspection/default.nix
+++ b/pkgs/development/libraries/gobject-introspection/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchurl,
+  fetchpatch,
   glib,
   flex,
   bison,
@@ -67,6 +68,14 @@ stdenv.mkDerivation (finalAttrs: {
       (replaceVars ./absolute_shlib_path.patch {
         inherit nixStoreDir;
       })
+
+      # Add _Complex support for glibc-2.41:
+      #   https://gitlab.gnome.org/GNOME/gobject-introspection/-/issues/519
+      (fetchpatch {
+        name = "complex-clang.patch";
+        url = "https://gitlab.gnome.org/GNOME/gobject-introspection/-/commit/2812471365c75ab51347a9101771128f8ab283ab.patch";
+        hash = "sha256-MR0tCOVfoAAPUIlT/Y8IYWiz48j1EnhNjUBzvsCUsEI=";
+      })
     ]
     ++ lib.optionals x11Support [
       # Hardcode the cairo shared library path in the Cairo gir shipped with this package.
