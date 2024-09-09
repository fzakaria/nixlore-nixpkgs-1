From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python312Packages.scipy: use numpy.coreIncludeDir
Date: Mon, 09 Sep 2024 20:01:15 +0000
Message-ID: <340832.c2338973633@nixpkgs.nixlore.dev>
In-Reply-To: <340832@nixpkgs.nixlore.dev>
References: <340832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340832#issuecomment-2338973633
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why do we need `isNumpy2`? Isn't `lib.versionAtLeast numpy.version "2"` good enough?

It can become too long to condition stuff based on this. I was even thinking of demonstrating the usage of it in e.g:
```diff
diff --git i/pkgs/development/python-modules/h5py/default.nix w/pkgs/development/python-modules/h5py/default.nix
index 13a464dccb4c..53b85662007d 100644
--- i/pkgs/development/python-modules/h5py/default.nix
+++ w/pkgs/development/python-modules/h5py/default.nix
@@ -49,7 +49,7 @@ buildPythonPackage rec {
 
   # avoid strict pinning of numpy, can't be replaced with pythonRelaxDepsHook,
   # see: https://github.com/NixOS/nixpkgs/issues/327941
-  postPatch = ''
+  postPatch = lib.optionals (!numpy.isNumpy2) ''
     substituteInPlace pyproject.toml \
       --replace-fail "numpy >=2.0.0rc1" "numpy"
   '';
diff --git i/pkgs/development/python-modules/matplotlib/default.nix w/pkgs/development/python-modules/matplotlib/default.nix
index 2bcf4d246c45..a372aaa228dc 100644
--- i/pkgs/development/python-modules/matplotlib/default.nix
+++ w/pkgs/development/python-modules/matplotlib/default.nix
@@ -109,9 +109,10 @@ buildPythonPackage rec {
   # With the following patch we just hard-code these paths into the install
   # script.
   postPatch =
-    ''
+    lib.optionalString (!numpy.isNumpy2) ''
       substituteInPlace pyproject.toml \
         --replace-fail '"numpy>=2.0.0rc1,<2.3",' ""
+    '' + ''
       patchShebangs tools
     ''
     + lib.optionalString (stdenv.isLinux && interactive) ''
```
But I'm not sure if you'll like this. The same can be done for `scipy`, but there it may trigger rebuilds.
