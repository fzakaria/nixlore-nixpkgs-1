From: "Shogo Takata" <peshogo@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trunk: wrap program with utils
Date: Wed, 28 May 2025 06:19:13 +0000
Message-ID: <411652.patch.28ecdf4d11ce@nixpkgs.nixlore.dev>
In-Reply-To: <411652@nixpkgs.nixlore.dev>
References: <411652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411652/commits/28ecdf4d11ce8096341b8b23c2a9bcf4499fdbd5
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add programs used in trunk to PATH.
When trunk fails to find these paths, it fetches prebuilt binaries which
don't work on NixOS.  These are added to the suffix so the user can
easily override them.
---
 pkgs/by-name/tr/trunk/package.nix | 30 +++++++++++++++++++++++++++++-
 1 file changed, 29 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trunk/package.nix b/pkgs/by-name/tr/trunk/package.nix
index b150ff104766..0dcb8aed7337 100644
--- a/pkgs/by-name/tr/trunk/package.nix
+++ b/pkgs/by-name/tr/trunk/package.nix
@@ -5,6 +5,11 @@
   pkg-config,
   openssl,
   zstd,
+  makeWrapper,
+  binaryen,
+  dart-sass,
+  tailwindcss,
+  wasm-bindgen-cli_0_2_129,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -22,7 +27,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./update-libdeflate-gcc-16.patch # https://github.com/NixOS/nixpkgs/issues/569854
   ];
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    makeWrapper
+  ];
   buildInputs = [
     openssl
     zstd
@@ -32,6 +40,26 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoHash = "sha256-8HwfZ9dyplxc405rM33uNnjNt5JBFGWcmDNZJGMha9s=";
 
+  # Add programs used in trunk to PATH.
+  # When trunk fails to find these paths, it fetches prebuilt binaries
+  # which don't work on NixOS.  These are added to the suffix so the
+  # user can easily override them.
+  postInstall = ''
+    wrapProgram $out/bin/trunk \
+      --suffix PATH : "${
+        lib.makeBinPath [
+          binaryen
+          dart-sass
+          tailwindcss
+          # This version is a fallback choice, not a requirement imposed by trunk.
+          # No exact match for the version trunk downloads was available in nixpkgs,
+          # so the closest available version was chosen.
+          wasm-bindgen-cli_0_2_129
+          # tailwindcss-extra # not in nixpkgs
+        ]
+      }"
+  '';
+
   meta = {
     homepage = "https://github.com/trunk-rs/trunk";
     description = "Build, bundle & ship your Rust WASM application to the web";
