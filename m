From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnujump: fix build
Date: Wed, 19 Mar 2025 08:08:46 +0000
Message-ID: <391219.patch.6f66548b8792@nixpkgs.nixlore.dev>
In-Reply-To: <391219@nixpkgs.nixlore.dev>
References: <391219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391219/commits/6f66548b8792a81e8ad26d883475f94029458858
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commit 7aeac03 (PR #386495) dropped libX11 and libGLU from propagatedBuildInputs in SDL_compat, and #389106 pointed SDL to SDL_compat, which broke this build

Hydra fail: https://hydra.nixos.org/build/292732003
---
 pkgs/by-name/gn/gnujump/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/gn/gnujump/package.nix b/pkgs/by-name/gn/gnujump/package.nix
index d490033e08ac..1997e6d04db2 100644
--- a/pkgs/by-name/gn/gnujump/package.nix
+++ b/pkgs/by-name/gn/gnujump/package.nix
@@ -4,6 +4,8 @@
   makeDesktopItem,
   copyDesktopItems,
   fetchurl,
+  libGL,
+  libGLU,
   SDL,
   SDL_image,
   SDL_mixer,
@@ -19,6 +21,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ copyDesktopItems ];
   buildInputs = [
+    libGL
+    libGLU
     SDL
     SDL_image
     SDL_mixer
