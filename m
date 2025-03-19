From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vlc: drop dependency on SDL
Date: Wed, 19 Mar 2025 08:49:35 +0000
Message-ID: <391226.patch.b3c987c4f424@nixpkgs.nixlore.dev>
In-Reply-To: <391226@nixpkgs.nixlore.dev>
References: <391226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391226/commits/b3c987c4f424d2e8c7c2b29c04a104e7376b66e6
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dependency on SDL and SDL_image was added in https://github.com/NixOS/nixpkgs/commit/f909b550dd9643bd863713acc3892f39fefc4d38, over 14 years ago for version 1.1.5.
It is no longer required and just increases closure size.
---
 pkgs/by-name/vl/vlc/package.nix | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/by-name/vl/vlc/package.nix b/pkgs/by-name/vl/vlc/package.nix
index 81f10c5a228f..38bb14b8b89c 100644
--- a/pkgs/by-name/vl/vlc/package.nix
+++ b/pkgs/by-name/vl/vlc/package.nix
@@ -1,7 +1,5 @@
 {
   lib,
-  SDL,
-  SDL_image,
   a52dec,
   alsa-lib,
   autoreconfHook,
@@ -132,8 +130,6 @@ stdenv.mkDerivation (finalAttrs: {
   # needing them
   buildInputs =
     [
-      SDL
-      SDL_image
       a52dec
       alsa-lib
       avahi
