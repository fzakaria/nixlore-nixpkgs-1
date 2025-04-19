From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elvis: unbreak darwin
Date: Sat, 19 Apr 2025 15:05:20 +0000
Message-ID: <400092.patch.3795d4e872d0@nixpkgs.nixlore.dev>
In-Reply-To: <400092@nixpkgs.nixlore.dev>
References: <400092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400092/commits/3795d4e872d014e6f8f341c267ffd1485e49a53d
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Luke Granger-Brown <git@lukegb.com>
---
 pkgs/by-name/el/elvis/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/el/elvis/package.nix b/pkgs/by-name/el/elvis/package.nix
index fe32e110c66b..ce4c70ee3085 100644
--- a/pkgs/by-name/el/elvis/package.nix
+++ b/pkgs/by-name/el/elvis/package.nix
@@ -36,7 +36,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [ ncurses ];
 
-  configureFlags = [ "--ioctl=termios" ];
+  configureFlags = [
+    "--ioctl=termios"
+    "--libs=-lncurses"
+  ];
 
   strictDeps = false;
 
@@ -46,6 +49,11 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail 'if [ -f /usr/include/sys/wait.h ]' 'if true'
   '';
 
+  postConfigure = ''
+    echo >>config.h '#undef NEED_MEMMOVE'
+    echo >>config.h '#define NEED_IOCTL_H'
+  '';
+
   installPhase = ''
     runHook preInstall
 
