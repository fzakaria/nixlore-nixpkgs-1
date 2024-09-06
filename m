From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/16] SDL2: hammering
Date: Fri, 06 Sep 2024 12:40:07 +0000
Message-ID: <340077.patch.5024d996a3ab@nixpkgs.nixlore.dev>
In-Reply-To: <340077@nixpkgs.nixlore.dev>
References: <340077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340077/commits/5024d996a3abd4ac57c92afd4b85f1cb0e4baba3
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2/package.nix | 41 +++++++++++++++++---------------
 1 file changed, 22 insertions(+), 19 deletions(-)

diff --git a/pkgs/by-name/sd/SDL2/package.nix b/pkgs/by-name/sd/SDL2/package.nix
index db1c02c2bc72..4b764bcf5d0a 100644
--- a/pkgs/by-name/sd/SDL2/package.nix
+++ b/pkgs/by-name/sd/SDL2/package.nix
@@ -74,17 +74,18 @@ stdenv.mkDerivation (finalAttrs: {
     rev = "release-${finalAttrs.version}";
     hash = "sha256-ij9/VhSacUaPbMGX1hx2nz0n8b1tDb1PnC7IO9TlNhE=";
   };
-  dontDisableStatic = if withStatic then 1 else 0;
+
   outputs = [
     "out"
     "dev"
   ];
+
   outputBin = "dev"; # sdl-config
 
   patches = [
-    # `sdl2-config --cflags` from Nixpkgs returns include path to just SDL2.
-    # On a normal distro this is enough for includes from all SDL2* packages to work,
-    # but on NixOS they're spread across different paths.
+    # `sdl2-config --cflags` from Nixpkgs returns include path to just SDL2. On
+    # a normal distro this is enough for includes from all SDL2* packages to
+    # work, but on NixOS they're spread across different paths.
     # This patch + the setup-hook will ensure that `sdl2-config --cflags` works correctly.
     ./0000-find-headers.patch
   ];
@@ -96,8 +97,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace '$(WAYLAND_SCANNER)' 'wayland-scanner'
   '';
 
-  strictDeps = true;
-
   depsBuildBuild = [ pkg-config ];
 
   nativeBuildInputs =
@@ -160,8 +159,6 @@ stdenv.mkDerivation (finalAttrs: {
       OpenGL
     ];
 
-  enableParallelBuilding = true;
-
   configureFlags =
     [ "--disable-oss" ]
     ++ lib.optional (!x11Support) "--without-x"
@@ -169,6 +166,12 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional stdenv.hostPlatform.isWindows "--disable-video-opengles"
     ++ lib.optional stdenv.hostPlatform.isDarwin "--disable-sdltest";
 
+  dontDisableStatic = if withStatic then 1 else 0;
+
+  strictDeps = true;
+
+  enableParallelBuilding = true;
+
   # We remove libtool .la files when static libs are requested,
   # because they make the builds of downstream libs like `SDL_tff`
   # fail with `cannot find -lXext, `-lXcursor` etc. linker errors
@@ -227,27 +230,27 @@ stdenv.mkDerivation (finalAttrs: {
     tests = {
       pkg-config = testers.hasPkgConfigModules { package = finalAttrs.finalPackage; };
       inherit
-        guile-sdl2
-        jazz2
-        SDL2_ttf
-        SDL2_net
         SDL2_gfx
-        SDL2_sound
-        SDL2_mixer
         SDL2_image
+        SDL2_mixer
+        SDL2_net
+        SDL2_sound
+        SDL2_ttf
+        guile-sdl2
+        jazz2
         ;
       inherit (python3Packages) pygame pygame-ce pygame-sdl2;
     };
   };
 
-  meta = with lib; {
-    description = "Cross-platform multimedia library";
-    mainProgram = "sdl2-config";
+  meta = {
     homepage = "http://www.libsdl.org/";
     changelog = "https://github.com/libsdl-org/SDL/releases/tag/release-${finalAttrs.version}";
-    license = licenses.zlib;
-    platforms = platforms.all;
+    description = "Cross-platform multimedia library";
+    license = lib.licenses.zlib;
+    mainProgram = "sdl2-config";
     maintainers = lib.teams.sdl.members;
     pkgConfigModules = [ "sdl2" ];
+    platforms = lib.platforms.all;
   };
 })
