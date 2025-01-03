From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python312Packages.sphinx: re-enable cython test
Date: Fri, 03 Jan 2025 19:10:51 +0000
Message-ID: <365705.c2569694190@nixpkgs.nixlore.dev>
In-Reply-To: <365705@nixpkgs.nixlore.dev>
References: <365705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365705#issuecomment-2569694190
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, this also doesn't work properly under Python 3.12 because cython needs distutils for pyximport (which is used in the test), and this isn't available in stdlib anymore. You can't depend on distutils here because it causes a dependency loop.

My (awful) suggestion is that we instead introduce a dependency on setuptools, which will stub out distutils with its own implementation:

```patch
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -31,7 +31,8 @@
   typing-extensions,
 
   # check phase
-  cython_0,
+  cython,
+  setuptools,
   defusedxml,
   filelock,
   html5lib,
@@ -60,6 +61,12 @@ buildPythonPackage rec {
     hash = "sha256-/5zH9IdLmTGnn5MY4FFSuZOIeF/x1L9Ga/wp57XrAQo=";
   };
 
+  prePatch = ''
+    # Import setuptools before distutils to use setuptools' distutils.
+    # This avoids a dependency loop on Python >=3.12, where distutils was removed from the stdlib.
+    sed -i '/import pyximport/i\    import setuptools' tests/test_extensions/test_ext_autodoc.py
+  '';
+
   build-system = [ flit-core ];
 
   dependencies =
@@ -88,7 +95,8 @@ buildPythonPackage rec {
   __darwinAllowLocalNetworking = true;
 
   nativeCheckInputs = [
-    cython_0
+    cython
+    setuptools
     defusedxml
     filelock
     html5lib
```

WDYT?
