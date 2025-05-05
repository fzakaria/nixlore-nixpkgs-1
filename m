From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] sdl2-compat: simplify tests
Date: Mon, 05 May 2025 22:30:00 +0000
Message-ID: <404501.patch.adeef1ee8234@nixpkgs.nixlore.dev>
In-Reply-To: <404501@nixpkgs.nixlore.dev>
References: <404501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404501/commits/adeef1ee8234ebb828d8dc0b427866a33fd648a5
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

SDL2 now points to this package, no need to override it manually.
---
 pkgs/by-name/sd/sdl2-compat/package.nix | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/sd/sdl2-compat/package.nix b/pkgs/by-name/sd/sdl2-compat/package.nix
index 23da12cc8057..e7fec71ac32a 100644
--- a/pkgs/by-name/sd/sdl2-compat/package.nix
+++ b/pkgs/by-name/sd/sdl2-compat/package.nix
@@ -73,20 +73,20 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     tests =
-      let
-        replaceSDL2 = drv: drv.override { SDL2 = finalAttrs.finalPackage; };
-      in
       {
-        pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
-        SDL2_ttf = replaceSDL2 SDL2_ttf;
-        SDL2_net = replaceSDL2 SDL2_net;
-        SDL2_gfx = replaceSDL2 SDL2_gfx;
-        SDL2_sound = replaceSDL2 SDL2_sound;
-        SDL2_mixer = replaceSDL2 SDL2_mixer;
-        SDL2_image = replaceSDL2 SDL2_image;
+        pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+        inherit
+          SDL2_ttf
+          SDL2_net
+          SDL2_gfx
+          SDL2_sound
+          SDL2_mixer
+          SDL2_image
+          ;
       }
       // lib.optionalAttrs stdenv.hostPlatform.isLinux {
-        monado = replaceSDL2 monado;
+        inherit monado;
       };
 
     updateScript = nix-update-script {
