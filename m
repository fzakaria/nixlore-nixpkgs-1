From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] sdl2-compat: add `sdlLibs` passthru
Date: Wed, 14 May 2025 21:38:38 +0000
Message-ID: <407174.patch.84bdf7eff3ed@nixpkgs.nixlore.dev>
In-Reply-To: <407174@nixpkgs.nixlore.dev>
References: <407174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407174/commits/84bdf7eff3ed4030864c90fb7006a7de7b961ae2
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This passthru is useful for using SDL2 libraries with inherits.
It also makes passthru tests more concise and ensures overlays are applied on those.
---
 pkgs/by-name/sd/sdl2-compat/package.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/sd/sdl2-compat/package.nix b/pkgs/by-name/sd/sdl2-compat/package.nix
index e6c1fe2ccb2d..e92abe443cec 100644
--- a/pkgs/by-name/sd/sdl2-compat/package.nix
+++ b/pkgs/by-name/sd/sdl2-compat/package.nix
@@ -11,6 +11,7 @@
   SDL2_sound,
   SDL2_mixer,
   SDL2_image,
+  SDL2_Pango,
   sdl3,
   stdenv,
   testers,
@@ -71,18 +72,22 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   passthru = {
+    sdlLibs = {
+      inherit
+        SDL2_ttf
+        SDL2_net
+        SDL2_gfx
+        SDL2_sound
+        SDL2_mixer
+        SDL2_image
+        SDL2_Pango
+        ;
+    };
+
     tests =
-      {
+      finalAttrs.passthru.sdlLibs
+      // {
         pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-
-        inherit
-          SDL2_ttf
-          SDL2_net
-          SDL2_gfx
-          SDL2_sound
-          SDL2_mixer
-          SDL2_image
-          ;
       }
       // lib.optionalAttrs stdenv.hostPlatform.isLinux {
         inherit monado;
