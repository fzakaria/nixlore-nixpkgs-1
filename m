From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] moonlight-qt: build against sdl2-compat
Date: Wed, 14 May 2025 21:38:44 +0000
Message-ID: <407174.patch.86959cd81486@nixpkgs.nixlore.dev>
In-Reply-To: <407174@nixpkgs.nixlore.dev>
References: <407174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407174/commits/86959cd8148627c7b3b5b8114ad6877293400ac7
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sdl3 is build with drm enabled by default, which means building things
that depend on drm through sdl2-compat should just work.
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
