From: "Evy Garden" <evysgarden@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] sdl3-image: remove usage of apple_sdk
Date: Mon, 28 Apr 2025 17:25:07 +0000
Message-ID: <402581.patch.98696a157de7@nixpkgs.nixlore.dev>
In-Reply-To: <402581@nixpkgs.nixlore.dev>
References: <402581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402581/commits/98696a157de782f58d13d77baabe3f802b15cc2b
X-GitHub-Login: nani8ot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl3-image/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/sd/sdl3-image/package.nix b/pkgs/by-name/sd/sdl3-image/package.nix
index 7e3f265631c6..f2b7cfd054c9 100644
--- a/pkgs/by-name/sd/sdl3-image/package.nix
+++ b/pkgs/by-name/sd/sdl3-image/package.nix
@@ -1,7 +1,6 @@
 {
   lib,
   sdl3,
-  darwin,
   libavif,
   libtiff,
   libwebp,
@@ -49,7 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
       libwebp
       libavif
     ]
-    ++ (lib.optional stdenv.hostPlatform.isDarwin darwin.apple_sdk.frameworks.Foundation)
     ++ (lib.optionals (!enableSTB) [
       libpng
       libjpeg
