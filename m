From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbsd.makefs: init
Date: Fri, 08 Nov 2024 14:10:37 +0000
Message-ID: <353929.c2464862327@nixpkgs.nixlore.dev>
In-Reply-To: <353929@nixpkgs.nixlore.dev>
References: <353929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353929#issuecomment-2464862327
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that this doesn't build for OpenBSD, just for Linux, and something as simple as 

```diff
diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/makefs/package.nix b/pkgs/os-specific/bsd/openbsd/pkgs/makefs/package.nix
index dbbff2975a88..115a66ff30db 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/makefs/package.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/makefs/package.nix
@@ -1,4 +1,4 @@
-{ mkDerivation, lib }:
+{ lib, stdenv, mkDerivation }:
 mkDerivation {
   path = "usr.sbin/makefs";
   extraPaths = [
@@ -7,8 +7,8 @@ mkDerivation {
     "sys/msdosfs"
     "sys/dev"
   ];
-  patches = [ ./compat.patch ];
-  preBuild = ''
+  patches = lib.optional stdenv.hostPlatform.isOpenBSD ./compat.patch;
+  preBuild = lib.optionalString stdenv.hostPlatform.isOpenBSD ''
     mkdir -p $BSDSRCDIR/usr.sbin/makefs/include
     ln -s $BSDSRCDIR $BSDSRCDIR/usr.sbin/makefs/include/bsdroot
     export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE -I$BSDSRCDIR/usr.sbin/makefs/include"
```

didn't fix it. I am fine figuring that out later, though.
