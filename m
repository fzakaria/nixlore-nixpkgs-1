From: "Spy" <spy@cosmics.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] change up tauri
Date: Tue, 04 Feb 2025 03:27:31 +0000
Message-ID: <379249.patch.c99e3204e21e@nixpkgs.nixlore.dev>
In-Reply-To: <379249@nixpkgs.nixlore.dev>
References: <379249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379249/commits/c99e3204e21e43852c60f926fbe3fac22766ba4b
X-GitHub-Login: supercoolspy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/choreo/package.nix | 37 ++++++------------------------
 1 file changed, 7 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/ch/choreo/package.nix b/pkgs/by-name/ch/choreo/package.nix
index 3e11eda278ac..5ac5f95b6fa4 100644
--- a/pkgs/by-name/ch/choreo/package.nix
+++ b/pkgs/by-name/ch/choreo/package.nix
@@ -2,27 +2,15 @@
   lib,
   stdenv,
   rustPlatform,
+  fetchNpmDeps,
   cargo-tauri_1,
-  darwin,
   glib-networking,
-  nodejs_22,
+  nodejs,
+  npmHooks,
   openssl,
   pkg-config,
-  at-spi2-atk,
-  atkmm,
-  cairo,
-  gdk-pixbuf,
-  glib,
-  gtk3,
-  harfbuzz,
-  librsvg,
-  libsoup_3,
-  pango,
-  webkitgtk_4_1,
-  alsa-lib,
-  zlib,
-  pnpm_9,
-  fetchFromGitHub,
+  webkitgtk_4_0,
+  wrapGAppsHook4,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -55,6 +43,7 @@ rustPlatform.buildRustPackage rec {
       pnpm_9.configHook
 
       pkg-config
+      wrapGAppsHook4
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       rustPlatform.bindgenHook
@@ -64,19 +53,7 @@ rustPlatform.buildRustPackage rec {
     [ openssl ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       glib-networking
-      at-spi2-atk
-      atkmm
-      cairo
-      gdk-pixbuf
-      glib
-      gtk3
-      harfbuzz
-      librsvg
-      libsoup_3
-      pango
-      webkitgtk_4_1
-      zlib
-      alsa-lib
+      webkitgtk_4_0
     ];
 
   meta = {
