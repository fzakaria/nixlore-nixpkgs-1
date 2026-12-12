From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bign-handheld-thumbnailer: modernize
Date: Sat, 12 Dec 2026 16:23:49 +0000
Message-ID: <601415.patch.c23487d4d1f2@nixpkgs.nixlore.dev>
In-Reply-To: <601415@nixpkgs.nixlore.dev>
References: <601415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601415/commits/c23487d4d1f2d1c3366a5f0e30d11aae4133e93d
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bi/bign-handheld-thumbnailer/package.nix  | 38 +++++++++----------
 1 file changed, 17 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/bi/bign-handheld-thumbnailer/package.nix b/pkgs/by-name/bi/bign-handheld-thumbnailer/package.nix
index 7a556a3a73f8..41b0b6b8dd3d 100644
--- a/pkgs/by-name/bi/bign-handheld-thumbnailer/package.nix
+++ b/pkgs/by-name/bi/bign-handheld-thumbnailer/package.nix
@@ -1,8 +1,8 @@
 {
   lib,
-  bign-handheld-thumbnailer,
-  cargo,
+  stdenv,
   fetchFromGitHub,
+  cargo,
   glib,
   meson,
   ninja,
@@ -10,14 +10,16 @@
   pkg-config,
   rustPlatform,
   rustc,
-  stdenv,
-  testers,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bign-handheld-thumbnailer";
   version = "1.2.1";
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "MateusRodCosta";
     repo = "bign-handheld-thumbnailer";
@@ -25,13 +27,6 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-RlqwAd1L5r3IQEQe1jY4oFKy615w5N1nB74V6DFTbxw=";
   };
 
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) pname version src;
-    hash = "sha256-VPsmZeZfWOTt2O2E0h7UA4rVRCt4nCD8+7N0G2UrxgI=";
-  };
-
-  strictDeps = true;
-
   nativeBuildInputs = [
     cargo
     meson
@@ -44,26 +39,27 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [ glib ];
 
   mesonFlags = [
-    "-Dupdate_mime_database=false"
+    (lib.mesonBool "generate_metainfo" true)
+    (lib.mesonBool "update_mime_database" false)
   ];
 
-  passthru = {
-    tests.version = testers.testVersion {
-      package = bign-handheld-thumbnailer;
-      version = "v${finalAttrs.version}";
-    };
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
 
-    updateScript = nix-update-script { };
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-VPsmZeZfWOTt2O2E0h7UA4rVRCt4nCD8+7N0G2UrxgI=";
   };
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Thumbnailer for Nintendo handheld systems (Nintendo DS and 3DS) roms and files";
     homepage = "https://github.com/MateusRodCosta/bign-handheld-thumbnailer";
-    changelog = "https://github.com/MateusRodCosta/bign-handheld-thumbnailer/releases/tag/v${finalAttrs.version}";
+    changelog = "https://github.com/MateusRodCosta/bign-handheld-thumbnailer/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ getchoo ];
+    platforms = lib.platforms.unix;
     mainProgram = "bign-handheld-thumbnailer";
-    # This is based on GIO
-    inherit (glib.meta) platforms;
   };
 })
