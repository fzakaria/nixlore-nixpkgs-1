From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] SDL2_classic: add `sdlLibs` passthru
Date: Wed, 14 May 2025 21:38:37 +0000
Message-ID: <407174.patch.ba81f949a295@nixpkgs.nixlore.dev>
In-Reply-To: <407174@nixpkgs.nixlore.dev>
References: <407174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407174/commits/ba81f949a295ca8c5d8498c45782c5d43c1012a7
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This passthru is useful for using SDL2 libraries with inherits.
It also makes passthru tests more concise and ensures overlays are applied on those.
---
 pkgs/by-name/sd/SDL2_classic/package.nix | 50 ++++++++++++------------
 1 file changed, 26 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/sd/SDL2_classic/package.nix b/pkgs/by-name/sd/SDL2_classic/package.nix
index 040917569f8e..f07423486870 100644
--- a/pkgs/by-name/sd/SDL2_classic/package.nix
+++ b/pkgs/by-name/sd/SDL2_classic/package.nix
@@ -48,14 +48,13 @@
   withStatic ? stdenv.hostPlatform.isMinGW,
   # passthru.tests
   testers,
-  guile-sdl2,
-  jazz2,
   SDL2_ttf,
   SDL2_net,
   SDL2_gfx,
   SDL2_sound,
   SDL2_mixer,
   SDL2_image,
+  SDL2_Pango,
   python3Packages,
 }:
 
@@ -206,29 +205,32 @@ stdenv.mkDerivation (finalAttrs: {
 
   setupHook = ./setup-hook.sh;
 
-  passthru = {
-    inherit openglSupport;
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--version-regex"
-        "release-(.*)"
-      ];
-    };
-    tests = {
-      pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
-      inherit
-        guile-sdl2
-        jazz2
-        SDL2_ttf
-        SDL2_net
-        SDL2_gfx
-        SDL2_sound
-        SDL2_mixer
-        SDL2_image
-        ;
-      inherit (python3Packages) pygame pygame-ce pygame-sdl2;
+  passthru =
+    let
+      overrideSdl = p: p.override { SDL2 = finalAttrs.finalPackage; };
+    in
+    {
+      inherit openglSupport;
+      updateScript = nix-update-script {
+        extraArgs = [
+          "--version-regex"
+          "release-(.*)"
+        ];
+      };
+      sdlLibs = {
+        SDL2_ttf = overrideSdl SDL2_ttf;
+        SDL2_net = overrideSdl SDL2_net;
+        SDL2_gfx = overrideSdl SDL2_gfx;
+        SDL2_sound = overrideSdl SDL2_sound;
+        SDL2_mixer = overrideSdl SDL2_mixer;
+        SDL2_image = overrideSdl SDL2_image;
+        SDL2_Pango = overrideSdl SDL2_Pango;
+      };
+      tests = finalAttrs.passthru.sdlLibs // {
+        pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
+        inherit (python3Packages) pygame pygame-ce pygame-sdl2;
+      };
     };
-  };
 
   meta = with lib; {
     description = "Cross-platform multimedia library";
