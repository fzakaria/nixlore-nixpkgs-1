From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3.pkgs.duckdb-engine: disable tests that are incompatible with duckdb 1.1.1
Date: Wed, 11 Sep 2024 09:47:44 +0000
Message-ID: <341169.patch.1ee444ada4db@nixpkgs.nixlore.dev>
In-Reply-To: <341169@nixpkgs.nixlore.dev>
References: <341169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341169/commits/1ee444ada4db7b0cfa5106a5f07ab19f4d3f3600
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/duckdb-engine/default.nix           | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/python-modules/duckdb-engine/default.nix b/pkgs/development/python-modules/duckdb-engine/default.nix
index 1a560f24f770..cf5b3ed3568d 100644
--- a/pkgs/development/python-modules/duckdb-engine/default.nix
+++ b/pkgs/development/python-modules/duckdb-engine/default.nix
@@ -5,6 +5,7 @@
   pytestCheckHook,
   pythonAtLeast,
   pythonOlder,
+  python,
   duckdb,
   hypothesis,
   pandas,
@@ -63,6 +64,15 @@ buildPythonPackage rec {
     "duckdb_engine/tests/test_datatypes.py"
   ];
 
+  disabledTests = [
+    # incompatible with duckdb 1.1.1
+    "test_with_cache"
+  ] ++ lib.optionals (python.pythonVersion == "3.11") [
+    # incompatible with duckdb 1.1.1
+    "test_all_types_reflection"
+    "test_nested_types"
+  ];
+
   pythonImportsCheck = [ "duckdb_engine" ];
 
   meta = with lib; {
