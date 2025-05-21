From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/12] SDL2_classic: remove passthru tests
Date: Wed, 21 May 2025 18:22:14 +0000
Message-ID: <409503.patch.6d49d90eef5f@nixpkgs.nixlore.dev>
In-Reply-To: <409503@nixpkgs.nixlore.dev>
References: <409503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409503/commits/6d49d90eef5fedac99c6cbd00841078902c468af
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 39693262f5b495b28fce7dc7f3e0d805e1ff2c51)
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
 
