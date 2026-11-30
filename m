From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] wallet-engine: update patches
Date: Mon, 30 Nov 2026 02:27:35 +0000
Message-ID: <595331.patch.8089fe5c3e05@nixpkgs.nixlore.dev>
In-Reply-To: <595331@nixpkgs.nixlore.dev>
References: <595331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595331/commits/8089fe5c3e05a9ffbf62c5bbf2512826237e50d5
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wa/wallet-engine/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wa/wallet-engine/package.nix b/pkgs/by-name/wa/wallet-engine/package.nix
index 79102c6c129d..7a44d39d2e50 100644
--- a/pkgs/by-name/wa/wallet-engine/package.nix
+++ b/pkgs/by-name/wa/wallet-engine/package.nix
@@ -21,14 +21,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-729W7YCjkUCdL8Xk8BPHKdjpK6F+x1C9wnk/17TGhx4=";
   };
 
-  patches = [
+  cargoPatches = [
     (fetchpatch2 {
-      url = "https://github.com/desktop-app/patches/raw/aec474953ff7ee9b6e4cd9b8658288ea86d124f3/wallet-engine.patch";
-      hash = "sha256-uBkMl6P3v8RrLFuEtv6er4LmQB9CwMc8DWBjOJQEkIo=";
+      url = "https://github.com/desktop-app/patches/raw/9fe617ab53d7699e9f7d39c6f6f4104b1b48e50b/wallet-engine.patch";
+      hash = "sha256-+ZEC4ARCqysCLZ7/xvCBi78E453XxMM9Xaw1FUR+vYE=";
     })
   ];
 
-  cargoHash = "sha256-b9LErZRUgVa/bHjmbN3ltW8vUoF9UhCjMAfFPSbpzbY=";
+  cargoHash = "sha256-zTrdqDG0rZAOJ9BxbD6yZzgevZ8mb0HQn12ZPdDj1gU=";
 
   nativeBuildInputs = lib.optionals stdenv.hostPlatform.isDarwin [
     fixDarwinDylibNames
@@ -38,11 +38,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     updateScript = nix-update-script { };
     bindgen-cpp = buildPackages.rustPlatform.buildRustPackage {
       pname = "wallet-engine-bindgen-cpp";
-      inherit (finalAttrs) version src patches;
+      inherit (finalAttrs) version src cargoPatches;
       __structuredAttrs = true;
       cargoRoot = "bindgen/cpp";
       buildAndTestSubdir = "bindgen/cpp";
-      cargoHash = "sha256-n3VKg3OMU9a4fbaxISWKEVXRe9vRe63/GeRdpmDEZTM=";
+      cargoHash = "sha256-pAskviquopYexHvc8sqLV+dF7/Wdpq2oU++MHchbJs8=";
       meta = finalAttrs.meta // {
         description = finalAttrs.meta.description + " - cpp binding generator";
         mainProgram = "uniffi-bindgen-cpp";
