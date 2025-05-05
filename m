From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] SDL2_classic: use tests that actually use the package
Date: Mon, 05 May 2025 22:25:27 +0000
Message-ID: <404500.patch.d0549fdad7d2@nixpkgs.nixlore.dev>
In-Reply-To: <404500@nixpkgs.nixlore.dev>
References: <404500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404500/commits/d0549fdad7d23ca08713a8e8153117c26a04f6a6
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default libraries use SDL2 compat after migration, switched to use
the specifically created classic variants. Only pygame and pygame-ce
use SDL2 classic, other listed packages use SDL2 compat so they were
removed.

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/sd/SDL2_classic/package.nix | 26 +++++++-----------------
 1 file changed, 7 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/sd/SDL2_classic/package.nix b/pkgs/by-name/sd/SDL2_classic/package.nix
index 1b6439390006..831d5074e772 100644
--- a/pkgs/by-name/sd/SDL2_classic/package.nix
+++ b/pkgs/by-name/sd/SDL2_classic/package.nix
@@ -48,15 +48,9 @@
   withStatic ? stdenv.hostPlatform.isMinGW,
   # passthru.tests
   testers,
-  guile-sdl2,
-  jazz2,
-  SDL2_ttf,
-  SDL2_net,
-  SDL2_gfx,
-  SDL2_sound,
-  SDL2_mixer,
-  SDL2_image,
-  python3Packages,
+  SDL2_classic_ttf,
+  SDL2_classic_mixer,
+  SDL2_classic_image,
 }:
 
 # NOTE: When editing this expression see if the same change applies to
@@ -215,18 +209,12 @@ stdenv.mkDerivation (finalAttrs: {
       ];
     };
     tests = {
-      pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+      pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
       inherit
-        guile-sdl2
-        jazz2
-        SDL2_ttf
-        SDL2_net
-        SDL2_gfx
-        SDL2_sound
-        SDL2_mixer
-        SDL2_image
+        SDL2_classic_ttf
+        SDL2_classic_mixer
+        SDL2_classic_image
         ;
-      inherit (python3Packages) pygame pygame-ce pygame-sdl2;
     };
   };
 
