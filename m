From: "Theo Paris" <theo@tinted.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edk2: make build type configurable
Date: Thu, 17 Apr 2025 21:21:39 +0000
Message-ID: <399592.patch.c9d37eab1d41@nixpkgs.nixlore.dev>
In-Reply-To: <399592@nixpkgs.nixlore.dev>
References: <399592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/399592/commits/c9d37eab1d41a3f8298dfc322944dafb4b6d5092
X-GitHub-Login: theoparis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edk2/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/edk2/package.nix b/pkgs/by-name/ed/edk2/package.nix
index eb5c260ea1cd..b7ed1effee41 100644
--- a/pkgs/by-name/ed/edk2/package.nix
+++ b/pkgs/by-name/ed/edk2/package.nix
@@ -29,8 +29,6 @@ let
       "LOONGARCH64"
     else
       throw "Unsupported architecture";
-
-  buildType = if stdenv.hostPlatform.isDarwin then "CLANGPDB" else "GCC5";
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -168,6 +166,7 @@ stdenv.mkDerivation (finalAttrs: {
         finalAttrsInner:
         let
           attrs = lib.toFunction attrsOrFun finalAttrsInner;
+          buildType = attrs.buildType or (if stdenv.hostPlatform.isDarwin then "CLANGPDB" else "GCC5");
         in
         {
           inherit (finalAttrs) src;
