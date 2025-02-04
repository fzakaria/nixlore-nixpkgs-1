From: "Ruth Whendell" <spydev@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] Fix tauri package
Date: Tue, 04 Feb 2025 03:27:35 +0000
Message-ID: <379249.patch.af3201f9a371@nixpkgs.nixlore.dev>
In-Reply-To: <379249@nixpkgs.nixlore.dev>
References: <379249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379249/commits/af3201f9a371251c2bb393d2a89631366f533bc3
X-GitHub-Login: supercoolspy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/choreo/package.nix | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ch/choreo/package.nix b/pkgs/by-name/ch/choreo/package.nix
index 2a11879e5d6a..00fff1da68df 100644
--- a/pkgs/by-name/ch/choreo/package.nix
+++ b/pkgs/by-name/ch/choreo/package.nix
@@ -8,9 +8,10 @@
   openssl,
   pkg-config,
   webkitgtk_4_0,
-  wrapGAppsHook4,
+  wrapGAppsHook3,
   fetchFromGitHub,
   pnpm_9,
+  cmake,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -37,19 +38,24 @@ rustPlatform.buildRustPackage rec {
 
   nativeBuildInputs =
     [
-      cargo-tauri_1.hook
-
       nodejs
       pnpm_9.configHook
 
+      cargo-tauri_1.hook
+
       pkg-config
-      wrapGAppsHook4
-      vite
+      wrapGAppsHook3
+      cmake
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       rustPlatform.bindgenHook
     ];
 
+  preConfigure = ''
+    export PATH="$PWD/node_modules/.bin:$PATH"
+  '';
+
+
   buildInputs =
     [ openssl ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
