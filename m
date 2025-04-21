From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.dbt-bigquery: cleanup & relax google-cloud-storage dependency
Date: Mon, 21 Apr 2025 13:11:24 +0000
Message-ID: <400528.patch.321262155769@nixpkgs.nixlore.dev>
In-Reply-To: <400528@nixpkgs.nixlore.dev>
References: <400528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400528/commits/321262155769a62fa8dc6f6b3c357223ec163b65
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dbt-bigquery/default.nix   | 30 +++++++++++--------
 1 file changed, 18 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-bigquery/default.nix b/pkgs/development/python-modules/dbt-bigquery/default.nix
index c5ae4e4ef2e8..311c22b7e478 100644
--- a/pkgs/development/python-modules/dbt-bigquery/default.nix
+++ b/pkgs/development/python-modules/dbt-bigquery/default.nix
@@ -1,17 +1,22 @@
 {
   lib,
-  agate,
   buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  agate,
   dbt-adapters,
   dbt-common,
   dbt-core,
-  fetchFromGitHub,
   google-cloud-bigquery,
   google-cloud-dataproc,
   google-cloud-storage,
+
+  # tests
   pytestCheckHook,
-  pythonOlder,
-  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -19,8 +24,6 @@ buildPythonPackage rec {
   version = "1.9.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "dbt-labs";
     repo = "dbt-bigquery";
@@ -28,7 +31,10 @@ buildPythonPackage rec {
     hash = "sha256-YZA8lcUGoq5jMNS1GlbBd036X2F3khsZWr5Pv65zpPI=";
   };
 
-  pythonRelaxDeps = [ "agate" ];
+  pythonRelaxDeps = [
+    "agate"
+    "google-cloud-storage"
+  ];
 
   build-system = [
     setuptools
@@ -36,12 +42,12 @@ buildPythonPackage rec {
 
   dependencies = [
     agate
-    dbt-common
     dbt-adapters
+    dbt-common
     dbt-core
     google-cloud-bigquery
-    google-cloud-storage
     google-cloud-dataproc
+    google-cloud-storage
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
@@ -50,11 +56,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "dbt.adapters.bigquery" ];
 
-  meta = with lib; {
+  meta = {
     description = "Plugin enabling dbt to operate on a BigQuery database";
     homepage = "https://github.com/dbt-labs/dbt-bigquery";
     changelog = "https://github.com/dbt-labs/dbt-bigquery/blob/${version}/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ tjni ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ tjni ];
   };
 }
