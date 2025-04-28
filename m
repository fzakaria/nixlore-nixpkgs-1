From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python312Packages.sqlframe: init at 3.31.2
Date: Mon, 28 Apr 2025 12:54:58 +0000
Message-ID: <402533.patch.b1a2691333f6@nixpkgs.nixlore.dev>
In-Reply-To: <402533@nixpkgs.nixlore.dev>
References: <402533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402533/commits/b1a2691333f669354d4686f60161d838aa066340
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sqlframe/default.nix       | 79 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/python-modules/sqlframe/default.nix

diff --git a/pkgs/development/python-modules/sqlframe/default.nix b/pkgs/development/python-modules/sqlframe/default.nix
new file mode 100644
index 000000000000..b09674bbe8ac
--- /dev/null
+++ b/pkgs/development/python-modules/sqlframe/default.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools-scm,
+
+  # dependencies
+  prettytable,
+  sqlglot,
+  typing-extensions,
+
+  # tests
+  databricks-sql-connector,
+  duckdb,
+  findspark,
+  google-cloud-bigquery,
+  pyspark,
+  pytest-postgresql,
+  pytest-xdist,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "sqlframe";
+  version = "3.31.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "eakmanrq";
+    repo = "sqlframe";
+    tag = "v${version}";
+    hash = "sha256-X7KZSbq9KKUE4lXZIHj++koJmjWYI1sMhA6LfClr9pU=";
+  };
+
+  build-system = [
+    setuptools-scm
+  ];
+
+  dependencies = [
+    prettytable
+    sqlglot
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "sqlframe" ];
+
+  nativeCheckInputs = [
+    databricks-sql-connector
+    duckdb
+    findspark
+    google-cloud-bigquery
+    pyspark
+    pytest-postgresql
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Requires google-cloud credentials
+    # google.auth.exceptions.DefaultCredentialsErro
+    "test_activate_bigquery_default_dataset"
+  ];
+
+  disabledTestPaths = [
+    # duckdb.duckdb.CatalogException: Catalog Error: Table Function with name "dsdgen" is not in the catalog, but it exists in the tpcds extension.
+    # "tests/integration/test_int_dataframe.py"
+    "tests/integration/"
+  ];
+
+  meta = {
+    description = "Turning PySpark Into a Universal DataFrame API";
+    homepage = "https://github.com/eakmanrq/sqlframe";
+    changelog = "https://github.com/eakmanrq/sqlframe/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5613aef78020..7a32edf17fe0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16485,6 +16485,8 @@ self: super: with self; {
 
   sqlfmt = callPackage ../development/python-modules/sqlfmt { };
 
+  sqlframe = callPackage ../development/python-modules/sqlframe { };
+
   sqlglot = callPackage ../development/python-modules/sqlglot { };
 
   sqlite-anyio = callPackage ../development/python-modules/sqlite-anyio { };
