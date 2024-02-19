From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.numba: restore upstream test
Date: Mon, 19 Feb 2024 17:40:49 +0000
Message-ID: <289995.patch.008733e5452c@nixpkgs.nixlore.dev>
In-Reply-To: <289995@nixpkgs.nixlore.dev>
References: <289995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/289995/commits/008733e5452c01dc1b8a33f275da3b525f618e3d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numba/default.nix          |  4 ----
 .../python-modules/numba/gh-issue-9442.patch  | 22 -------------------
 2 files changed, 26 deletions(-)
 delete mode 100644 pkgs/development/python-modules/numba/gh-issue-9442.patch

diff --git a/pkgs/development/python-modules/numba/default.nix b/pkgs/development/python-modules/numba/default.nix
index 3264b1e68b80..ad72dca6cf51 100644
--- a/pkgs/development/python-modules/numba/default.nix
+++ b/pkgs/development/python-modules/numba/default.nix
@@ -77,10 +77,6 @@ in buildPythonPackage rec {
       cuda_toolkit_path = cudatoolkit;
       cuda_toolkit_lib_path = cudatoolkit.lib;
     })
-  ] ++ lib.optionals (stdenv.isLinux && stdenv.isAarch64) [
-    # segfaults the interpreter on aarch64-linux on 0.59.0
-    # https://github.com/numba/numba/issues/9442
-    ./gh-issue-9442.patch
   ];
 
   postFixup = lib.optionalString cudaSupport ''
diff --git a/pkgs/development/python-modules/numba/gh-issue-9442.patch b/pkgs/development/python-modules/numba/gh-issue-9442.patch
deleted file mode 100644
index 2c2269a331d6..000000000000
--- a/pkgs/development/python-modules/numba/gh-issue-9442.patch
+++ /dev/null
@@ -1,22 +0,0 @@
-diff --git a/numba/tests/test_usecases.py b/numba/tests/test_usecases.py
-index bf58dabe9..ecd1f5f28 100644
---- a/numba/tests/test_usecases.py
-+++ b/numba/tests/test_usecases.py
-@@ -35,17 +35,6 @@ class TestUsecases(TestCase):
-         for args in itertools.product(ss, es):
-             self.assertEqual(pyfunc(*args), cfunc(*args), args)
- 
--    @TestCase.run_test_in_subprocess
--    def test_sum1d_pyobj(self):
--        pyfunc = usecases.sum1d
--        cfunc = jit((types.int32, types.int32), forceobj=True)(pyfunc)
--
--        ss = -1, 0, 1, 100, 200
--        es = -1, 0, 1, 100, 200
--
--        for args in itertools.product(ss, es):
--            self.assertEqual(pyfunc(*args), cfunc(*args), args)
--
-     @TestCase.run_test_in_subprocess
-     def test_sum2d(self):
-         pyfunc = usecases.sum2d
