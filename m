From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/66] gobject-introspection: Fix getter introspection regression
Date: Thu, 27 Mar 2025 16:31:37 +0000
Message-ID: <393771.patch.8f986f8332e3@nixpkgs.nixlore.dev>
In-Reply-To: <393771@nixpkgs.nixlore.dev>
References: <393771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393771/commits/8f986f8332e32183d5e0cff24fdf3b3a5db4b07c
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was breaking a gjs test:
https://gitlab.gnome.org/GNOME/gjs/-/issues/681
---
 .../libraries/gobject-introspection/default.nix          | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
index 8052dd9b9f63..394f6475d700 100644
--- a/pkgs/development/libraries/gobject-introspection/default.nix
+++ b/pkgs/development/libraries/gobject-introspection/default.nix
@@ -69,12 +69,11 @@ stdenv.mkDerivation (finalAttrs: {
         inherit nixStoreDir;
       })
 
-      # Add _Complex support for glibc-2.41:
-      #   https://gitlab.gnome.org/GNOME/gobject-introspection/-/issues/519
+      # Fix getter heuristics regression
+      # https://gitlab.gnome.org/GNOME/gobject-introspection/-/merge_requests/529
       (fetchpatch {
-        name = "complex-clang.patch";
-        url = "https://gitlab.gnome.org/GNOME/gobject-introspection/-/commit/2812471365c75ab51347a9101771128f8ab283ab.patch";
-        hash = "sha256-MR0tCOVfoAAPUIlT/Y8IYWiz48j1EnhNjUBzvsCUsEI=";
+        url = "https://gitlab.gnome.org/GNOME/gobject-introspection/-/commit/7b2d3699ad117199bc316c7007cc5984c3b09368.patch";
+        hash = "sha256-xFvTanSYg01Kog+nKP84QqDIFCsItNTFqVm14CYRFQs=";
       })
     ]
     ++ lib.optionals x11Support [
