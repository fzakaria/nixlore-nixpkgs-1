From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] moonlight-qt: build against sdl2-compat
Date: Tue, 20 May 2025 21:35:47 +0000
Message-ID: <409204.patch.c9dd6a690566@nixpkgs.nixlore.dev>
In-Reply-To: <409204@nixpkgs.nixlore.dev>
References: <409204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409204/commits/c9dd6a690566eb1526760fb96d80ebd4bd393752
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was preliminarily pinned to SDL2_classic in 2532c6621107f44e0c857c7a3a0bfe01a5c52c58 (#393386).
The reason for that was DRM support and an incompatible override interface.
sdl3 is build with drm enabled by default, which means building things
that depend on drm through sdl2-compat should just work, no override needed.

(cherry picked from commit 8f2001fb550d5cc8ee9b5cd76af3c79d287f7717)
---
 pkgs/by-name/mo/moonlight-qt/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/mo/moonlight-qt/package.nix b/pkgs/by-name/mo/moonlight-qt/package.nix
index 2a30e68918aa..f04b26f5d82e 100644
--- a/pkgs/by-name/mo/moonlight-qt/package.nix
+++ b/pkgs/by-name/mo/moonlight-qt/package.nix
@@ -6,8 +6,8 @@
   qt6,
   pkg-config,
   vulkan-headers,
-  SDL2_classic,
-  SDL2_classic_ttf,
+  SDL2,
+  SDL2_ttf,
   ffmpeg,
   libopus,
   libplacebo,
@@ -51,8 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs =
     [
-      (SDL2_classic.override { drmSupport = stdenv.hostPlatform.isLinux; })
-      SDL2_classic_ttf
+      SDL2
+      SDL2_ttf
       ffmpeg
       libopus
       libplacebo
