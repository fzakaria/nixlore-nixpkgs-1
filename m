From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anydesk: add missing dependencies
Date: Wed, 25 Dec 2024 12:54:34 +0000
Message-ID: <366250.r2522583438@nixpkgs.nixlore.dev>
In-Reply-To: <366250@nixpkgs.nixlore.dev>
References: <366250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366250#pullrequestreview-2522583438
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> It might be worth checking if Anydesk still depends on `gnome2` etc?

GUI opens without it, thanks @TheArcaneBrony !

```diff
diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
index 5873cb7cd3d8..c9b5b8e7ef52 100644
--- a/pkgs/by-name/an/anydesk/package.nix
+++ b/pkgs/by-name/an/anydesk/package.nix
@@ -10,7 +10,6 @@
   cairo,
   gdk-pixbuf,
   glib,
-  gnome2,
   gtk3,
   dbus,
   harfbuzz,
@@ -57,7 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
       libz
       stdenv.cc.cc
       pango
-      gnome2.gtkglext
       libGLU
       libGL
       minizip
@@ -118,11 +116,6 @@ stdenv.mkDerivation (finalAttrs: {
       --set-rpath "${lib.makeLibraryPath finalAttrs.buildInputs}" \
       $out/bin/anydesk
 
-    # pangox is not actually necessary (it was only added as a part of gtkglext)
-    patchelf \
-      --remove-needed libpangox-1.0.so.0 \
-      $out/bin/anydesk
-
     wrapProgram $out/bin/anydesk \
       --prefix PATH : ${
         lib.makeBinPath [
```
