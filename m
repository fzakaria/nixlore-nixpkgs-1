From: "Manuel Frischknecht" <manuel.frischknecht@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] commandergenius: fix X11 includes
Date: Mon, 26 May 2025 03:04:43 +0000
Message-ID: <410987.patch.2c330301e933@nixpkgs.nixlore.dev>
In-Reply-To: <410987@nixpkgs.nixlore.dev>
References: <410987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410987/commits/2c330301e933bf90a59b2e34d3ed9d3275c4c58a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The SDL2 compatibility layer still includes X11 libraries in some
of its headers [1], which breaks the build of commandergenius if
`xorg.libX11` is not included as build input.

[1]: https://github.com/libsdl-org/sdl2-compat/blob/291749630d731d45f7a5ff3d4b2429fbeb58ac4c/include/SDL2/SDL_syswm.h#L68

(cherry picked from commit b722a78968a33a9ac87f0f002d079a81fd351e75)
---
 pkgs/by-name/co/commandergenius/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/co/commandergenius/package.nix b/pkgs/by-name/co/commandergenius/package.nix
index a9b0afe5d19d..d528beecca68 100644
--- a/pkgs/by-name/co/commandergenius/package.nix
+++ b/pkgs/by-name/co/commandergenius/package.nix
@@ -14,6 +14,7 @@
   SDL2_mixer,
   SDL2_ttf,
   python3,
+  xorg,
 }:
 
 stdenv.mkDerivation rec {
@@ -38,6 +39,7 @@ stdenv.mkDerivation rec {
     zlib
     curl
     python3
+    xorg.libX11
   ];
 
   cmakeFlags = [
