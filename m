From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python312Packages.ibis-framework: re-order inputs
Date: Fri, 28 Mar 2025 17:00:23 +0000
Message-ID: <394048.patch.572f6b51b84a@nixpkgs.nixlore.dev>
In-Reply-To: <394048@nixpkgs.nixlore.dev>
References: <394048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/394048/commits/572f6b51b84aca0a1c50171c86fe4299923c0cba
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ibis-framework/default.nix | 95 ++++++++++++-------
 1 file changed, 60 insertions(+), 35 deletions(-)

diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
index 38047d77638d..bb8dc934d2b9 100644
--- a/pkgs/development/python-modules/ibis-framework/default.nix
+++ b/pkgs/development/python-modules/ibis-framework/default.nix
@@ -1,39 +1,28 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
   pythonOlder,
-  pytestCheckHook,
+  fetchFromGitHub,
+  fetchpatch,
+
+  # build-system
+  poetry-core,
+  poetry-dynamic-versioning,
+
+  # dependencies
   atpublic,
+  parsy,
+  python-dateutil,
+  pytz,
+  sqlglot,
+  toolz,
+  typing-extensions,
+
+  # tests
+  pytestCheckHook,
   black,
-  clickhouse-connect,
-  datafusion,
-  db-dtypes,
-  duckdb,
-  fetchpatch,
   filelock,
-  geopandas,
-  google-cloud-bigquery,
-  google-cloud-bigquery-storage,
-  graphviz,
   hypothesis,
-  numpy,
-  oracledb,
-  packaging,
-  pandas,
-  parsy,
-  pins,
-  poetry-core,
-  poetry-dynamic-versioning,
-  polars,
-  psycopg2,
-  pyarrow,
-  pyarrow-hotfix,
-  pydata-google-auth,
-  pydruid,
-  pymysql,
-  pyodbc,
-  pyspark,
   pytest-benchmark,
   pytest-httpserver,
   pytest-mock,
@@ -41,17 +30,53 @@
   pytest-snapshot,
   pytest-timeout,
   pytest-xdist,
-  python-dateutil,
-  pytz,
-  regex,
+
+  # optional-dependencies
+  # - bigquery
+  db-dtypes,
+  google-cloud-bigquery,
+  google-cloud-bigquery-storage,
+  pyarrow,
+  pyarrow-hotfix,
+  pydata-google-auth,
+  numpy,
+  pandas,
   rich,
+  # - clickhouse
+  clickhouse-connect,
+  # - datafusion
+  datafusion,
+  # - druid
+  pydruid,
+  # - duckdb
+  duckdb,
+  packaging,
+  # - flink
+  # - geospatial
+  geopandas,
   shapely,
+  # - mssql
+  pyodbc,
+  # - mysql
+  pymysql,
+  # - oracle
+  oracledb,
+  # - polars
+  polars,
+  # - postgres
+  psycopg2,
+  # - pyspark
+  pyspark,
+  # - snowflake
   snowflake-connector-python,
-  sqlglot,
-  sqlite,
-  toolz,
+  # sqlite
+  regex,
+  # - trino
   trino-python-client,
-  typing-extensions,
+  # - visualization
+  graphviz,
+  # examples
+  pins,
 }:
 let
   testBackends = [
