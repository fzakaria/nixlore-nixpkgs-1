From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] python313Packages.snowflake-connector-python: 3.14.0 -> 3.15.0
Date: Sat, 17 May 2025 22:56:49 +0000
Message-ID: <408185.patch.94b14d60139e@nixpkgs.nixlore.dev>
In-Reply-To: <408185@nixpkgs.nixlore.dev>
References: <408185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408185/commits/94b14d60139e0eb2752495b87274448884b73d0e
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/snowflakedb/snowflake-connector-python/blob/v3.15.0/DESCRIPTION.md
---
 .../snowflake-connector-python/default.nix            | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/snowflake-connector-python/default.nix b/pkgs/development/python-modules/snowflake-connector-python/default.nix
index bb904c170db2..2bcb2cc5f969 100644
--- a/pkgs/development/python-modules/snowflake-connector-python/default.nix
+++ b/pkgs/development/python-modules/snowflake-connector-python/default.nix
@@ -2,6 +2,8 @@
   lib,
   asn1crypto,
   buildPythonPackage,
+  boto3,
+  botocore,
   certifi,
   cffi,
   charset-normalizer,
@@ -30,7 +32,7 @@
 
 buildPythonPackage rec {
   pname = "snowflake-connector-python";
-  version = "3.14.0";
+  version = "3.15.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -39,7 +41,7 @@ buildPythonPackage rec {
     owner = "snowflakedb";
     repo = "snowflake-connector-python";
     tag = "v${version}";
-    hash = "sha256-r3g+eVVyK9t5qpAGvimapuWilAh3eHJEFUw8VBwtKw8=";
+    hash = "sha256-Dz5jxmbBfWThmd7H0MIO5+DfnjpDw9ADHg5Sc7P+DYs=";
   };
 
   build-system = [
@@ -49,6 +51,8 @@ buildPythonPackage rec {
 
   dependencies = [
     asn1crypto
+    boto3
+    botocore
     certifi
     cffi
     charset-normalizer
@@ -100,6 +104,9 @@ buildPythonPackage rec {
     "test/unit/test_ocsp.py"
     "test/unit/test_retry_network.py"
     "test/unit/test_s3_util.py"
+    # AssertionError: /build/source/.wiremock/wiremock-standalone.jar does not exist
+    "test/unit/test_programmatic_access_token.py"
+    "test/unit/test_oauth_token.py"
   ];
 
   disabledTests = [
