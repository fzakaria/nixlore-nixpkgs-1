From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] angband: remove unused SDL2_sound dependency
Date: Thu, 26 Jun 2025 21:06:00 +0000
Message-ID: <420339.patch.8bb02cee0e6c@nixpkgs.nixlore.dev>
In-Reply-To: <420339@nixpkgs.nixlore.dev>
References: <420339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420339/commits/8bb02cee0e6cdff2f6ea91cf810570efd7c77e19
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`angband` referrs to SDL2_sound in debug outputs of
configure script/cmake, but actually depends on
SDL2_mixer instead.

[1] https://github.com/angband/angband/blob/f3797fe9acb712fb9c7ba43d2f779bd18eaf2ada/configure.ac#L699
---
 pkgs/by-name/an/angband/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/an/angband/package.nix b/pkgs/by-name/an/angband/package.nix
index ac2d60a74480..9c2e47a20e4e 100644
--- a/pkgs/by-name/an/angband/package.nix
+++ b/pkgs/by-name/an/angband/package.nix
@@ -7,7 +7,6 @@
   enableSdl2 ? false,
   SDL2,
   SDL2_image,
-  SDL2_sound,
   SDL2_mixer,
   SDL2_ttf,
 }:
@@ -29,7 +28,6 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optionals enableSdl2 [
       SDL2
       SDL2_image
-      SDL2_sound
       SDL2_mixer
       SDL2_ttf
     ];
