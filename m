From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python312Packages.jaxopt: remove redundant disables
Date: Tue, 21 Jan 2025 03:58:18 +0000
Message-ID: <375428.patch.fec45dfe9768@nixpkgs.nixlore.dev>
In-Reply-To: <375428@nixpkgs.nixlore.dev>
References: <375428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/375428/commits/fec45dfe9768106c6d662ba9df04ba125d4e68e8
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jaxopt/default.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/pkgs/development/python-modules/jaxopt/default.nix b/pkgs/development/python-modules/jaxopt/default.nix
index dcabae9d459a..c3347f2dfbdd 100644
--- a/pkgs/development/python-modules/jaxopt/default.nix
+++ b/pkgs/development/python-modules/jaxopt/default.nix
@@ -84,11 +84,6 @@ buildPythonPackage rec {
       "test_logreg_with_intercept_manual_loop3"
     ]
     ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
-      # https://github.com/google/jaxopt/issues/577
-      "test_binary_logit_log_likelihood"
-      "test_solve_sparse"
-      "test_logreg_with_intercept_manual_loop3"
-
       # Flaky (AssertionError)
       "test_inv_hessian_product_pytree3"
 
@@ -103,8 +98,6 @@ buildPythonPackage rec {
       "test_dtype_consistency"
 
       # AssertionError (flaky numerical tests)
-      "test_logreg_with_intercept_manual_loop3"
-      "test_binary_logit_log_likelihood"
       "test_inv_hessian_product_pytree3"
     ];
 
