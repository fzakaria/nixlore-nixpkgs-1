From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] SDL2_image: 2.8.2 -> 2.8.3
Date: Wed, 18 Dec 2024 16:39:21 +0000
Message-ID: <366222.patch.3763f57806b8@nixpkgs.nixlore.dev>
In-Reply-To: <366222@nixpkgs.nixlore.dev>
References: <366222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366222/commits/3763f57806b896d31753263159a7c40dee7d86c2
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While at it tweaked `SDL2_image_2_0` to survive `autoreconf`.

Changes: https://github.com/libsdl-org/SDL_image/releases/tag/release-2.8.3
---
 pkgs/by-name/sd/SDL2_image/package.nix     | 6 ++++--
 pkgs/by-name/sd/SDL2_image_2_0/package.nix | 7 +++++++
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sd/SDL2_image/package.nix b/pkgs/by-name/sd/SDL2_image/package.nix
index fac3b30056ad..e20f8ad3c8dc 100644
--- a/pkgs/by-name/sd/SDL2_image/package.nix
+++ b/pkgs/by-name/sd/SDL2_image/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   SDL2,
+  autoreconfHook,
   darwin,
   fetchurl,
   giflib,
@@ -22,15 +23,16 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "SDL2_image";
-  version = "2.8.2";
+  version = "2.8.3";
 
   src = fetchurl {
     url = "https://www.libsdl.org/projects/SDL_image/release/SDL2_image-${finalAttrs.version}.tar.gz";
-    hash = "sha256-j0hrv7z4Rk3VjJ5dkzlKsCVc5otRxalmqRgkSCCnbdw=";
+    hash = "sha256-SwAPLCOM44CAfuDLaKDvAFhxaR7Ohkbb9PQlpYKxuyI=";
   };
 
   nativeBuildInputs = [
     SDL2
+    autoreconfHook
     pkg-config
   ];
 
diff --git a/pkgs/by-name/sd/SDL2_image_2_0/package.nix b/pkgs/by-name/sd/SDL2_image_2_0/package.nix
index 98de34a2530a..4897ff5ad44a 100644
--- a/pkgs/by-name/sd/SDL2_image_2_0/package.nix
+++ b/pkgs/by-name/sd/SDL2_image_2_0/package.nix
@@ -7,4 +7,11 @@ SDL2_image.overrideAttrs (oldAttrs: {
     inherit (oldAttrs.src) url;
     hash = "sha256-vdX24CZoL31+G+C2BRsgnaL0AqLdi9HEvZwlrSYxCNA";
   };
+
+  postPatch =
+    (oldAttrs.postPatch or "")
+    + ''
+      # allow newer autoreconf to run successfully
+      touch NEWS README AUTHORS ChangeLog
+    '';
 })
