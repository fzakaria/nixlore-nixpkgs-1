From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python312Packages.aiobotocore: 2.18.0 -> 2.19.0
Date: Sat, 15 Feb 2025 02:21:06 +0000
Message-ID: <382202.patch.0b161bcd9ed5@nixpkgs.nixlore.dev>
In-Reply-To: <382202@nixpkgs.nixlore.dev>
References: <382202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382202/commits/0b161bcd9ed574e16e7fe3e5e5a81d996c8a4c0a
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aio-libs/aiobotocore/compare/refs/tags/2.18.0...2.19.0

Changelog: https://github.com/aio-libs/aiobotocore/releases/tag/2.19.0
---
 .../python-modules/aiobotocore/default.nix    | 72 +++++++++----------
 1 file changed, 32 insertions(+), 40 deletions(-)

diff --git a/pkgs/development/python-modules/aiobotocore/default.nix b/pkgs/development/python-modules/aiobotocore/default.nix
index 99c5e9320398..75cbc510ccf0 100644
--- a/pkgs/development/python-modules/aiobotocore/default.nix
+++ b/pkgs/development/python-modules/aiobotocore/default.nix
@@ -1,27 +1,30 @@
 {
   lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
   aiohttp,
   aioitertools,
   botocore,
-  buildPythonPackage,
+  python-dateutil,
+  jmespath,
+  multidict,
+  urllib3,
+  wrapt,
   dill,
-  fetchFromGitHub,
-  flask,
-  flask-cors,
-  awscli,
   moto,
+  pytest-asyncio,
+  time-machine,
+  werkzeug,
+  awscli,
   boto3,
   setuptools,
-  pytest-asyncio,
   pytestCheckHook,
-  pythonAtLeast,
-  pythonOlder,
-  wrapt,
 }:
 
 buildPythonPackage rec {
   pname = "aiobotocore";
-  version = "2.18.0";
+  version = "2.19.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -30,19 +33,25 @@ buildPythonPackage rec {
     owner = "aio-libs";
     repo = "aiobotocore";
     tag = version;
-    hash = "sha256-4S0CZtk5k+xke2WVwYrNyvP2up32xrOcdKNP72kO6zQ=";
+    hash = "sha256-8wtWIkGja4zb2OoYALH9hTR6i90sIjIjYWTUulfYIYA=";
   };
 
   # Relax version constraints: aiobotocore works with newer botocore versions
   # the pinning used to match some `extras_require` we're not using.
   pythonRelaxDeps = [ "botocore" ];
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+  ];
 
   dependencies = [
     aiohttp
     aioitertools
     botocore
+    python-dateutil
+    jmespath
+    multidict
+    urllib3
     wrapt
   ];
 
@@ -53,57 +62,40 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     dill
-    flask
-    flask-cors
     moto
     pytest-asyncio
+    time-machine
+    werkzeug
     pytestCheckHook
-  ];
+  ] ++ moto.optional-dependencies.server;
 
   pythonImportsCheck = [ "aiobotocore" ];
 
   disabledTestPaths = [
-    # Tests require network access
-    "tests/python3.8/"
+    # Test requires network access
+    "tests/test_version.py"
+    # Test not compatible with latest moto
+    "tests/boto_tests/unit/test_eventstream.py"
+    "tests/python3.8/test_eventstreams.py"
     "tests/test_basic_s3.py"
     "tests/test_batch.py"
     "tests/test_dynamodb.py"
     "tests/test_ec2.py"
-    "tests/test_eventstreams.py"
     "tests/test_lambda.py"
     "tests/test_monitor.py"
-    "tests/test_mturk.py"
     "tests/test_patches.py"
     "tests/test_sns.py"
     "tests/test_sqs.py"
-    "tests/test_version.py"
     "tests/test_waiter.py"
-    # moto compat issues
-    "tests/boto_tests/unit/test_signers.py"
   ];
 
-  disabledTests =
-    [
-      "test_get_credential"
-      "test_load_sso_credentials_without_cache"
-      "test_load_sso_credentials"
-      "test_required_config_not_set"
-      "test_sso_cred_fetcher_raises_helpful_message_on_unauthorized_exception"
-      "test_sso_credential_fetcher_can_fetch_credentials"
-    ]
-    ++ lib.optionals (pythonAtLeast "3.12.") [
-      # AttributeError: 'called_with' is not a valid assertion. Use a spec for the mock if 'called_with' is meant to be an attribute.
-      "test_max_rate_updated_on_success_response"
-      "test_max_rate_cant_exceed_20_percent_max"
-    ];
-
   __darwinAllowLocalNetworking = true;
 
-  meta = with lib; {
+  meta = {
     description = "Python client for amazon services";
     homepage = "https://github.com/aio-libs/aiobotocore";
     changelog = "https://github.com/aio-libs/aiobotocore/releases/tag/${src.tag}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ teh ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ teh ];
   };
 }
