From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] SDL2_classic: remove passthru tests
Date: Tue, 20 May 2025 09:38:20 +0000
Message-ID: <409013.patch.39693262f5b4@nixpkgs.nixlore.dev>
In-Reply-To: <409013@nixpkgs.nixlore.dev>
References: <409013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409013/commits/39693262f5b495b28fce7dc7f3e0d805e1ff2c51
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2_classic/package.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/by-name/sd/SDL2_classic/package.nix b/pkgs/by-name/sd/SDL2_classic/package.nix
index 831d5074e772..2c88c50914d9 100644
--- a/pkgs/by-name/sd/SDL2_classic/package.nix
+++ b/pkgs/by-name/sd/SDL2_classic/package.nix
@@ -48,9 +48,6 @@
   withStatic ? stdenv.hostPlatform.isMinGW,
   # passthru.tests
   testers,
-  SDL2_classic_ttf,
-  SDL2_classic_mixer,
-  SDL2_classic_image,
 }:
 
 # NOTE: When editing this expression see if the same change applies to
@@ -210,11 +207,6 @@ stdenv.mkDerivation (finalAttrs: {
     };
     tests = {
       pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-      inherit
-        SDL2_classic_ttf
-        SDL2_classic_mixer
-        SDL2_classic_image
-        ;
     };
   };
 
