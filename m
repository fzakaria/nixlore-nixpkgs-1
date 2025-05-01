From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hheretic: add missing libGL and libGLU depends
Date: Thu, 01 May 2025 21:26:33 +0000
Message-ID: <403458.patch.9c3faa2d1b2a@nixpkgs.nixlore.dev>
In-Reply-To: <403458@nixpkgs.nixlore.dev>
References: <403458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403458/commits/9c3faa2d1b2a4d26bcfc1a19429331867a09cfbc
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without the change the build fails as https://hydra.nixos.org/build/294989234:

    checking for OpenGL support... no
    configure: error: *** OpenGL not found!

ZHF: #403336
---
 pkgs/by-name/hh/hheretic/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/hh/hheretic/package.nix b/pkgs/by-name/hh/hheretic/package.nix
index 64a3fa9d82ac..2b886b6b8522 100644
--- a/pkgs/by-name/hh/hheretic/package.nix
+++ b/pkgs/by-name/hh/hheretic/package.nix
@@ -4,6 +4,8 @@
   fetchFromGitHub,
   SDL,
   SDL_mixer,
+  libGL,
+  libGLU,
   autoreconfHook,
   gitUpdater,
 }:
@@ -27,6 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     SDL
     SDL_mixer
+    libGL
+    libGLU
   ];
 
   strictDeps = true;
