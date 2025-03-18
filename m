From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rrootage: fix build
Date: Tue, 18 Mar 2025 22:21:10 +0000
Message-ID: <391098.patch.2caa23f66d6e@nixpkgs.nixlore.dev>
In-Reply-To: <391098@nixpkgs.nixlore.dev>
References: <391098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391098/commits/2caa23f66d6e940b9a9b720139db0f644ca030f7
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

commit 7aeac03 (PR #386495) dropped libX11 and libGLU from propagatedBuildInputs in SDL_compat, and #389106 pointed SDL to SDL_compat, which broke this build

Hydra fail: https://hydra.nixos.org/build/292771916
---
 pkgs/by-name/rr/rrootage/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/rr/rrootage/package.nix b/pkgs/by-name/rr/rrootage/package.nix
index 819a560d2b87..7d0813df2e37 100644
--- a/pkgs/by-name/rr/rrootage/package.nix
+++ b/pkgs/by-name/rr/rrootage/package.nix
@@ -3,6 +3,8 @@
   stdenv,
   fetchpatch,
   fetchurl,
+  libGL,
+  libGLU,
   SDL,
   SDL_mixer,
   bulletml,
@@ -47,6 +49,8 @@ stdenv.mkDerivation {
   '';
 
   buildInputs = [
+    libGL
+    libGLU
     SDL
     SDL_mixer
     bulletml
