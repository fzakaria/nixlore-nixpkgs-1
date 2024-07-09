From: =?utf-8?q?Andr=C3=A9_Silva?= <andrerfosilva@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] skypeforlinux, spotify: remove snap.yaml file
Date: Tue, 09 Jul 2024 08:47:48 +0000
Message-ID: <325784.patch.9fa985d96444@nixpkgs.nixlore.dev>
In-Reply-To: <325784@nixpkgs.nixlore.dev>
References: <325784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325784/commits/9fa985d96444a8fbe5f7ff4f2ed83c6886117994
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

backports #326128
(cherry picked from commit d993f55ca63a614aa0ecf2d7f44e35c4bc245ff6)
---
 pkgs/applications/audio/spotify/linux.nix | 2 --
 pkgs/by-name/sk/skypeforlinux/package.nix | 4 ++--
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/audio/spotify/linux.nix b/pkgs/applications/audio/spotify/linux.nix
index cef748b195cd..157bcbf1382e 100644
--- a/pkgs/applications/audio/spotify/linux.nix
+++ b/pkgs/applications/audio/spotify/linux.nix
@@ -129,8 +129,6 @@ stdenv.mkDerivation {
       mkdir -p $libdir
       mv ./usr/* $out/
 
-      cp meta/snap.yaml $out
-
       # Work around Spotify referring to a specific minor version of
       # OpenSSL.
 
diff --git a/pkgs/by-name/sk/skypeforlinux/package.nix b/pkgs/by-name/sk/skypeforlinux/package.nix
index ed1af873be34..ccbf87a14940 100644
--- a/pkgs/by-name/sk/skypeforlinux/package.nix
+++ b/pkgs/by-name/sk/skypeforlinux/package.nix
@@ -127,7 +127,7 @@ stdenv.mkDerivation {
   unpackPhase = ''
     runHook preUnpack
 
-    unsquashfs "$src" /meta/{'gui/*.desktop',snap.yaml} \
+    unsquashfs "$src" '/meta/gui/*.desktop' \
         /usr/share/{doc/skypeforlinux,'icons/hicolor/*/apps/skypeforlinux.png',kservices5,pixmaps,skypeforlinux}
     sourceRoot=squashfs-root
 
@@ -139,7 +139,7 @@ stdenv.mkDerivation {
 
     mkdir -p "$out/bin"
     mv meta/gui usr/share/applications
-    mv meta/snap.yaml usr/share "$out"
+    mv usr/share "$out"
     ln -s "$out/share/skypeforlinux/skypeforlinux" "$out/bin"
 
     runHook postInstall
