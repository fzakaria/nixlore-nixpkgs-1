From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] envision-unwrapped: fix update script
Date: Sat, 07 Sep 2024 07:25:21 +0000
Message-ID: <340267.patch.597b2976e791@nixpkgs.nixlore.dev>
In-Reply-To: <340267@nixpkgs.nixlore.dev>
References: <340267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340267/commits/597b2976e7917ce79d43932157aaf9e62c140924
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .../by-name/en/envision-unwrapped/package.nix | 29 ++++++++-----------
 1 file changed, 12 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/en/envision-unwrapped/package.nix b/pkgs/by-name/en/envision-unwrapped/package.nix
index 136491c5c142..caab441723b5 100644
--- a/pkgs/by-name/en/envision-unwrapped/package.nix
+++ b/pkgs/by-name/en/envision-unwrapped/package.nix
@@ -1,31 +1,30 @@
 {
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  writeScript,
   appstream-glib,
-  cargo,
-  meson,
-  ninja,
-  pkg-config,
-  rustPlatform,
-  rustc,
-  wrapGAppsHook4,
   cairo,
+  cargo,
   desktop-file-utils,
+  fetchFromGitLab,
   gdb,
   gdk-pixbuf,
   glib,
   gtk4,
   gtksourceview5,
+  lib,
   libadwaita,
   libgit2,
   libusb1,
+  meson,
+  ninja,
+  nix-update-script,
   openssl,
   pango,
+  pkg-config,
+  rustPlatform,
+  rustc,
+  stdenv,
   vte-gtk4,
+  wrapGAppsHook4,
   zlib,
-  unstableGitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -80,11 +79,7 @@ stdenv.mkDerivation (finalAttrs: {
       --prefix PATH : "${lib.makeBinPath [ gdb ]}"
   '';
 
-  passthru.updateScript = writeScript "envision-update" ''
-    source ${builtins.head (unstableGitUpdater { })}
-
-    cp $tmpdir/Cargo.lock ./pkgs/by-name/en/envision-unwrapped/Cargo.lock
-  '';
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch=main" ]; };
 
   meta = {
     description = "UI for building, configuring and running Monado, the open source OpenXR runtime";
