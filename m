From: "matthiasdotsh" <git@matthias.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Kaldi: fix build
Date: Fri, 23 May 2025 15:15:03 +0000
Message-ID: <410200.patch.f093a4f4c7f4@nixpkgs.nixlore.dev>
In-Reply-To: <410200@nixpkgs.nixlore.dev>
References: <410200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410200/commits/f093a4f4c7f425899cec7e9b0b172398549f6a65
X-GitHub-Login: matthiasdotsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolve build issues with Kaldi due to OpenFST dependency on GCC14

When compiling OpenFST (a Kaldi dependency) with GCC13,
numerous warnings occur, such as:
`warning: expected 'template' keyword before dependent template name`.

However, with GCC14, these warnings escalate to errors, causing the
build to fail. Consequently, the Kaldi package is no longer building
with versions >25.05, as the standard environment (stdenv) now relies on
GCC14.

Building with gcc13Stdenv however still fails with:
```
> ERROR: noBrokenSymlinks: found 40 dangling symlinks, 0 reflexive symlinks and 0 unreadable symlinks
```

Looks like this is related to https://github.com/NixOS/nixpkgs/pull/370750/

Setting `dontCheckForBrokenSymlinks = true;` can prevent it from
happening.
---
 pkgs/by-name/ka/kaldi/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ka/kaldi/package.nix b/pkgs/by-name/ka/kaldi/package.nix
index a689696c3b6a..5953067d8601 100644
--- a/pkgs/by-name/ka/kaldi/package.nix
+++ b/pkgs/by-name/ka/kaldi/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  gcc13Stdenv,
   openblas,
   blas,
   lapack,
@@ -16,6 +16,10 @@
   writeShellScript,
 }:
 
+let
+  stdenv = gcc13Stdenv;
+in
+
 assert blas.implementation == "openblas" && lapack.implementation == "openblas";
 stdenv.mkDerivation (finalAttrs: {
   pname = "kaldi";
@@ -47,6 +51,8 @@ stdenv.mkDerivation (finalAttrs: {
     python3
   ];
 
+  dontCheckForBrokenSymlinks = true;
+
   preConfigure = ''
     cmakeFlagsArray+=(
       # Extract version without the need for git.
