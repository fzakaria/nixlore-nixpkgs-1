From: "Moritz Sanft" <58110325+msanft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gossip: add missing dependencies
Date: Wed, 11 Sep 2024 11:11:03 +0000
Message-ID: <341182.patch.96509bec4762@nixpkgs.nixlore.dev>
In-Reply-To: <341182@nixpkgs.nixlore.dev>
References: <341182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341182/commits/96509bec476233de378fae3e724d0f945e5a263e
X-GitHub-Login: msanft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gossip/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/gossip/package.nix b/pkgs/by-name/go/gossip/package.nix
index e5588618369e..9144634d6358 100644
--- a/pkgs/by-name/go/gossip/package.nix
+++ b/pkgs/by-name/go/gossip/package.nix
@@ -13,6 +13,7 @@
 , rustPlatform
 , stdenv
 , wayland
+, wayland-scanner
 , xorg
 }:
 
@@ -54,6 +55,8 @@ rustPlatform.buildRustPackage rec {
     git
     pkg-config
     rustPlatform.bindgenHook
+  ] ++ lib.optionals stdenv.isLinux [
+    wayland-scanner
   ];
 
   buildInputs = [
@@ -64,8 +67,11 @@ rustPlatform.buildRustPackage rec {
     openssl
   ] ++ lib.optionals stdenv.isDarwin [
     darwin.apple_sdk.frameworks.AppKit
+    darwin.apple_sdk.frameworks.Cocoa
     darwin.apple_sdk.frameworks.CoreGraphics
     darwin.apple_sdk.frameworks.Foundation
+    darwin.apple_sdk.frameworks.ForceFeedback
+    darwin.apple_sdk.frameworks.AVFoundation
   ] ++ lib.optionals stdenv.isLinux [
     wayland
     xorg.libX11
@@ -84,7 +90,7 @@ rustPlatform.buildRustPackage rec {
     ln -s $out/logo/gossip.png $out/share/icons/hicolor/128x128/apps/gossip.png
   '';
 
-  postFixup = ''
+  postFixup = lib.optionalString (!stdenv.isDarwin) ''
     patchelf $out/bin/gossip \
       --add-rpath ${lib.makeLibraryPath [ libGL libxkbcommon wayland ]}
   '';
