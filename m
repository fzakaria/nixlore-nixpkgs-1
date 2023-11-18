From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.gremlinpython: 3.6.4 -> 3.7.0
Date: Sat, 18 Nov 2023 13:36:37 +0000
Message-ID: <268309.patch.dc107839a9bc@nixpkgs.nixlore.dev>
In-Reply-To: <268309@nixpkgs.nixlore.dev>
References: <268309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268309/commits/dc107839a9bc2ce37c91bcb444d2bed4525571eb
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gremlinpython/default.nix  | 28 +++++++++++++++----
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/gremlinpython/default.nix b/pkgs/development/python-modules/gremlinpython/default.nix
index 49401b44532a..eb6ce4242b75 100644
--- a/pkgs/development/python-modules/gremlinpython/default.nix
+++ b/pkgs/development/python-modules/gremlinpython/default.nix
@@ -4,19 +4,21 @@
 , aenum
 , aiohttp
 , importlib-metadata
+, setuptools
 , isodate
 , nest-asyncio
 , pytestCheckHook
 , pythonOlder
 , mock
 , pyhamcrest
+, pyyaml
 , radish-bdd
 }:
 
 buildPythonPackage rec {
   pname = "gremlinpython";
-  version = "3.6.4";
-  format = "setuptools";
+  version = "3.7.0";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
@@ -24,7 +26,7 @@ buildPythonPackage rec {
     owner = "apache";
     repo = "tinkerpop";
     rev = "refs/tags/${version}";
-    hash = "sha256-SQ+LcHeHDB1Hd5wXGDJBZmBG4KEZ3NsV4+4X9WgPb9E=";
+    hash = "sha256-Uc9vpiHgUq1DOVpW//i4F6DO5lmlAXhZxwmtOaUvx3E=";
   };
 
   sourceRoot = "${src.name}/gremlin-python/src/main/python";
@@ -40,6 +42,7 @@ buildPythonPackage rec {
   # setup-requires requirements
   nativeBuildInputs = [
     importlib-metadata
+    setuptools
   ];
 
   propagatedBuildInputs = [
@@ -53,13 +56,13 @@ buildPythonPackage rec {
     pytestCheckHook
     mock
     pyhamcrest
+    pyyaml
     radish-bdd
   ];
 
   # disable custom pytest report generation
   preCheck = ''
     substituteInPlace setup.cfg --replace 'addopts' '#addopts'
-    export TEST_TRANSACTIONS='false'
   '';
 
   # many tests expect a running tinkerpop server
@@ -67,12 +70,25 @@ buildPythonPackage rec {
     "tests/driver/test_client.py"
     "tests/driver/test_driver_remote_connection.py"
     "tests/driver/test_driver_remote_connection_threaded.py"
+    "tests/driver/test_web_socket_client_behavior.py"
     "tests/process/test_dsl.py"
     "tests/structure/io/test_functionalityio.py"
   ];
-  pytestFlagsArray = [
+  pytestFlagsArray = let
+    # more tests that expect a running tinkerpop server
+    transactionTests = [
+      "test_transaction_commit"
+      "test_transaction_rollback"
+      "test_transaction_no_begin"
+      "test_multi_commit_transaction"
+      "test_multi_rollback_transaction"
+      "test_multi_commit_and_rollback"
+      "test_transaction_close_tx"
+      "test_transaction_close_tx_from_parent"
+    ];
+  in [
     # disabledTests doesn't quite allow us to be precise enough for this
-    "-k 'not (TestFunctionalGraphSONIO and (test_timestamp or test_datetime or test_uuid))'"
+    "-k 'not ((TestFunctionalGraphSONIO and (test_timestamp or test_datetime or test_uuid)) or ${lib.concatStringsSep " or " transactionTests})'"
   ];
 
   meta = with lib; {
