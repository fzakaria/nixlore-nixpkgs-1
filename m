From: "paparodeo" <paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freshBootstrapTools.bootstrapTools: switch to llvm-readtapi
Date: Tue, 18 Feb 2025 16:51:54 +0000
Message-ID: <383108.c2666287989@nixpkgs.nixlore.dev>
In-Reply-To: <383108@nixpkgs.nixlore.dev>
References: <383108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383108#issuecomment-2666287989
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like https://github.com/NixOS/nixpkgs/pull/379368 broke the build:
```
error: unpack/bin/bash missing lib for @rpath/libreadline.8.dylib
```
using the attribute `bashNonInteractive` rather than `bash` fixes the build for me.
```diff
diff --git a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
index 1f50bcf5188a..a45291072abd 100644
--- a/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
+++ b/pkgs/stdenv/darwin/stdenv-bootstrap-tools.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  bash,
+  bashNonInteractive,
   bzip2,
   coreutils,
   cpio,
@@ -130,7 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
       cp ${getBin coreutils_}/bin/* $out/bin
       (cd $out/bin && rm vdir dir sha*sum pinky factor pathchk runcon shuf who whoami shred users)
 
-      cp -d ${getBin bash}/bin/{ba,}sh $out/bin
+      cp -d ${getBin bashNonInteractive}/bin/{ba,}sh $out/bin
       cp -d ${getBin diffutils}/bin/* $out/bin
       cp ${getBin findutils}/bin/{find,xargs} $out/bin
       cp -d ${getBin gawk}/bin/{g,}awk $out/bin
@@ -190,7 +190,7 @@ stdenv.mkDerivation (finalAttrs: {
 
       # tools needed to unpack bootstrap archive
       mkdir -p unpack/bin unpack/lib
-      cp -d ${getBin bash}/bin/{bash,sh} unpack/bin
+      cp -d ${getBin bashNonInteractive}/bin/{ba,}sh unpack/bin
       cp ${getBin coreutils_}/bin/mkdir unpack/bin
       cp ${getBin gnutar}/bin/tar unpack/bin
       cp ${getBin xz}/bin/xz unpack/bin

```
