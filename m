From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] swt: 4.5 -> 4.33 & more
Date: Mon, 14 Oct 2024 09:10:08 +0000
Message-ID: <347022.c2410532948@nixpkgs.nixlore.dev>
In-Reply-To: <347022@nixpkgs.nixlore.dev>
References: <347022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347022#issuecomment-2410532948
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK great! ~~I'm working now on a similar fix for hdfview..~~ Pushed your changes in the meantime. Here's what I tried for hdfview which didn't work:
```patch
commit f05376e54d1a333fa4bccbb22883055109ad8d6d
Author: Doron Behar <doron.behar@gmail.com>
Date:   Sun Oct 6 22:35:50 2024 +0300

    hdfview: unbreak

diff --git a/pkgs/tools/misc/hdfview/default.nix b/pkgs/tools/misc/hdfview/default.nix
index 3274762d87c3..a0b47edad2d5 100644
--- a/pkgs/tools/misc/hdfview/default.nix
+++ b/pkgs/tools/misc/hdfview/default.nix
@@ -6,6 +6,7 @@
   jdk,
   hdf4,
   hdf5,
+  swt,
   makeDesktopItem,
   copyDesktopItems,
   strip-nondeterminism,
@@ -46,9 +47,12 @@ stdenv.mkDerivation (finalAttrs: {
   buildPhase =
     let
       arch = if stdenv.hostPlatform.isx86_64 then "x86_64" else "aarch64";
+      os = if stdenv.hostPlatform.isDarwin then "osx" else "linux";
     in
     ''
       runHook preBuild
+      # https://forum.hdfgroup.org/t/building-hdfview-3-1-0-on-centos-6-swt-library-not-found/5698/4
+      ln -sf ${swt}/jars/swt.jar lib/ext/swt/${os}/${arch}/swt.jar
 
       ant createJPackage -Dmachine.arch=${arch}
 
@@ -102,12 +106,5 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [ jiegec ];
     mainProgram = "HDFView";
-    # Startup issue is described here:
-    # https://github.com/NixOS/nixpkgs/issues/340048 A possible solution is
-    # suggested here:
-    # https://forum.hdfgroup.org/t/building-hdfview-3-1-0-on-centos-6-swt-library-not-found/5698
-    # But it requires us to update swt, which is a bit hard, the swt update is tracked here:
-    # https://github.com/NixOS/nixpkgs/issues/219771
-    broken = true;
   };
 })
```
