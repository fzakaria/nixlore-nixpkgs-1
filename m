From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cvxopt: fix version
Date: Tue, 01 Apr 2025 16:40:43 +0000
Message-ID: <395223.patch.a566710f1c40@nixpkgs.nixlore.dev>
In-Reply-To: <395223@nixpkgs.nixlore.dev>
References: <395223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395223/commits/a566710f1c408254c95793d54fbb07636da1b7a6
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without setuptools-scm being present, and without
SETUPTOOLS_SCM_PRETEND_VERSION being set, this ends up as 0.0.0.
---
 pkgs/development/python-modules/cvxopt/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/cvxopt/default.nix b/pkgs/development/python-modules/cvxopt/default.nix
index 7b4b0c564ef6..1e79a8eebb1f 100644
--- a/pkgs/development/python-modules/cvxopt/default.nix
+++ b/pkgs/development/python-modules/cvxopt/default.nix
@@ -5,6 +5,7 @@
   isPyPy,
   blas,
   lapack,
+  setuptools-scm,
   suitesparse,
   unittestCheckHook,
   glpk ? null,
@@ -34,6 +35,8 @@ buildPythonPackage rec {
     lapack
   ];
 
+  build-system = [ setuptools-scm ];
+
   # similar to Gsl, glpk, fftw there is also a dsdp interface
   # but dsdp is not yet packaged in nixpkgs
   env =
@@ -43,6 +46,7 @@ buildPythonPackage rec {
       CVXOPT_BUILD_DSDP = "0";
       CVXOPT_SUITESPARSE_LIB_DIR = "${lib.getLib suitesparse}/lib";
       CVXOPT_SUITESPARSE_INC_DIR = "${lib.getDev suitesparse}/include";
+      SETUPTOOLS_SCM_PRETEND_VERSION = version;
     }
     // lib.optionalAttrs withGsl {
       CVXOPT_BUILD_GSL = "1";
