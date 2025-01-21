From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.jaxopt: unify disables
Date: Tue, 21 Jan 2025 03:58:19 +0000
Message-ID: <375428.patch.533fe938c482@nixpkgs.nixlore.dev>
In-Reply-To: <375428@nixpkgs.nixlore.dev>
References: <375428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375428/commits/533fe938c482608b42cec00388781009d6256c54
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/jaxopt/default.nix         | 20 ++++---------------
 1 file changed, 4 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/jaxopt/default.nix b/pkgs/development/python-modules/jaxopt/default.nix
index c3347f2dfbdd..f991aaf18265 100644
--- a/pkgs/development/python-modules/jaxopt/default.nix
+++ b/pkgs/development/python-modules/jaxopt/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   fetchpatch,
@@ -76,29 +75,18 @@ buildPythonPackage rec {
       # https://github.com/google/jaxopt/issues/592
       "test_solve_sparse"
 
+      # https://github.com/google/jaxopt/issues/593
+      # Makes the test suite crash
+      "test_dtype_consistency"
+
       # AssertionError: Not equal to tolerance rtol=1e-06, atol=1e-06
       # https://github.com/google/jaxopt/issues/618
       "test_binary_logit_log_likelihood"
 
       # AssertionError (flaky numerical tests)
       "test_logreg_with_intercept_manual_loop3"
-    ]
-    ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
-      # Flaky (AssertionError)
       "test_inv_hessian_product_pytree3"
-
-      # https://github.com/google/jaxopt/issues/593
-      # Makes the test suite crash
-      "test_dtype_consistency"
-      # AssertionError: Array(0.01411963, dtype=float32) not less than or equal to 0.01
       "test_multiclass_logreg6"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      # Fatal Python error: Aborted
-      "test_dtype_consistency"
-
-      # AssertionError (flaky numerical tests)
-      "test_inv_hessian_product_pytree3"
     ];
 
   meta = {
