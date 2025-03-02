From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] SDL_compat: use SDL3 through sdl2-compat
Date: Sun, 02 Mar 2025 22:30:05 +0000
Message-ID: <386495.patch.abaf2bd3823a@nixpkgs.nixlore.dev>
In-Reply-To: <386495@nixpkgs.nixlore.dev>
References: <386495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386495/commits/abaf2bd3823aae703289f3ccb25b13742a992499
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL_compat/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/SDL_compat/package.nix b/pkgs/by-name/sd/SDL_compat/package.nix
index c1d02ce324b6..fd6f20ee1377 100644
--- a/pkgs/by-name/sd/SDL_compat/package.nix
+++ b/pkgs/by-name/sd/SDL_compat/package.nix
@@ -1,11 +1,12 @@
 {
   lib,
-  SDL2,
+  sdl2-compat,
   cmake,
   darwin,
   fetchFromGitHub,
   libGLU,
   libiconv,
+  libX11,
   mesa,
   pkg-config,
   stdenv,
@@ -39,7 +40,10 @@ stdenv.mkDerivation (finalAttrs: {
     ];
 
   propagatedBuildInputs =
-    [ SDL2 ]
+    [
+      libX11
+      sdl2-compat
+    ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       libiconv
       Cocoa
