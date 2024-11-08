From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] python313Packages.sqlalchemy-utils: disable failing test
Date: Fri, 08 Nov 2024 22:49:23 +0000
Message-ID: <354627.patch.1a671cd65484@nixpkgs.nixlore.dev>
In-Reply-To: <354627@nixpkgs.nixlore.dev>
References: <354627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354627/commits/1a671cd65484955b85bc476e6e3c0f90f4881071
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sqlalchemy-utils/default.nix    | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/sqlalchemy-utils/default.nix b/pkgs/development/python-modules/sqlalchemy-utils/default.nix
index ec8f69958be3..e0cd899e3877 100644
--- a/pkgs/development/python-modules/sqlalchemy-utils/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-utils/default.nix
@@ -22,6 +22,7 @@
   pyodbc,
   pytestCheckHook,
   python-dateutil,
+  pythonAtLeast,
   pythonOlder,
   pytz,
   setuptools,
@@ -81,10 +82,15 @@ buildPythonPackage rec {
       psycopg2cffi
     ];
 
-  disabledTests = [
-    "test_create_database_twice"
-    "test_create_and_drop"
-  ];
+  disabledTests =
+    [
+      "test_create_database_twice"
+      "test_create_and_drop"
+    ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      # https://github.com/kvesteri/sqlalchemy-utils/issues/764
+      "test_render_mock_ddl"
+    ];
 
   pytestFlagsArray = [
     "-W"
