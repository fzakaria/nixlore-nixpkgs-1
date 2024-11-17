From: "seth" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] modrinth-app: pin to apple-sdk_11
Date: Sun, 17 Nov 2024 16:28:13 +0000
Message-ID: <356755.patch.b0e50de02e64@nixpkgs.nixlore.dev>
In-Reply-To: <356755@nixpkgs.nixlore.dev>
References: <356755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356755/commits/b0e50de02e64550126e1616b43f692dbe188ddb5
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes a build failure on x86_64-darwin

(cherry picked from commit fdf1f88ac0a6c0d3857bb958bd6de20267761e64)
---
 pkgs/by-name/mo/modrinth-app-unwrapped/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
index bf51778e90e2..7daad6eb76bb 100644
--- a/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
+++ b/pkgs/by-name/mo/modrinth-app-unwrapped/package.nix
@@ -1,16 +1,17 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
-  rustPlatform,
+  apple-sdk_11,
   cacert,
   cargo-tauri_1,
   desktop-file-utils,
+  fetchFromGitHub,
   libsoup,
   nodejs,
   openssl,
   pkg-config,
   pnpm_9,
+  rustPlatform,
   turbo,
   webkitgtk_4_0,
 }:
@@ -53,6 +54,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs =
     [ openssl ]
+    ++ lib.optional stdenv.hostPlatform.isDarwin apple-sdk_11
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       libsoup
       webkitgtk_4_0
