From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dgen-sdl: fix darwin build
Date: Mon, 04 Nov 2024 04:20:38 +0000
Message-ID: <353575.patch.eb2009ec5759@nixpkgs.nixlore.dev>
In-Reply-To: <353575@nixpkgs.nixlore.dev>
References: <353575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353575/commits/eb2009ec57598911cdfdb6e148abd092fbcb2d9f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disables sdltest, because it times out on hydra.
---
 pkgs/by-name/dg/dgen-sdl/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/dg/dgen-sdl/package.nix b/pkgs/by-name/dg/dgen-sdl/package.nix
index a501139ff47b..172fb5677533 100644
--- a/pkgs/by-name/dg/dgen-sdl/package.nix
+++ b/pkgs/by-name/dg/dgen-sdl/package.nix
@@ -20,6 +20,7 @@ stdenv.mkDerivation rec {
   ];
 
   configureFlags = [
+    (lib.enableFeature (!stdenv.hostPlatform.isDarwin) "sdltest")
     "--enable-debug-vdp"
     "--enable-debugger"
     "--enable-joystick"
@@ -34,6 +35,8 @@ stdenv.mkDerivation rec {
     "--with-star=no" # Needs ASM support
   ];
 
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.cc.isClang "-Wno-reserved-user-defined-literal";
+
   meta = with lib; {
     homepage = "https://dgen.sourceforge.net/";
     description = "Sega Genesis/Mega Drive emulator";
