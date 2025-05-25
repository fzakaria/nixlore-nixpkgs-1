From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] eduke32: remove gtk2
Date: Sun, 25 May 2025 18:01:53 +0000
Message-ID: <410876.patch.9fc20cc5e9da@nixpkgs.nixlore.dev>
In-Reply-To: <410876@nixpkgs.nixlore.dev>
References: <410876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410876/commits/9fc20cc5e9da299098563a5f412f1eb4be2b3551
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gtk2 is used for the startup window, but we never actually used it
because we never added gtk2 to LD_LIBRARY_PATH.
---
 pkgs/by-name/ed/eduke32/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ed/eduke32/package.nix b/pkgs/by-name/ed/eduke32/package.nix
index d91708be249c..3033001f6545 100644
--- a/pkgs/by-name/ed/eduke32/package.nix
+++ b/pkgs/by-name/ed/eduke32/package.nix
@@ -9,12 +9,12 @@
   copyDesktopItems,
   alsa-lib,
   flac,
-  gtk2,
   libvorbis,
   libvpx,
   libGL,
   SDL2,
   SDL2_mixer,
+  xorg,
   graphicsmagick,
   unstableGitUpdater,
 }:
@@ -60,8 +60,8 @@ stdenv.mkDerivation (finalAttrs: {
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       alsa-lib
-      gtk2
       libGL
+      xorg.libX11
     ];
 
   nativeBuildInputs =
@@ -93,6 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     "SDLCONFIG=${SDL2}/bin/sdl2-config"
     "VC_HASH=${lib.substring 0 9 finalAttrs.src.rev}"
     "VC_BRANCH=master"
+    "HAVE_GTK2=0"
   ];
 
   buildFlags = [
