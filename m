From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] treewide: adopt new cargo-tauri versions
Date: Thu, 03 Oct 2024 23:51:39 +0000
Message-ID: <346277.patch.9ae02ff8a81a@nixpkgs.nixlore.dev>
In-Reply-To: <346277@nixpkgs.nixlore.dev>
References: <346277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346277/commits/9ae02ff8a81ac670d3bdaf561d1540885a6e736f
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alcom/package.nix             |  4 ++--
 pkgs/by-name/al/alexandria/package.nix        |  4 ++--
 pkgs/by-name/ci/cinny-desktop/package.nix     |  4 ++--
 pkgs/by-name/en/en-croissant/package.nix      |  4 ++--
 pkgs/by-name/ga/gale/package.nix              | 23 +------------------
 pkgs/by-name/gi/gitbutler/package.nix         |  4 ++--
 pkgs/by-name/in/insulator2/package.nix        |  4 ++--
 .../mo/modrinth-app-unwrapped/package.nix     |  4 ++--
 pkgs/by-name/mo/mouse-actions-gui/package.nix |  4 ++--
 pkgs/by-name/po/pot/package.nix               |  4 ++--
 pkgs/by-name/su/surrealist/package.nix        | 19 +--------------
 pkgs/by-name/tr/treedome/package.nix          |  4 ++--
 pkgs/by-name/we/wealthfolio/package.nix       |  4 ++--
 13 files changed, 24 insertions(+), 62 deletions(-)

diff --git a/pkgs/by-name/al/alcom/package.nix b/pkgs/by-name/al/alcom/package.nix
index feadc10f9674..f61070487d0d 100644
--- a/pkgs/by-name/al/alcom/package.nix
+++ b/pkgs/by-name/al/alcom/package.nix
@@ -1,7 +1,7 @@
 {
   buildDotnetModule,
   cargo-about,
-  cargo-tauri,
+  cargo-tauri_1,
   dotnetCorePackages,
   fetchFromGitHub,
   fetchNpmDeps,
@@ -59,7 +59,7 @@ rustPlatform.buildRustPackage {
 
   nativeBuildInputs = [
     cargo-about
-    cargo-tauri.hook
+    cargo-tauri_1.hook
     dotnetSdk
     nodejs
     npmHooks.npmConfigHook
diff --git a/pkgs/by-name/al/alexandria/package.nix b/pkgs/by-name/al/alexandria/package.nix
index 38039587ac55..41707c2e58f6 100644
--- a/pkgs/by-name/al/alexandria/package.nix
+++ b/pkgs/by-name/al/alexandria/package.nix
@@ -11,7 +11,7 @@
   fetchNpmDeps,
   gtk3,
   wrapGAppsHook3,
-  cargo-tauri,
+  cargo-tauri_1,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -43,7 +43,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   nativeBuildInputs = [
-    cargo-tauri.hook
+    cargo-tauri_1.hook
     nodejs
     npmHooks.npmConfigHook
     pkg-config
diff --git a/pkgs/by-name/ci/cinny-desktop/package.nix b/pkgs/by-name/ci/cinny-desktop/package.nix
index 48bbe1fe8427..44bf035afb76 100644
--- a/pkgs/by-name/ci/cinny-desktop/package.nix
+++ b/pkgs/by-name/ci/cinny-desktop/package.nix
@@ -4,7 +4,7 @@
   darwin,
   fetchFromGitHub,
   rustPlatform,
-  cargo-tauri,
+  cargo-tauri_1,
   cinny,
   desktop-file-utils,
   wrapGAppsHook3,
@@ -71,7 +71,7 @@ rustPlatform.buildRustPackage rec {
   nativeBuildInputs = [
     wrapGAppsHook3
     pkg-config
-    cargo-tauri.hook
+    cargo-tauri_1.hook
     desktop-file-utils
   ];
 
diff --git a/pkgs/by-name/en/en-croissant/package.nix b/pkgs/by-name/en/en-croissant/package.nix
index e29246d2a5d5..a1f7e4431063 100644
--- a/pkgs/by-name/en/en-croissant/package.nix
+++ b/pkgs/by-name/en/en-croissant/package.nix
@@ -6,7 +6,7 @@
 
   pnpm_9,
   nodejs,
-  cargo-tauri,
+  cargo-tauri_1,
   pkg-config,
   wrapGAppsHook3,
   makeBinaryWrapper,
@@ -50,7 +50,7 @@ rustPlatform.buildRustPackage rec {
     [
       pnpm_9.configHook
       nodejs
-      cargo-tauri.hook
+      cargo-tauri_1.hook
       pkg-config
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [ wrapGAppsHook3 ]
diff --git a/pkgs/by-name/ga/gale/package.nix b/pkgs/by-name/ga/gale/package.nix
index c7863715c7ae..96d611dd8889 100644
--- a/pkgs/by-name/ga/gale/package.nix
+++ b/pkgs/by-name/ga/gale/package.nix
@@ -16,27 +16,6 @@
   webkitgtk_4_1,
 }:
 
-let
-  cargo-tauri_2 =
-    let
-      pname = "cargo-tauri";
-      version = "2.0.0-rc.3";
-      src = fetchFromGitHub {
-        owner = "tauri-apps";
-        repo = "tauri";
-        rev = "tauri-v${version}";
-        hash = "sha256-PV8m/MzYgbY4Hv71dZrqVbrxmxrwFfOAraLJIaQk6FQ=";
-      };
-    in
-    cargo-tauri.overrideAttrs {
-      inherit src version;
-      cargoDeps = rustPlatform.fetchCargoTarball {
-        inherit pname version src;
-        sourceRoot = "${src.name}/tooling/cli";
-        hash = "sha256-JPlMaoPw6a7D20KQH7iuhHKfGT5oUKf55tMaMYEM/Z4=";
-      };
-    };
-in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gale";
   version = "0.8.11";
@@ -68,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     npmHooks.npmConfigHook
     nodejs
     rustPlatform.cargoSetupHook
-    (cargo-tauri.hook.override { cargo-tauri = cargo-tauri_2; })
+    cargo-tauri.hook
     rustPlatform.cargoCheckHook
     pkg-config
     wrapGAppsHook3
diff --git a/pkgs/by-name/gi/gitbutler/package.nix b/pkgs/by-name/gi/gitbutler/package.nix
index ea4ee4717e53..0ecbc073e3ea 100644
--- a/pkgs/by-name/gi/gitbutler/package.nix
+++ b/pkgs/by-name/gi/gitbutler/package.nix
@@ -6,7 +6,7 @@
   fetchFromGitHub,
   pnpm_9,
   wrapGAppsHook3,
-  cargo-tauri,
+  cargo-tauri_1,
   darwin,
   desktop-file-utils,
   esbuild,
@@ -55,7 +55,7 @@ rustPlatform.buildRustPackage rec {
   };
 
   nativeBuildInputs = [
-    cargo-tauri.hook
+    cargo-tauri_1.hook
     desktop-file-utils
     jq
     moreutils
diff --git a/pkgs/by-name/in/insulator2/package.nix b/pkgs/by-name/in/insulator2/package.nix
index bf26c7c8ba9e..876f89b4ca1a 100644
--- a/pkgs/by-name/in/insulator2/package.nix
+++ b/pkgs/by-name/in/insulator2/package.nix
@@ -14,7 +14,7 @@
 , stdenv
 , yarnConfigHook
 , nodejs-slim
-, cargo-tauri
+, cargo-tauri_1
 , cargo
 , rustPlatform
 , rustc
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
     rustPlatform.cargoSetupHook
     cargo
     rustc
-    cargo-tauri.hook
+    cargo-tauri_1.hook
     yarnConfigHook
     nodejs-slim
     cyrus_sasl
diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
index e93e99ea610f..87a0a82532b1 100644
--- a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
+++ b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   rustPlatform,
   cacert,
-  cargo-tauri,
+  cargo-tauri_1,
   darwin,
   desktop-file-utils,
   libsoup,
@@ -45,7 +45,7 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs = [
     cacert # required for turbo
-    cargo-tauri.hook
+    cargo-tauri_1.hook
     desktop-file-utils
     nodejs
     pkg-config
diff --git a/pkgs/by-name/mo/mouse-actions-gui/package.nix b/pkgs/by-name/mo/mouse-actions-gui/package.nix
index 5fcb4126cf87..0bf47450bb2e 100644
--- a/pkgs/by-name/mo/mouse-actions-gui/package.nix
+++ b/pkgs/by-name/mo/mouse-actions-gui/package.nix
@@ -10,7 +10,7 @@
   rustPlatform,
   cargo,
   rustc,
-  cargo-tauri,
+  cargo-tauri_1,
 
   pkg-config,
   wrapGAppsHook3,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     rustPlatform.cargoSetupHook
     cargo
     rustc
-    cargo-tauri.hook
+    cargo-tauri_1.hook
     pkg-config
     wrapGAppsHook3
   ];
diff --git a/pkgs/by-name/po/pot/package.nix b/pkgs/by-name/po/pot/package.nix
index bd1c7c497472..a0e04374733f 100644
--- a/pkgs/by-name/po/pot/package.nix
+++ b/pkgs/by-name/po/pot/package.nix
@@ -8,7 +8,7 @@
   wrapGAppsHook3,
   cargo,
   rustc,
-  cargo-tauri,
+  cargo-tauri_1,
   pkg-config,
   esbuild,
   buildGoModule,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     rustPlatform.cargoSetupHook
     cargo
     rustc
-    cargo-tauri.hook
+    cargo-tauri_1.hook
     nodejs
     pnpm.configHook
     wrapGAppsHook3
diff --git a/pkgs/by-name/su/surrealist/package.nix b/pkgs/by-name/su/surrealist/package.nix
index 82d872ea1f7b..453c3107c393 100644
--- a/pkgs/by-name/su/surrealist/package.nix
+++ b/pkgs/by-name/su/surrealist/package.nix
@@ -22,23 +22,6 @@
 }:
 
 let
-  cargo-tauri_2 = let
-    version = "2.0.0-rc.3";
-    src = fetchFromGitHub {
-      owner = "tauri-apps";
-      repo = "tauri";
-      rev = "tauri-v${version}";
-      hash = "sha256-PV8m/MzYgbY4Hv71dZrqVbrxmxrwFfOAraLJIaQk6FQ=";
-    };
-  in cargo-tauri.overrideAttrs (drv: {
-    inherit src version;
-    cargoDeps = drv.cargoDeps.overrideAttrs (lib.const {
-      inherit src;
-      name = "tauri-${version}-vendor.tar.gz";
-      outputHash = "sha256-BrIH0JkGMp68O+4B+0g7X3lSdNSPXo+otlBgslCzPZE=";
-    });
-  });
-
   esbuild_21-5 = let
     version = "0.21.5";
   in esbuild.override {
@@ -90,7 +73,7 @@ in stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cargo
-    (cargo-tauri.hook.override { cargo-tauri = cargo-tauri_2; })
+    cargo-tauri.hook
     gobject-introspection
     makeBinaryWrapper
     nodejs
diff --git a/pkgs/by-name/tr/treedome/package.nix b/pkgs/by-name/tr/treedome/package.nix
index 67023591b2b7..bd355787d487 100644
--- a/pkgs/by-name/tr/treedome/package.nix
+++ b/pkgs/by-name/tr/treedome/package.nix
@@ -1,5 +1,5 @@
 { lib
-, cargo-tauri
+, cargo-tauri_1
 , cmake
 , dbus
 , fetchgit
@@ -87,7 +87,7 @@ rustPlatform.buildRustPackage {
   nativeBuildInputs = [
     cmake
     pkg-config
-    cargo-tauri
+    cargo-tauri_1
     wrapGAppsHook3
   ];
 
diff --git a/pkgs/by-name/we/wealthfolio/package.nix b/pkgs/by-name/we/wealthfolio/package.nix
index 6c9b99348071..a218e5285064 100644
--- a/pkgs/by-name/we/wealthfolio/package.nix
+++ b/pkgs/by-name/we/wealthfolio/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  cargo-tauri,
+  cargo-tauri_1,
   libsoup,
   nodejs,
   openssl,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    cargo-tauri.hook
+    cargo-tauri_1.hook
     nodejs
     pkg-config
     pnpm.configHook
