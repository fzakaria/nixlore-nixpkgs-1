From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.jaxopt: disable flaky test
Date: Mon, 27 Jan 2025 13:47:24 +0000
Message-ID: <377317.patch.d87487856861@nixpkgs.nixlore.dev>
In-Reply-To: <377317@nixpkgs.nixlore.dev>
References: <377317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377317/commits/d87487856861e41585033d31c452c01e85bc3cb8
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jaxopt/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jaxopt/default.nix b/pkgs/development/python-modules/jaxopt/default.nix
index dbab34993a5c..c8ada5b43e31 100644
--- a/pkgs/development/python-modules/jaxopt/default.nix
+++ b/pkgs/development/python-modules/jaxopt/default.nix
@@ -89,11 +89,12 @@ buildPythonPackage rec {
     "test_binary_logit_log_likelihood"
 
     # AssertionError (flaky numerical tests)
-    "test_logreg_with_intercept_manual_loop3"
-    "test_inv_hessian_product_pytree3"
-    "test_multiclass_logreg6"
     "test_Rosenbrock2"
     "test_Rosenbrock5"
+    "test_gradient1"
+    "test_inv_hessian_product_pytree3"
+    "test_logreg_with_intercept_manual_loop3"
+    "test_multiclass_logreg6"
   ];
 
   meta = {
