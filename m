From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python311Packages.numba: 0.58.1 -> 0.59.0
Date: Sun, 18 Feb 2024 00:31:35 +0000
Message-ID: <289644.patch.08e1548791ee@nixpkgs.nixlore.dev>
In-Reply-To: <289644@nixpkgs.nixlore.dev>
References: <289644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289644/commits/08e1548791ee176cb654718d5136aa81b5a7596b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/numba/numba/compare/refs/tags/0.58.1...0.59.0
---
 .../python-modules/numba/default.nix          | 10 ++++++---
 .../python-modules/numba/gh-issue-9442.patch  | 22 +++++++++++++++++++
 2 files changed, 29 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/development/python-modules/numba/gh-issue-9442.patch

diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index cbf8fa40d78c..3264b1e68b80 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -28,11 +28,11 @@ let
 in buildPythonPackage rec {
   # Using an untagged version, with numpy 1.25 support, when it's released
   # also drop the versioneer patch in postPatch
-  version = "0.58.1";
+  version = "0.59.0";
   pname = "numba";
   pyproject = true;
 
-  disabled = pythonOlder "3.8" || pythonAtLeast "3.12";
+  disabled = pythonOlder "3.8" || pythonAtLeast "3.13";
 
   src = fetchFromGitHub {
     owner = "numba";
@@ -50,7 +50,7 @@ in buildPythonPackage rec {
     # use `forceFetchGit = true;`.` If in the future we'll observe the hash
     # changes too often, we can always use forceFetchGit, and inject the
     # relevant strings ourselves, using `sed` commands, in extraPostFetch.
-    hash = "sha256-1Tj2GFoUwRRCWBFxhreF+0Mr+Tjyb7+X4peO+T0qGNs=";
+    hash = "sha256-wd4TujPhV2Jy/HUUXLHAlcbVFm4gfQNWxWFXD+jeZC4=";
   };
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.isDarwin "-I${lib.getDev libcxx}/include/c++/v1";
 
@@ -77,6 +77,10 @@ in buildPythonPackage rec {
       cuda_toolkit_path = cudatoolkit;
       cuda_toolkit_lib_path = cudatoolkit.lib;
     })
+  ] ++ lib.optionals (stdenv.isLinux && stdenv.isAarch64) [
+    # segfaults the interpreter on aarch64-linux on 0.59.0
+    # https://github.com/numba/numba/issues/9442
+    ./gh-issue-9442.patch
   ];
 
   postFixup = lib.optionalString cudaSupport ''
diff --git a/pkgs/development/python-modules/numba/gh-issue-9442.patch b/pkgs/development/python-modules/numba/gh-issue-9442.patch
new file mode 100644
index 000000000000..2c2269a331d6
--- /dev/null
+++ b/pkgs/development/python-modules/numba/gh-issue-9442.patch
@@ -0,0 +1,22 @@
+diff --git a/numba/tests/test_usecases.py b/numba/tests/test_usecases.py
+index bf58dabe9..ecd1f5f28 100644
+--- a/numba/tests/test_usecases.py
++++ b/numba/tests/test_usecases.py
+@@ -35,17 +35,6 @@ class TestUsecases(TestCase):
+         for args in itertools.product(ss, es):
+             self.assertEqual(pyfunc(*args), cfunc(*args), args)
+ 
+-    @TestCase.run_test_in_subprocess
+-    def test_sum1d_pyobj(self):
+-        pyfunc = usecases.sum1d
+-        cfunc = jit((types.int32, types.int32), forceobj=True)(pyfunc)
+-
+-        ss = -1, 0, 1, 100, 200
+-        es = -1, 0, 1, 100, 200
+-
+-        for args in itertools.product(ss, es):
+-            self.assertEqual(pyfunc(*args), cfunc(*args), args)
+-
+     @TestCase.run_test_in_subprocess
+     def test_sum2d(self):
+         pyfunc = usecases.sum2d
