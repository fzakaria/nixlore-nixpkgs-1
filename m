From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xwax: fix build
Date: Fri, 09 May 2025 18:05:18 +0000
Message-ID: <405668.patch.2236e6d85d1d@nixpkgs.nixlore.dev>
In-Reply-To: <405668@nixpkgs.nixlore.dev>
References: <405668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/405668/commits/2236e6d85d1de322342bd9eedf43011bfebf4a32
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe ALSA was previously propagated by one of the dependencies, but
it seems to have been removed.
---
 pkgs/by-name/xw/xwax/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xw/xwax/package.nix b/pkgs/by-name/xw/xwax/package.nix
index ddfdcc9db07f..c5e18975763b 100644
--- a/pkgs/by-name/xw/xwax/package.nix
+++ b/pkgs/by-name/xw/xwax/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  alsa-lib,
   SDL,
   SDL_ttf,
   jack2,
@@ -34,6 +35,8 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   buildInputs = [
+    alsa-lib
+
     # sdl
     SDL
     SDL_ttf
@@ -62,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase = ''
     runHook preInstall
     mkdir -p $out/bin
-    cp xwax  $out/bin/xwax
+    cp xwax $out/bin/xwax
     runHook postInstall
   '';
 
