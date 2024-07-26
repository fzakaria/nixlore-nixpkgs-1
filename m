From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] _1oom: format to nixfmt-rfc-style
Date: Fri, 26 Jul 2024 00:32:25 +0000
Message-ID: <330041.patch.a065bf03e55c@nixpkgs.nixlore.dev>
In-Reply-To: <330041@nixpkgs.nixlore.dev>
References: <330041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330041/commits/a065bf03e55c78165955c6fa58f85ebac091ad4a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/1oom/default.nix | 38 +++++++++++++++++++++++++++++++------
 1 file changed, 32 insertions(+), 6 deletions(-)

diff --git a/pkgs/games/1oom/default.nix b/pkgs/games/1oom/default.nix
index f8247fb9b311..9f7b23f4cac1 100644
--- a/pkgs/games/1oom/default.nix
+++ b/pkgs/games/1oom/default.nix
@@ -1,4 +1,19 @@
-{ lib, stdenv, fetchFromGitHub, gitUpdater, autoreconfHook, allegro, libsamplerate, libX11, libXext, SDL, SDL_mixer, SDL2, SDL2_mixer, readline }:
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gitUpdater,
+  autoreconfHook,
+  allegro,
+  libsamplerate,
+  libX11,
+  libXext,
+  SDL,
+  SDL_mixer,
+  SDL2,
+  SDL2_mixer,
+  readline,
+}:
 
 stdenv.mkDerivation rec {
   pname = "1oom";
@@ -12,9 +27,22 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [ autoreconfHook ];
-  buildInputs = [ allegro libsamplerate libX11 libXext SDL SDL_mixer SDL2 SDL2_mixer readline ];
+  buildInputs = [
+    allegro
+    libsamplerate
+    libX11
+    libXext
+    SDL
+    SDL_mixer
+    SDL2
+    SDL2_mixer
+    readline
+  ];
 
-  outputs = [ "out" "doc" ];
+  outputs = [
+    "out"
+    "doc"
+  ];
 
   postInstall = ''
     install -d $doc/share/doc/${pname}
@@ -22,9 +50,7 @@ stdenv.mkDerivation rec {
       HACKING NEWS PHILOSOPHY README.md doc/*.txt
   '';
 
-  passthru.updateScript = gitUpdater {
-    rev-prefix = "f";
-  };
+  passthru.updateScript = gitUpdater { rev-prefix = "f"; };
 
   meta = with lib; {
     homepage = "https://github.com/1oom-fork/1oom";
