From: "ZHAO Jin-Xiang" <xiaoxiangmoe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pixi-pack: 0.5.0 -> 0.6.2
Date: Mon, 05 May 2025 13:18:07 +0000
Message-ID: <404368.patch.86ab244413b8@nixpkgs.nixlore.dev>
In-Reply-To: <404368@nixpkgs.nixlore.dev>
References: <404368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404368/commits/86ab244413b8bbc288bff53f8e7efe2a4e898eea
X-GitHub-Login: xiaoxiangmoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pixi-pack/package.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pi/pixi-pack/package.nix b/pkgs/by-name/pi/pixi-pack/package.nix
index 059c581e9cac..17d72dfda4b9 100644
--- a/pkgs/by-name/pi/pixi-pack/package.nix
+++ b/pkgs/by-name/pi/pixi-pack/package.nix
@@ -8,19 +8,19 @@
   nix-update-script,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "pixi-pack";
-  version = "0.5.0";
+  version = "0.6.2";
 
   src = fetchFromGitHub {
     owner = "Quantco";
     repo = "pixi-pack";
-    tag = "v${version}";
-    hash = "sha256-th7hlxjnar9VoWINpxblzUGbxxz8hPKmLERd1y+mHKY=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-ccKJtGKhfYiJm8/2yOlCZtRECvax1dTgtNOtabzfhI4=";
   };
 
   useFetchCargoVendor = true;
-  cargoHash = "sha256-AEqhJWztOI4byViex4d0m85wBlGGYMykPNjgUfPAt6Q=";
+  cargoHash = "sha256-+rwG9lPK0Ec7CCtVccwGrFOqfZqeXNA3WsN1QivABQA=";
 
   buildInputs = [ openssl ];
 
@@ -43,11 +43,11 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Pack and unpack conda environments created with pixi";
     homepage = "https://github.com/Quantco/pixi-pack";
-    changelog = "https://github.com/Quantco/pixi-pack/releases/tag/v${version}";
+    changelog = "https://github.com/Quantco/pixi-pack/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [
       xiaoxiangmoe
     ];
     mainProgram = "pixi-pack";
   };
-}
+})
