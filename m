From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quakespasm: fix build
Date: Tue, 18 Mar 2025 21:34:16 +0000
Message-ID: <391088.patch.258bfb7ed10f@nixpkgs.nixlore.dev>
In-Reply-To: <391088@nixpkgs.nixlore.dev>
References: <391088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391088/commits/258bfb7ed10f498374c90e5499c5477b9f23c808
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commit 7aeac03 (PR #386495) dropped libX11 and libGLU from propagatedBuildInputs in SDL_compat, and #389106 pointed SDL to SDL_compat, which broke this build

Hydra fail: https://hydra.nixos.org/build/292810698
---
 pkgs/games/quakespasm/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/games/quakespasm/default.nix b/pkgs/games/quakespasm/default.nix
index c947356d226d..86de99a68a86 100644
--- a/pkgs/games/quakespasm/default.nix
+++ b/pkgs/games/quakespasm/default.nix
@@ -5,6 +5,8 @@
   SDL2,
   fetchurl,
   gzip,
+  libGL,
+  libGLU,
   libvorbis,
   libmad,
   flac,
@@ -52,6 +54,8 @@ stdenv.mkDerivation rec {
   buildInputs =
     [
       gzip
+      libGL
+      libGLU
       libvorbis
       libmad
       flac
