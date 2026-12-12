From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bign-handheld-thumbnailer: 1.2.1 -> 2.0.0
Date: Sat, 12 Dec 2026 16:23:50 +0000
Message-ID: <601415.patch.5006c97edb96@nixpkgs.nixlore.dev>
In-Reply-To: <601415@nixpkgs.nixlore.dev>
References: <601415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601415/commits/5006c97edb96878e3785f6beb6257e1f1f2d0a3f
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/MateusRodCosta/bign-handheld-thumbnailer/releases/tag/v2.0.0
---
 .../bi/bign-handheld-thumbnailer/package.nix        | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/bi/bign-handheld-thumbnailer/package.nix b/pkgs/by-name/bi/bign-handheld-thumbnailer/package.nix
index 59e614e49abc..deafbd4c470f 100644
--- a/pkgs/by-name/bi/bign-handheld-thumbnailer/package.nix
+++ b/pkgs/by-name/bi/bign-handheld-thumbnailer/package.nix
@@ -3,11 +3,9 @@
   stdenv,
   fetchFromGitHub,
   cargo,
-  glib,
   meson,
   ninja,
   nix-update-script,
-  pkg-config,
   rustPlatform,
   rustc,
   versionCheckHook,
@@ -15,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bign-handheld-thumbnailer";
-  version = "1.2.1";
+  version = "2.0.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -24,25 +22,22 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "MateusRodCosta";
     repo = "bign-handheld-thumbnailer";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-RlqwAd1L5r3IQEQe1jY4oFKy615w5N1nB74V6DFTbxw=";
+    hash = "sha256-dt4DBGpwGcpfOl6X1BrUhe+mQ/XKICNoIXuvlM9yWuc=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-VPsmZeZfWOTt2O2E0h7UA4rVRCt4nCD8+7N0G2UrxgI=";
+    hash = "sha256-w4JUXxSb6EGEUy/N7r6ae4l7uYEnKfJnNQFXQcIJUe4=";
   };
 
   nativeBuildInputs = [
     cargo
     meson
     ninja
-    pkg-config
     rustPlatform.cargoSetupHook
     rustc
   ];
 
-  buildInputs = [ glib ];
-
   mesonFlags = [
     (lib.mesonBool "generate_metainfo" true)
     (lib.mesonBool "update_mime_database" false)
@@ -54,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "Thumbnailer for Nintendo handheld systems (Nintendo DS and 3DS) roms and files";
+    description = "Thumbnailer for Nintendo handheld game consoles (DS and 3DS) roms and homebrew";
     homepage = "https://github.com/MateusRodCosta/bign-handheld-thumbnailer";
     changelog = "https://github.com/MateusRodCosta/bign-handheld-thumbnailer/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Plus;
