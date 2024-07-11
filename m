From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: (staging) Build failure: ffmpeg_4
Date: Thu, 11 Jul 2024 05:32:24 +0000
Message-ID: <326231.c2222070896@nixpkgs.nixlore.dev>
In-Reply-To: <326231@nixpkgs.nixlore.dev>
References: <326231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/326231#issuecomment-2222070896
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If nothing else works I'm using this hack locally:
```diff
commit 92922aaf8cd2b4c5df0185cc6d6de45594d09f51
Author: Sergei Trofimovich <slyich@gmail.com>
Date:   Sun Jul 7 10:36:19 2024 +0100

    ffmpeg_4: pin to older texinfo6_7

diff --git a/pkgs/development/libraries/ffmpeg/generic.nix b/pkgs/development/libraries/ffmpeg/generic.nix
index 7da5508b7ab7..1fa3229145d6 100644
--- a/pkgs/development/libraries/ffmpeg/generic.nix
+++ b/pkgs/development/libraries/ffmpeg/generic.nix
@@ -1,4 +1,4 @@
-{ lib, stdenv, buildPackages, removeReferencesTo, addDriverRunpath, pkg-config, perl, texinfo, yasm
+{ lib, stdenv, buildPackages, removeReferencesTo, addDriverRunpath, pkg-config, perl, texinfo, texinfo6_7, yasm
 
   # You can fetch any upstream version using this derivation by specifying version and hash
   # NOTICE: Always use this argument to override the version. Do not use overrideAttrs.
@@ -753,7 +753,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   strictDeps = true;
 
-  nativeBuildInputs = [ removeReferencesTo addDriverRunpath perl pkg-config texinfo yasm ]
+  nativeBuildInputs = [ removeReferencesTo addDriverRunpath perl pkg-config ] ++ (if lib.versionOlder version "5" then [ texinfo6_7 ] else [ texinfo ]) ++ [ yasm ]
   ++ optionals withCudaLLVM [ clang ];
 
   buildInputs = []
```
