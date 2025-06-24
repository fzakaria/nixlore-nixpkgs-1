From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl3-ttf: enable plutosvg integration
Date: Tue, 24 Jun 2025 20:38:16 +0000
Message-ID: <419684.patch.85fc64657c08@nixpkgs.nixlore.dev>
In-Reply-To: <419684@nixpkgs.nixlore.dev>
References: <419684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419684/commits/85fc64657c08e2d1343eb3ed42e96fdf5fab5fd7
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is also enabled by default upstream so this should cause fewer
incompatibilities in the future.

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/sd/sdl3-ttf/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/sdl3-ttf/package.nix b/pkgs/by-name/sd/sdl3-ttf/package.nix
index c3ccf66b346a..b51dbb463c99 100644
--- a/pkgs/by-name/sd/sdl3-ttf/package.nix
+++ b/pkgs/by-name/sd/sdl3-ttf/package.nix
@@ -11,6 +11,7 @@
   harfbuzz,
   glib,
   ninja,
+  plutosvg,
   fixDarwinDylibNames,
 }:
 
@@ -39,13 +40,13 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     harfbuzz
     glib
+    plutosvg
   ];
 
   cmakeFlags = [
     (lib.cmakeBool "SDLTTF_STRICT" true)
     (lib.cmakeBool "SDLTTF_HARFBUZZ" true)
-    # disable plutosvg (not in nixpkgs)
-    (lib.cmakeBool "SDLTTF_PLUTOSVG" false)
+    (lib.cmakeBool "SDLTTF_PLUTOSVG" true)
   ];
 
   passthru = {
