From: "Reno Dakota" <170618376+paparodeo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.duckdb-engine: disable tests that require snapshottest
Date: Sun, 21 Jul 2024 23:31:27 +0000
Message-ID: <329016.patch.86b8a872158b@nixpkgs.nixlore.dev>
In-Reply-To: <329016@nixpkgs.nixlore.dev>
References: <329016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/329016/commits/86b8a872158b3b1015cf307637a2923e7fa1c222
X-GitHub-Login: paparodeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

snapshottest requires fastdiff which requires wasmer which is broken on
python 3.12
---
 .../python-modules/duckdb-engine/default.nix          | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/duckdb-engine/default.nix b/pkgs/development/python-modules/duckdb-engine/default.nix
index 3c195638a8e0..eeafbbd1cd42 100644
--- a/pkgs/development/python-modules/duckdb-engine/default.nix
+++ b/pkgs/development/python-modules/duckdb-engine/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
+  pythonAtLeast,
   pythonOlder,
   duckdb,
   hypothesis,
@@ -45,8 +46,11 @@ buildPythonPackage rec {
     hypothesis
     pandas
     pytest-remotedata
-    snapshottest
     typing-extensions
+  ] ++ lib.optionals (pythonOlder "3.12") [
+    # requires wasmer which is broken for python 3.12
+    # https://github.com/wasmerio/wasmer-python/issues/778
+    snapshottest
   ];
 
   pytestFlagsArray = [
@@ -54,6 +58,11 @@ buildPythonPackage rec {
     "'not remote_data'"
   ];
 
+  disabledTestPaths = lib.optionals (pythonAtLeast "3.12") [
+    # requires snapshottest
+    "duckdb_engine/tests/test_datatypes.py"
+  ];
+
   pythonImportsCheck = [ "duckdb_engine" ];
 
   meta = with lib; {
