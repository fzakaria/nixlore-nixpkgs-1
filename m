From: "linsui" <36977733+linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] pot: format
Date: Tue, 30 Jul 2024 16:30:26 +0000
Message-ID: <331115.patch.d7fae08e42a6@nixpkgs.nixlore.dev>
In-Reply-To: <331115@nixpkgs.nixlore.dev>
References: <331115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331115/commits/d7fae08e42a68f0ab4973ffa0dcbe24997c10c51
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pot/package.nix | 70 ++++++++++++++++++---------------
 1 file changed, 39 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/po/pot/package.nix b/pkgs/by-name/po/pot/package.nix
index ee6fc05bb641..c46ef166ba06 100644
--- a/pkgs/by-name/po/pot/package.nix
+++ b/pkgs/by-name/po/pot/package.nix
@@ -1,22 +1,23 @@
-{ lib
-, stdenv
-, rustPlatform
-, fetchFromGitHub
-, nodejs
-, pnpm
-, wrapGAppsHook3
-, cargo
-, rustc
-, cargo-tauri
-, pkg-config
-, esbuild
-, buildGoModule
-, libayatana-appindicator
-, gtk3
-, webkitgtk
-, libsoup
-, openssl
-, xdotool
+{
+  lib,
+  stdenv,
+  rustPlatform,
+  fetchFromGitHub,
+  nodejs,
+  pnpm,
+  wrapGAppsHook3,
+  cargo,
+  rustc,
+  cargo-tauri,
+  pkg-config,
+  esbuild,
+  buildGoModule,
+  libayatana-appindicator,
+  gtk3,
+  webkitgtk,
+  libsoup,
+  openssl,
+  xdotool,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -72,18 +73,25 @@ stdenv.mkDerivation (finalAttrs: {
     xdotool
   ];
 
-  ESBUILD_BINARY_PATH = "${lib.getExe (esbuild.override {
-    buildGoModule = args: buildGoModule (args // rec {
-      version = "0.18.20";
-      src = fetchFromGitHub {
-        owner = "evanw";
-        repo = "esbuild";
-        rev = "v${version}";
-        hash = "sha256-mED3h+mY+4H465m02ewFK/BgA1i/PQ+ksUNxBlgpUoI=";
-      };
-      vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
-    });
-  })}";
+  ESBUILD_BINARY_PATH = "${lib.getExe (
+    esbuild.override {
+      buildGoModule =
+        args:
+        buildGoModule (
+          args
+          // rec {
+            version = "0.18.20";
+            src = fetchFromGitHub {
+              owner = "evanw";
+              repo = "esbuild";
+              rev = "v${version}";
+              hash = "sha256-mED3h+mY+4H465m02ewFK/BgA1i/PQ+ksUNxBlgpUoI=";
+            };
+            vendorHash = "sha256-+BfxCyg0KkDQpHt/wycy/8CTG6YBA/VJvJFhhzUnSiQ=";
+          }
+        );
+    }
+  )}";
 
   preConfigure = ''
     # pnpm.configHook has to write to .., as our sourceRoot is set to src-tauri
