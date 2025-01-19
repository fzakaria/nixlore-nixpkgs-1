From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meritous: reenable stack protection and apply the proposed patch
Date: Sun, 19 Jan 2025 16:25:41 +0000
Message-ID: <375101.patch.1472953abb19@nixpkgs.nixlore.dev>
In-Reply-To: <375101@nixpkgs.nixlore.dev>
References: <375101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375101/commits/1472953abb19ebede30ae01f47a993165a9361c8
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Instead of applying `sed` locally let's apply the patch pending upstream
inclusion.
---
 pkgs/by-name/me/meritous/package.nix | 23 +++++++++++++++--------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/me/meritous/package.nix b/pkgs/by-name/me/meritous/package.nix
index 010e34bc23bb..33b088e91dee 100644
--- a/pkgs/by-name/me/meritous/package.nix
+++ b/pkgs/by-name/me/meritous/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitLab,
+  fetchpatch,
   SDL,
   SDL_image,
   SDL_mixer,
@@ -19,13 +20,20 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-6KK2anjX+fPsYf4HSOHQ0EQBINqZiVbxo1RmBR6pslg=";
   };
 
+  patches = [
+    # Fix stack overflow on too long files:
+    #   https://gitlab.com/meritous/meritous/-/merge_requests/5
+    (fetchpatch {
+      name = "fix-overflow.patch";
+      url = "https://gitlab.com/meritous/meritous/-/commit/68029f02ccaea86fb96d6dd01edb269ac3e6eff0.patch";
+      hash = "sha256-YRV0cEcn6nEJUdHF/cheezNbsgZmjy0rSUw0tuhUYf0=";
+    })
+  ];
+
   prePatch = ''
     substituteInPlace Makefile \
       --replace "prefix=/usr/local" "prefix=$out" \
       --replace sdl-config ${lib.getDev SDL}/bin/sdl-config
-
-    substituteInPlace src/audio.c \
-      --replace "filename[64]" "filename[256]"
   '';
 
   buildInputs = [
@@ -36,15 +44,14 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   installPhase = ''
+    runHook preInstall
+
     install -m 555 -D meritous $out/bin/meritous
     mkdir -p $out/share/meritous
     cp -r dat/* $out/share/meritous/
-  '';
 
-  hardeningDisable = [
-    "stackprotector"
-    "fortify"
-  ];
+    runHook postInstall
+  '';
 
   meta = with lib; {
     description = "Action-adventure dungeon crawl game";
