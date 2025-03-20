From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL_compat: re-export PKG_CHECK_MODULES macro as a build depend
Date: Thu, 20 Mar 2025 22:27:05 +0000
Message-ID: <391687.patch.6ed2d3eef781@nixpkgs.nixlore.dev>
In-Reply-To: <391687@nixpkgs.nixlore.dev>
References: <391687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391687/commits/6ed2d3eef78168c949a99e9ae64a0e224f9bc733
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change `powermanga` build fails on `staging-next` as
https://hydra.nixos.org/build/292745998:

    ./configure: line 5413: syntax error near unexpected token `SDL,'
    ./configure: line 5413: `    PKG_CHECK_MODULES(SDL, sdl >= $min_sdl_version,'

This happens because `PKG_CHECK_MODULES` definition is missing.
---
 pkgs/by-name/sd/SDL_compat/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/sd/SDL_compat/package.nix b/pkgs/by-name/sd/SDL_compat/package.nix
index b0000e660243..bdc63084a87e 100644
--- a/pkgs/by-name/sd/SDL_compat/package.nix
+++ b/pkgs/by-name/sd/SDL_compat/package.nix
@@ -9,6 +9,7 @@
   libX11,
   mesa,
   pkg-config,
+  pkg-config-unwrapped,
   stdenv,
   # Boolean flags
   libGLSupported ? lib.elem stdenv.hostPlatform.system mesa.meta.platforms,
@@ -39,6 +40,9 @@ stdenv.mkDerivation (finalAttrs: {
       autoSignDarwinBinariesHook
     ];
 
+  # re-export PKG_CHECK_MODULES m4 macro used by sdl.m4
+  propagatedNativeBuildInputs = [ pkg-config-unwrapped ];
+
   buildInputs =
     [
       libX11
