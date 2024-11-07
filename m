From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] identity: use best practices & cleanup
Date: Thu, 07 Nov 2024 20:58:16 +0000
Message-ID: <354325.patch.fbcf962708ba@nixpkgs.nixlore.dev>
In-Reply-To: <354325@nixpkgs.nixlore.dev>
References: <354325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354325/commits/fbcf962708ba159bbb7c3b80a0e73ce4dc21424d
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/id/identity/package.nix | 29 ++++++++++++++++------------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/id/identity/package.nix b/pkgs/by-name/id/identity/package.nix
index b34219b9a851..bcfa4d3178ca 100644
--- a/pkgs/by-name/id/identity/package.nix
+++ b/pkgs/by-name/id/identity/package.nix
@@ -1,14 +1,13 @@
 {
   lib,
   stdenv,
-  fetchFromGitLab,
-  rustPlatform,
-  cargo,
-  rustc,
   appstream,
   blueprint-compiler,
+  cargo,
   dav1d,
   desktop-file-utils,
+  fetchFromGitLab,
+  glib,
   gst_all_1,
   gtk4,
   lcms,
@@ -17,12 +16,14 @@
   libwebp,
   meson,
   ninja,
-  pkg-config,
   nix-update-script,
+  pkg-config,
+  rustPlatform,
+  rustc,
   wrapGAppsHook4,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "identity";
   version = "0.7.0";
 
@@ -30,26 +31,30 @@ stdenv.mkDerivation rec {
     domain = "gitlab.gnome.org";
     owner = "YaLTeR";
     repo = "identity";
-    rev = "v${version}";
+    rev = "refs/tags/v${finalAttrs.version}";
     hash = "sha256-h8/mWGuosBiQRpoW8rINJht/7UBVEnUnTKY5HBCAyw4=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
-    inherit pname version src;
+    inherit (finalAttrs) pname version src;
     hash = "sha256-oO7l4zVKR93fFLqkY67DfzrAA9kUN06ov9ogwDuaVlE=";
   };
 
+  strictDeps = true;
+
   nativeBuildInputs = [
     appstream
     blueprint-compiler
     cargo
-    desktop-file-utils
+    desktop-file-utils # for `desktop-file-validate`
+    glib # for `glib-compile-schemas`
+    gtk4 # for `gtk-update-icon-cache`
     meson
     ninja
     pkg-config
-    rustc
     rustPlatform.cargoCheckHook
     rustPlatform.cargoSetupHook
+    rustc
     wrapGAppsHook4
   ];
 
@@ -63,8 +68,8 @@ stdenv.mkDerivation rec {
     gtk4
     lcms
     libadwaita
-    libwebp
     libseccomp
+    libwebp
   ];
 
   mesonBuildType = "release";
@@ -91,4 +96,4 @@ stdenv.mkDerivation rec {
     mainProgram = "identity";
     platforms = lib.platforms.linux;
   };
-}
+})
