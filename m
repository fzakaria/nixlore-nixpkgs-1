From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] swt: 4.5 -> 4.33 & more
Date: Sun, 13 Oct 2024 19:12:48 +0000
Message-ID: <347022.c2409091740@nixpkgs.nixlore.dev>
In-Reply-To: <347022@nixpkgs.nixlore.dev>
References: <347022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347022#issuecomment-2409091740
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh I see. I get the same error with and without that change to swt, while I apply the following patch upon hdfview's expression:
```patch
commit f5a7868f9a72b5fa3acfb757d0349e9e7e1bfc50
Author: Doron Behar <doron.behar@gmail.com>
Date:   Sun Oct 6 22:35:50 2024 +0300

    hdfview: unbreak

diff --git a/pkgs/tools/misc/hdfview/default.nix b/pkgs/tools/misc/hdfview/default.nix
index 3274762d87c3..48656b5a1b2b 100644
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
+      cp ${swt}/jars/swt.jar lib/ext/swt/${os}/${arch}/swt.jar
 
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
As we are not sure if it actually helps, I kept that commit one of my local branch, and removed it from this PR.
