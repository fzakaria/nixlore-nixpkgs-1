From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/99] python313Packages.aws-secretsmanager-caching: migrate to pytest-cov-stub
Date: Mon, 02 Jun 2025 04:02:29 +0000
Message-ID: <413119.patch.7efa78f7e75c@nixpkgs.nixlore.dev>
In-Reply-To: <413119@nixpkgs.nixlore.dev>
References: <413119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/413119/commits/7efa78f7e75c4699e7b221145ae03669542ab9b5
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aws-secretsmanager-caching/default.nix         | 11 +++++------
 .../remove-coverage-tests.patch                    | 14 --------------
 2 files changed, 5 insertions(+), 20 deletions(-)
 delete mode 100644 pkgs/development/python-modules/aws-secretsmanager-caching/remove-coverage-tests.patch

diff --git a/pkgs/development/python-modules/aws-secretsmanager-caching/default.nix b/pkgs/development/python-modules/aws-secretsmanager-caching/default.nix
index daf6adf4f00c..f8df8da92d19 100644
--- a/pkgs/development/python-modules/aws-secretsmanager-caching/default.nix
+++ b/pkgs/development/python-modules/aws-secretsmanager-caching/default.nix
@@ -3,6 +3,7 @@
   botocore,
   buildPythonPackage,
   fetchPypi,
+  pytest-cov-stub,
   pytestCheckHook,
   pythonAtLeast,
   pythonOlder,
@@ -23,11 +24,6 @@ buildPythonPackage rec {
     hash = "sha256-9tbsnUPg2+T21d6982tMtpHRWpZ7NYsldfXZGXSmwP8=";
   };
 
-  patches = [
-    # Remove coverage tests from the pytest invocation in setup.cfg.
-    ./remove-coverage-tests.patch
-  ];
-
   postPatch = ''
     substituteInPlace setup.py \
       --replace-fail "'pytest-runner'," ""
@@ -40,7 +36,10 @@ buildPythonPackage rec {
     setuptools # Needs pkg_resources at runtime.
   ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    pytest-cov-stub
+    pytestCheckHook
+  ];
 
   disabledTestPaths = [
     # Integration tests require networking.
diff --git a/pkgs/development/python-modules/aws-secretsmanager-caching/remove-coverage-tests.patch b/pkgs/development/python-modules/aws-secretsmanager-caching/remove-coverage-tests.patch
deleted file mode 100644
index 57af75dcb4fa..000000000000
--- a/pkgs/development/python-modules/aws-secretsmanager-caching/remove-coverage-tests.patch
+++ /dev/null
@@ -1,14 +0,0 @@
-diff --git a/setup.cfg b/setup.cfg
-index 5aa81b2..0c02ded 100644
---- a/setup.cfg
-+++ b/setup.cfg
-@@ -3,9 +3,6 @@ xfail_strict = true
- addopts = 
- 	--verbose
- 	--doctest-modules
--	--cov aws_secretsmanager_caching
--	--cov-fail-under 90
--	--cov-report term-missing
- 	--ignore doc/
- 
- [aliases]
