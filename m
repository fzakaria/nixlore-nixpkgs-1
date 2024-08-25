From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xmoto: 0.6.1 -> 0.6.2
Date: Sun, 25 Aug 2024 10:27:17 +0000
Message-ID: <337222.patch.7d09678df558@nixpkgs.nixlore.dev>
In-Reply-To: <337222@nixpkgs.nixlore.dev>
References: <337222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337222/commits/7d09678df558b5d11308b35d5a8a9b03a8b63a76
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The primary change is the switch to SDL2.

Changes: https://github.com/xmoto/xmoto/releases/tag/v0.6.2
---
 pkgs/games/xmoto/default.nix | 35 +++++++++++++++++------------------
 1 file changed, 17 insertions(+), 18 deletions(-)

diff --git a/pkgs/games/xmoto/default.nix b/pkgs/games/xmoto/default.nix
index 615b30fc644e..181868d93347 100644
--- a/pkgs/games/xmoto/default.nix
+++ b/pkgs/games/xmoto/default.nix
@@ -1,26 +1,19 @@
-{ lib, stdenv, fetchFromGitHub, fetchpatch, cmake, gettext, makeWrapper, bzip2
-, curl, libjpeg, libxml2, xz, lua, ode, libGL, libpng, SDL, SDL_mixer, SDL_net
-, SDL_ttf, sqlite, libxdg_basedir, zlib }:
+{ lib, stdenv, fetchFromGitHub, cmake, gettext, makeWrapper, bzip2
+, curl, libjpeg, libxml2, xz, lua, ode, libGL, libGLU, libpng
+, pkg-config, SDL2, SDL2_mixer, SDL2_net , SDL2_ttf
+, sqlite, libxdg_basedir, zlib }:
 
 stdenv.mkDerivation rec {
   pname = "xmoto";
-  version = "0.6.1";
+  version = "0.6.2";
 
   src = fetchFromGitHub {
     owner = pname;
     repo = pname;
-    rev = version;
-    sha256 = "00f5ha79lfa2iiaz66wl0hl5dapa1l15qdr7m7knzi0ll7j6z66n";
+    rev = "v${version}";
+    hash = "sha256-n58GB5HA50ybSq0ssvJMq+p3I3JThHUGLZ5sHy/245M=";
   };
 
-  patches = [
-    # Fix build with Nix
-    (fetchpatch {
-      url = "https://github.com/xmoto/xmoto/commit/536dcc7ec77a4c4c454b86220e85b1cb3cd1c7f7.patch";
-      sha256 = "0h9lld668jrbmrqva89zqwp63jiagjj86prkxzx6372p3kk9y7g7";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     gettext
@@ -36,16 +29,22 @@ stdenv.mkDerivation rec {
     lua
     ode
     libGL
+    libGLU
     libpng
-    SDL
-    SDL_mixer
-    SDL_net
-    SDL_ttf
+    SDL2
+    SDL2_mixer
+    SDL2_net
+    SDL2_ttf
     sqlite
     libxdg_basedir
     zlib
   ];
 
+  # Should normally come from SDL2_ttf pkg-config, but xmoto does not
+  # use it and uses include directories directly. Let's re-inject the
+  # path here.
+  env.NIX_CFLAGS_COMPILE = "-I${lib.getDev SDL2}/include/SDL2";
+
   preFixup = ''
     wrapProgram "$out/bin/xmoto" \
       --prefix XDG_DATA_DIRS : "$out/share/"
