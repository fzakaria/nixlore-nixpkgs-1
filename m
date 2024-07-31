From: "Donovan Glover" <donovan@dglover.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] srb2: patch missing libGLU dependency
Date: Wed, 31 Jul 2024 16:37:43 +0000
Message-ID: <331331.patch.05ef469ea469@nixpkgs.nixlore.dev>
In-Reply-To: <331331@nixpkgs.nixlore.dev>
References: <331331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331331/commits/05ef469ea4697265b061a8c6168fd96c393fc076
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes the following error:

hwOpen of libGLU.so.1: Failed loading libGLU.so.1: libGLU.so.1: cannot
open shared object file: No such file or directory

ERROR: Could not load GLU Library: libGLU.so.1
---
 pkgs/by-name/sr/srb2/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/sr/srb2/package.nix b/pkgs/by-name/sr/srb2/package.nix
index 023f04c7f824..44209cf468bd 100644
--- a/pkgs/by-name/sr/srb2/package.nix
+++ b/pkgs/by-name/sr/srb2/package.nix
@@ -7,6 +7,7 @@
 , nasm
 , libopenmpt
 , game-music-emu
+, libGLU
 , libpng
 , SDL2
 , SDL2_mixer
@@ -80,6 +81,11 @@ stdenv.mkDerivation (finalAttrs: {
     ./thirdparty.patch
   ];
 
+  postPatch = ''
+    substituteInPlace ./src/sdl/ogl_sdl.c \
+      --replace libGLU.so.1 ${libGLU}/lib/libGLU.so.1
+  '';
+
   desktopItems = [
     (makeDesktopItem rec {
       name = "Sonic Robo Blast 2";
