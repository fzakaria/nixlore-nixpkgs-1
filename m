From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librsvg: generate loaders.cache even when cross compiling
Date: Tue, 25 Feb 2025 07:55:20 +0000
Message-ID: <384957.patch.e98cee5f241e@nixpkgs.nixlore.dev>
In-Reply-To: <384957@nixpkgs.nixlore.dev>
References: <384957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384957/commits/e98cee5f241e131a7c5c1802dd536e938db009b6
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this fixes icons in several gtk applications, e.g. fractal, calls, etc
---
 .../development/libraries/librsvg/default.nix | 26 ++++++++++++++-----
 1 file changed, 20 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/libraries/librsvg/default.nix b/pkgs/development/libraries/librsvg/default.nix
index 5a9d1a9a6121..6ae32480fd52 100644
--- a/pkgs/development/libraries/librsvg/default.nix
+++ b/pkgs/development/libraries/librsvg/default.nix
@@ -11,7 +11,6 @@
   installShellFiles,
   pango,
   freetype,
-  harfbuzz,
   cairo,
   libxml2,
   bzip2,
@@ -25,7 +24,6 @@
   python3Packages,
   gnome,
   vala,
-  writeShellScript,
   shared-mime-info,
   # Requires building a cdylib.
   withPixbufLoader ? !stdenv.hostPlatform.isStatic,
@@ -71,10 +69,28 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     (fetchpatch {
+      # merged in 2.60.0-beta.0
       name = "cross-introspection.patch";
       url = "https://gitlab.gnome.org/GNOME/librsvg/-/commit/84f24b1f5767f807f8d0442bbf3f149a0defcf78.patch";
       hash = "sha256-FRyAYCCP3eu7YDUS6g7sKCdbq2nU8yQdbdVaQwLrlhE=";
     })
+    (fetchpatch {
+      # merged in 2.60.0-beta.0; required for cross-gdk-pixbuf-loader.patch to apply
+      name = "Replace-CRLF-with-just-LF-in-a-few-remaining-files-that-had-them";
+      url = "https://gitlab.gnome.org/GNOME/librsvg/-/commit/8c93369806283feafd060f4507111344e1110f79.patch";
+      hash = "sha256-FU6ZiWhXm8jPhGGuNKqlxDIEXu2bSfq1MWyQoADqLZA=";
+    })
+    (fetchpatch {
+      # merged in 2.60.0-beta.0; required for cross-gdk-pixbuf-loader.patch to apply
+      name = "do-not-look-for-gdk-pixbuf-query-loaders-in-cross-builds.patch";
+      url = "https://gitlab.gnome.org/GNOME/librsvg/-/commit/ce2957acb7b0b5d7f75f47a3c503f5532aa698a6.patch";
+      hash = "sha256-f0Mdt4GjycIkM/k68KRsR0Hv2C+gaieQ4WnhjPbA5vs=";
+    })
+    (fetchpatch {
+      name = "cross-gdk-pixbuf-loader.patch";
+      url = "https://gitlab.gnome.org/GNOME/librsvg/-/merge_requests/1095.patch";
+      hash = "sha256-4R/DfDkNn7WhgBy526v309FzK6znCt2dV/ooz4LYrVU=";
+    })
   ];
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -92,7 +108,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs =
     [
-      gdk-pixbuf
       installShellFiles
       pkg-config
       meson
@@ -146,7 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
   doCheck = !stdenv.isDarwin && !stdenv.hostPlatform.isi686;
 
   env = {
-    PKG_CONFIG_GDK_PIXBUF_2_0_GDK_PIXBUF_QUERY_LOADERS = writeShellScript "gdk-pixbuf-loader-loaders-wrapped" ''
+    PKG_CONFIG_GDK_PIXBUF_2_0_GDK_PIXBUF_QUERY_LOADERS = buildPackages.writeShellScript "gdk-pixbuf-loader-loaders-wrapped" ''
       ${lib.optionalString (stdenv.hostPlatform.emulatorAvailable buildPackages) (stdenv.hostPlatform.emulator buildPackages)} ${lib.getDev gdk-pixbuf}/bin/gdk-pixbuf-query-loaders
     '';
   };
@@ -178,8 +193,7 @@ stdenv.mkDerivation (finalAttrs: {
     let
       emulator = stdenv.hostPlatform.emulator buildPackages;
     in
-    # Not generated when cross compiling.
-    lib.optionalString (lib.systems.equals stdenv.buildPlatform stdenv.hostPlatform) ''
+    lib.optionalString withPixbufLoader ''
       # Merge gdkpixbuf and librsvg loaders
       GDK_PIXBUF=$out/${gdk-pixbuf.binaryDir}
       cat ${lib.getLib gdk-pixbuf}/${gdk-pixbuf.binaryDir}/loaders.cache $GDK_PIXBUF/loaders.cache > $GDK_PIXBUF/loaders.cache.tmp
