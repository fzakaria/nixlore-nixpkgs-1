From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vips: fix use of gobject-introspection
Date: Wed, 05 Mar 2025 21:35:29 +0000
Message-ID: <387409.patch.03b564110f5e@nixpkgs.nixlore.dev>
In-Reply-To: <387409@nixpkgs.nixlore.dev>
References: <387409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387409/commits/03b564110f5ecb8ff1af7e5f45bc1d7456bd7240
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gobject-introspection fails unless it can emulate the platform it's
introspecting for. The added clause is copied from other packages that
use it.
---
 pkgs/by-name/vi/vips/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
index 11b1176e90b4..cbfffd772b13 100644
--- a/pkgs/by-name/vi/vips/package.nix
+++ b/pkgs/by-name/vi/vips/package.nix
@@ -10,6 +10,7 @@
   meson,
   ninja,
   pkg-config,
+  buildPackages,
 
   # Build inputs
   ApplicationServices,
@@ -42,6 +43,9 @@
   openslide,
   pango,
   poppler,
+  withIntrospection ?
+    lib.meta.availableOn stdenv.hostPlatform gobject-introspection
+    && stdenv.hostPlatform.emulatorAvailable buildPackages,
 
   # passthru
   testers,
@@ -128,6 +132,7 @@ stdenv.mkDerivation (finalAttrs: {
     [
       (lib.mesonEnable "pdfium" false)
       (lib.mesonEnable "nifti" false)
+      (lib.mesonEnable "introspection" withIntrospection)
     ]
     ++ lib.optional (!stdenv.hostPlatform.isDarwin) (lib.mesonBool "gtk_doc" true)
     ++ lib.optional (imagemagick == null) (lib.mesonEnable "magick" false);
