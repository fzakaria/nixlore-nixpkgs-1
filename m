From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.pyiceberg: fix on python 3.13
Date: Tue, 29 Apr 2025 21:33:05 +0000
Message-ID: <402917.patch.8b049280b18d@nixpkgs.nixlore.dev>
In-Reply-To: <402917@nixpkgs.nixlore.dev>
References: <402917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402917/commits/8b049280b18daf3005e5b72376e365ebf76a9a05
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/pyiceberg/default.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/development/python-modules/pyiceberg/default.nix b/pkgs/development/python-modules/pyiceberg/default.nix
index 9ba6f9232712..01b4af3523ba 100644
--- a/pkgs/development/python-modules/pyiceberg/default.nix
+++ b/pkgs/development/python-modules/pyiceberg/default.nix
@@ -51,6 +51,7 @@
   pytest-mock,
   pytest-timeout,
   requests-mock,
+  pythonAtLeast,
 }:
 
 buildPythonPackage rec {
@@ -183,6 +184,12 @@ buildPythonPackage rec {
     thrift
   ] ++ moto.optional-dependencies.server;
 
+  pytestFlagsArray = [
+    "-W"
+    # ResourceWarning: unclosed database in <sqlite3.Connection object at 0x7ffe7c6f4220>
+    "ignore::pytest.PytestUnraisableExceptionWarning"
+  ];
+
   disabledTestPaths = [
     # Several errors:
     # - FileNotFoundError: [Errno 2] No such file or directory: '/nix/store/...-python3.12-pyspark-3.5.3/lib/python3.12/site-packages/pyspark/./bin/spark-submit'
@@ -240,6 +247,11 @@ buildPythonPackage rec {
       # '/tmp/iceberg/warehouse/default.db/test_projection_partitions/metadata/00000-6c1c61a1-495f-45d3-903d-a2643431be91.metadata.json'
       "test_identity_transform_column_projection"
       "test_identity_transform_columns_projection"
+    ]
+    ++ lib.optionals (pythonAtLeast "3.13") [
+      # AssertionError:
+      # assert "Incompatible with StructProtocol: <class 'str'>" in "Unable to initialize struct: <class 'str'>"
+      "test_read_not_struct_type"
     ];
 
   __darwinAllowLocalNetworking = true;
