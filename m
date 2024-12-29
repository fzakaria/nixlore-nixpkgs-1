From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itgmania: init at 0.9.0
Date: Sun, 29 Dec 2024 14:52:27 +0000
Message-ID: <355725.c2564748413@nixpkgs.nixlore.dev>
In-Reply-To: <355725@nixpkgs.nixlore.dev>
References: <355725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355725#issuecomment-2564748413
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

works well for me, if i `cd ./result/bin` before running it, otherwise it exits w/o saying why. have you seen that before? it can be fixed by wrapping `itgmania` like so:

```diff
--- pkgs/by-name/it/itgmania/package.nix
+++ pkgs/by-name/it/itgmania/package.nix
@@ -18,6 +18,7 @@
   libXtst,
   udev,
   makeDesktopItem,
+  makeWrapper,
 }:

 stdenv.mkDerivation (finalAttrs: {
@@ -37,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     nasm
     pkg-config
     copyDesktopItems
+    makeWrapper
   ];

   buildInputs = [
@@ -57,7 +59,9 @@ stdenv.mkDerivation (finalAttrs: {

   postInstall = ''
     mkdir -p $out/bin
-    ln -s $out/itgmania/itgmania $out/bin/itgmania
+    makeWrapper $out/itgmania/itgmania $out/bin/itgmania \
+      --run "cd $out/itgmania"

     mkdir -p $out/share/icons/hicolor/scalable/apps/
     ln -s $out/itgmania/Data/logo.svg $out/share/icons/hicolor/scalable/apps/itgmania.svg
```
