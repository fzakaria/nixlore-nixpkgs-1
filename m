From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] narsil: remove unused SDL2_sound dependency
Date: Thu, 26 Jun 2025 21:06:01 +0000
Message-ID: <420339.patch.90922faedf17@nixpkgs.nixlore.dev>
In-Reply-To: <420339@nixpkgs.nixlore.dev>
References: <420339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420339/commits/90922faedf17af15f2b427487d5a12b748ab10b8
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`narsil` referrs to SDL2_sound in debug outputs of
configure script/cmake, but actually depends on
SDL2_mixer instead.

[1] https://github.com/NickMcConnell/NarSil/blob/781c0f9c3b485263c5b56c13e8c9875507306cab/configure.ac#L680
---
 pkgs/by-name/na/narsil/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/na/narsil/package.nix b/pkgs/by-name/na/narsil/package.nix
index 70e4a30afb66..c182ee06aa0a 100644
--- a/pkgs/by-name/na/narsil/package.nix
+++ b/pkgs/by-name/na/narsil/package.nix
@@ -8,7 +8,6 @@
   enableSdl2 ? true,
   SDL2,
   SDL2_image,
-  SDL2_sound,
   SDL2_mixer,
   SDL2_ttf,
 }:
@@ -31,7 +30,6 @@ stdenv.mkDerivation rec {
     ++ lib.optionals enableSdl2 [
       SDL2
       SDL2_image
-      SDL2_sound
       SDL2_mixer
       SDL2_ttf
     ];
