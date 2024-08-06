From: "Romeo Valentin" <romeov@stanford.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mlflow: change `propagatedBuildInputs` to `dependencies`
Date: Tue, 06 Aug 2024 21:28:41 +0000
Message-ID: <332832.patch.7fc546302262@nixpkgs.nixlore.dev>
In-Reply-To: <332832@nixpkgs.nixlore.dev>
References: <332832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332832/commits/7fc5463022628c858215bd82b51b673cdb11c60c
X-GitHub-Login: RomeoV
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We also re-add `setuptools` to `build-system`, as requested in
https://github.com/NixOS/nixpkgs/pull/330747#discussion_r1705482717.

Also change `propagatedBuildInputs` to `dependencies` in the dependent
`mlflow-server` package.
---
 pkgs/development/python-modules/mlflow/default.nix | 6 ++++--
 pkgs/servers/mlflow-server/default.nix             | 2 +-
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/mlflow/default.nix b/pkgs/development/python-modules/mlflow/default.nix
index 35490069b5ec..f5a083365e59 100644
--- a/pkgs/development/python-modules/mlflow/default.nix
+++ b/pkgs/development/python-modules/mlflow/default.nix
@@ -51,6 +51,8 @@ buildPythonPackage rec {
     hash = "sha256-KSyuS4NXSgyyIxF+IkyqZ5iTMHivAjNxnCthK+pkVhc=";
   };
 
+  build-system = [ setuptools ];
+
   # Remove currently broken dependency `shap`, a model explainability package.
   # This seems quite unprincipled especially with tests not being enabled,
   # but not mlflow has a 'skinny' install option which does not require `shap`.
@@ -61,7 +63,7 @@ buildPythonPackage rec {
     "pyarrow"
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     alembic
     cachetools
     click
@@ -92,7 +94,7 @@ buildPythonPackage rec {
     requests
     scikit-learn
     scipy
-    setuptools
+    setuptools # https://github.com/mlflow/mlflow/issues/11330
     #shap
     simplejson
     sqlalchemy
diff --git a/pkgs/servers/mlflow-server/default.nix b/pkgs/servers/mlflow-server/default.nix
index 6916b3b65547..dd25b9b50ce3 100644
--- a/pkgs/servers/mlflow-server/default.nix
+++ b/pkgs/servers/mlflow-server/default.nix
@@ -6,7 +6,7 @@ in
 py.toPythonApplication
   (py.mlflow.overridePythonAttrs(old: rec {
 
-    propagatedBuildInputs = old.propagatedBuildInputs ++ [
+    dependencies = old.dependencies ++ [
       py.boto3
       py.mysqlclient
     ];
