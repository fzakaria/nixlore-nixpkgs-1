From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] SDL2_image: remove unused deps
Date: Sun, 20 Apr 2025 14:03:43 +0000
Message-ID: <400338.patch.8a6d7844ef50@nixpkgs.nixlore.dev>
In-Reply-To: <400338@nixpkgs.nixlore.dev>
References: <400338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400338/commits/8a6d7844ef50ca9f68a9af5ef1d71620b1992b4a
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/SDL2_image/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/sd/SDL2_image/package.nix b/pkgs/by-name/sd/SDL2_image/package.nix
index ba907e6a93d5..6baa7311a5c2 100644
--- a/pkgs/by-name/sd/SDL2_image/package.nix
+++ b/pkgs/by-name/sd/SDL2_image/package.nix
@@ -40,8 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     [
       SDL2
-      giflib
-      libXpm
       libtiff
       libwebp
       zlib
@@ -49,8 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals (!enableSTB) [
       libjpeg
       libpng
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ Foundation ];
+    ];
 
   configureFlags =
     [
