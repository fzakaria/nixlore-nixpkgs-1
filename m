From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycparser: fix test failures
Date: Sat, 21 Dec 2024 14:52:30 +0000
Message-ID: <358147.rc1894641705@nixpkgs.nixlore.dev>
In-Reply-To: <358147.patch.6fa1c2e517c3@nixpkgs.nixlore.dev>
References: <358147@nixpkgs.nixlore.dev> <358147.patch.6fa1c2e517c3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358147#discussion_r1894641705
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycparser/default.nix b/pkgs/development/python-modules/pycparser/default.nix
> @@ -17,11 +18,22 @@ buildPythonPackage rec {
> [...]
>    build-system = [ setuptools ];
>  
> -  nativeCheckInputs = [ unittestCheckHook ];
>    disabled = pythonOlder "3.8";
>  
> +  nativeCheckInputs = [
> +    unittestCheckHook
> +    gcc

I doubt gcc is correct on plaforms that use clang. Also providing gcc is rarely correct, it should probably be
`pkgsBuildBuild.stdenv.cc` which provides you with both the compiler and linker probably. This way when you cross compile pycparser to musl (pkgsStatic for example) you don't need to compile pkgsStatic.gcc, using the build platform is enough.

This way:
```diff
diff --git a/pkgs/development/python-modules/pycparser/default.nix b/pkgs/development/python-modules/pycparser/default.nix
index 33a8b12fc707..d18091667ce8 100644
--- a/pkgs/development/python-modules/pycparser/default.nix
+++ b/pkgs/development/python-modules/pycparser/default.nix
@@ -5,7 +5,7 @@
   setuptools,
   unittestCheckHook,
   pythonOlder,
-  gcc,
+  pkgsBuildBuild,
 }:
 
 buildPythonPackage rec {
@@ -20,9 +20,9 @@ buildPythonPackage rec {
 
   postPatch = ''
     substituteInPlace tests/test_util.py examples/using_cpp_libc.py pycparser/__init__.py \
-      --replace-fail "'cpp'" "'${lib.getBin gcc}/bin/cpp'"
+      --replace-fail "'cpp'" "'${pkgsBuildBuild.stdenv.cc.targetPrefix}cpp'"
     substituteInPlace tests/test_util.py examples/using_gcc_E_libc.py \
-      --replace-warn "'gcc'" "'${lib.getBin gcc}/bin/gcc'"
+      --replace-warn "'gcc'" "'${pkgsBuildBuild.stdenv.cc.targetPrefix}cc'"
   '';
 
   build-system = [ setuptools ];
@@ -31,7 +31,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     unittestCheckHook
-    gcc
+    pkgsBuildBuild.stdenv.cc
   ];
 
   unittestFlagsArray = [
```
