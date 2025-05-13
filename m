From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixi-pack: 0.6.2 -> 0.6.4
Date: Tue, 13 May 2025 05:47:12 +0000
Message-ID: <406673.patch.1b2a1697e30e@nixpkgs.nixlore.dev>
In-Reply-To: <406673@nixpkgs.nixlore.dev>
References: <406673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/406673/commits/1b2a1697e30e0aa635498283bd7033565d8f9daf
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixi-pack/package.nix | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pi/pixi-pack/package.nix b/pkgs/by-name/pi/pixi-pack/package.nix
index 17d72dfda4b9..6aa3ad426c9c 100644
--- a/pkgs/by-name/pi/pixi-pack/package.nix
+++ b/pkgs/by-name/pi/pixi-pack/package.nix
@@ -1,30 +1,35 @@
 {
   lib,
+  stdenv,
   rustPlatform,
   fetchFromGitHub,
   openssl,
   pkg-config,
+  installShellFiles,
   versionCheckHook,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pixi-pack";
-  version = "0.6.2";
+  version = "0.6.4";
 
   src = fetchFromGitHub {
     owner = "Quantco";
     repo = "pixi-pack";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ccKJtGKhfYiJm8/2yOlCZtRECvax1dTgtNOtabzfhI4=";
+    hash = "sha256-tjTfxrVXZG1pTGgqTJ8MG5P2oK5pVv6mWcqUybMnlUA=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-+rwG9lPK0Ec7CCtVccwGrFOqfZqeXNA3WsN1QivABQA=";
+  cargoHash = "sha256-lixXV/1n2S7hM/QXG7/pXFgKN9gDARp0hWyS5SXHTbk=";
 
   buildInputs = [ openssl ];
 
-  nativeBuildInputs = [ pkg-config ];
+  nativeBuildInputs = [
+    pkg-config
+    installShellFiles
+  ];
 
   # Needed to get openssl-sys to use pkgconfig.
   OPENSSL_NO_VENDOR = 1;
@@ -32,6 +37,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # Tests require downloading artifacts from conda.
   doCheck = false;
 
+  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
+    installShellCompletion --cmd pixi-pack \
+      --bash <($out/bin/pixi-pack completion --shell bash) \
+      --fish <($out/bin/pixi-pack completion --shell fish) \
+      --zsh <($out/bin/pixi-pack completion --shell zsh)
+  '';
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
