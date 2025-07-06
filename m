From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] python313Packages.scikit-learn: skip tests that assert on specific warnings
Date: Sun, 06 Jul 2025 09:22:20 +0000
Message-ID: <422890.patch.b5fefecb74f4@nixpkgs.nixlore.dev>
In-Reply-To: <422890@nixpkgs.nixlore.dev>
References: <422890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422890/commits/b5fefecb74f47d028c44e500a7d9edfae1605b45
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Scipy update added more warnings, so these tests now fail.
Upstream has stopped using deprecated APIs, but it's not in a release yet.
---
 pkgs/development/python-modules/scikit-learn/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
index ac73ec1f4b9c..319d7c71e7f2 100644
--- a/pkgs/development/python-modules/scikit-learn/default.nix
+++ b/pkgs/development/python-modules/scikit-learn/default.nix
@@ -79,6 +79,12 @@ buildPythonPackage rec {
     [
       # Skip test_feature_importance_regression - does web fetch
       "test_feature_importance_regression"
+
+      # Fail due to new deprecation warnings in scipy
+      # FIXME: reenable when fixed upstream
+      "test_logistic_regression_path_convergence_fail"
+      "test_linalg_warning_with_newton_solver"
+      "test_newton_cholesky_fallback_to_lbfgs"
     ]
     ++ lib.optionals stdenv.hostPlatform.isAarch64 [
       # doesn't seem to produce correct results?
