From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.sqlalchemy-utils: 0.41.2 -> 0.42.2
Date: Fri, 09 Aug 2024 19:27:16 +0000
Message-ID: <333516.patch.76e8425f6316@nixpkgs.nixlore.dev>
In-Reply-To: <333516@nixpkgs.nixlore.dev>
References: <333516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333516/commits/76e8425f63167802d57b9492b70a8da7c4f1e638
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kvesteri/sqlalchemy-utils/compare/refs/tags/0.41.2...0.42.2

Changelog: https://github.com/kvesteri/sqlalchemy-utils/releases/tag/0.42.2
---
 .../sqlalchemy-utils/default.nix              | 79 ++++++++++---------
 1 file changed, 40 insertions(+), 39 deletions(-)

diff --git a/pkgs/development/python-modules/sqlalchemy-utils/default.nix b/pkgs/development/python-modules/sqlalchemy-utils/default.nix
index e4865cd091af..c59d9581b398 100644
--- a/pkgs/development/python-modules/sqlalchemy-utils/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-utils/default.nix
@@ -1,55 +1,52 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  pythonOlder,
-
-  # runtime
-  importlib-metadata,
-  sqlalchemy,
-
-  # optionals
-  babel,
   arrow,
-  pendulum,
-  #, intervals
-  phonenumbers,
-  passlib,
+  babel,
   colour,
-  python-dateutil,
-  furl,
   cryptography,
-
-  # tests
-  pytestCheckHook,
-  pygments,
-  jinja2,
   docutils,
+  fetchFromGitHub,
   flexmock,
+  furl,
+  # intervals,
+  jinja2,
+  passlib,
+  pendulum,
+  pg8000,
+  phonenumbers,
   psycopg2,
   psycopg2cffi,
-  pg8000,
-  pytz,
-  backports-zoneinfo,
+  pygments,
   pymysql,
   pyodbc,
-
+  pytestCheckHook,
+  python-dateutil,
+  pythonOlder,
+  pytz,
+  setuptools,
+  sqlalchemy,
 }:
 
 buildPythonPackage rec {
   pname = "sqlalchemy-utils";
-  version = "0.41.2";
-  format = "setuptools";
+  version = "0.42.2";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit version;
-    pname = "SQLAlchemy-Utils";
-    hash = "sha256-vFmcjDszGeU85sXDxHESC9Ml0AcftvOKEOkk49B7mZA=";
+  disabled = pythonOlder "3.10";
+
+  src = fetchFromGitHub {
+    owner = "kvesteri";
+    repo = "sqlalchemy-utils";
+    rev = "refs/tags/${version}";
+    hash = "sha256-jC8onlCiuzpMlJ3EzpzCnQ128xpkLzrZEuGWQv7pvVE=";
   };
 
   patches = [ ./skip-database-tests.patch ];
 
-  propagatedBuildInputs = [ sqlalchemy ] ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
+  build-system = [ setuptools ];
+
+  propagatedBuildInputs = [ sqlalchemy ];
 
   passthru.optional-dependencies = {
     babel = [ babel ];
@@ -82,20 +79,24 @@ buildPythonPackage rec {
     ++ lib.optionals (pythonOlder "3.12") [
       # requires distutils, which were removed in 3.12
       psycopg2cffi
-    ]
-    ++ lib.optionals (pythonOlder "3.9") [ backports-zoneinfo ];
+    ];
+
+  disabledTests = [
+    "test_create_database_twice"
+    "test_create_and_drop"
+  ];
 
   pytestFlagsArray = [
-    "--deselect tests/functions/test_database.py::TestDatabasePostgresCreateDatabaseCloseConnection::test_create_database_twice"
-    "--deselect tests/functions/test_database.py::TestDatabasePostgresPg8000::test_create_and_drop"
-    "--deselect tests/functions/test_database.py::TestDatabasePostgresPsycoPG2CFFI::test_create_and_drop"
-    "--deselect tests/functions/test_database.py::TestDatabasePostgresPsycoPG3::test_create_and_drop"
+    "-W"
+    "ignore::DeprecationWarning"
   ];
 
+  pythonImportsCheck = [ "sqlalchemy_utils" ];
+
   meta = with lib; {
-    changelog = "https://github.com/kvesteri/sqlalchemy-utils/releases/tag/${version}";
-    homepage = "https://github.com/kvesteri/sqlalchemy-utils";
     description = "Various utility functions and datatypes for SQLAlchemy";
+    homepage = "https://github.com/kvesteri/sqlalchemy-utils";
+    changelog = "https://github.com/kvesteri/sqlalchemy-utils/releases/tag/${version}";
     license = licenses.bsd3;
     maintainers = with maintainers; [ eadwu ];
   };
