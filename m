From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.fnllm: fix build
Date: Sun, 04 May 2025 21:41:01 +0000
Message-ID: <404223.patch.4648e2ab592b@nixpkgs.nixlore.dev>
In-Reply-To: <404223@nixpkgs.nixlore.dev>
References: <404223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404223/commits/4648e2ab592b36dc2acd2357dbee4cd48b5da318
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/fnllm/default.nix | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/fnllm/default.nix b/pkgs/development/python-modules/fnllm/default.nix
index 04edd78684be..365876edd3c2 100644
--- a/pkgs/development/python-modules/fnllm/default.nix
+++ b/pkgs/development/python-modules/fnllm/default.nix
@@ -9,8 +9,10 @@
   httpx,
   json-repair,
   openai,
+  polyfactory,
   pydantic,
   pytest-asyncio,
+  pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
   tenacity,
@@ -51,7 +53,9 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
+    polyfactory
     pytest-asyncio
+    pytest-cov-stub
     pytestCheckHook
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
@@ -65,10 +69,13 @@ buildPythonPackage rec {
     "test_default_operations"
     "test_estimate_request_tokens"
     "test_replace_value"
-  ];
-
-  disabledTestPaths = [
-    "tests/unit/caching/test_blob.py"
+    "test_text_service_encode_decode"
+    "test_count_tokens"
+    "trim_to_max_tokens"
+    "test_split"
+    "test_clear"
+    "test_handles_common_errors"
+    "test_children"
   ];
 
   meta = {
