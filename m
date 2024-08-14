From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python312Packages.langchain-core: 0.2.21 -> 0.2.33
Date: Wed, 14 Aug 2024 22:07:10 +0000
Message-ID: <334715.patch.9813b1c29df8@nixpkgs.nixlore.dev>
In-Reply-To: <334715@nixpkgs.nixlore.dev>
References: <334715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334715/commits/9813b1c29df8330e6122a12b1988ac6f143d3da1
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/langchain-ai/langchain/compare/refs/tags/langchain-core==0.2.21...langchain-core==0.2.33

Changelog:
https://github.com/langchain-ai/langchain/releases/tag/v0.2.33
---
 .../python-modules/langchain-core/default.nix | 34 ++++++++++++-------
 1 file changed, 22 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix
index 8e32b2f3f6d7..737fbb47d4b5 100644
--- a/pkgs/development/python-modules/langchain-core/default.nix
+++ b/pkgs/development/python-modules/langchain-core/default.nix
@@ -25,7 +25,7 @@
 
 buildPythonPackage rec {
   pname = "langchain-core";
-  version = "0.2.21";
+  version = "0.2.33";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -34,7 +34,7 @@ buildPythonPackage rec {
     owner = "langchain-ai";
     repo = "langchain";
     rev = "refs/tags/langchain-core==${version}";
-    hash = "sha256-8qEN03iimGLnhg6TdpPal+MXBZJ/QHJKwjxRF96abBw=";
+    hash = "sha256-vM3FY9E8PeC8LHP4QCTM1ggFynI+PscF7pv7CMaSZlU=";
   };
 
   sourceRoot = "${src.name}/libs/core";
@@ -52,11 +52,14 @@ buildPythonPackage rec {
     jsonpatch
     langsmith
     packaging
-    pydantic
     pyyaml
     tenacity
   ];
 
+  optional-dependencies = {
+    pydantic = [ pydantic ];
+  };
+
   pythonImportsCheck = [ "langchain_core" ];
 
   nativeCheckInputs = [
@@ -86,15 +89,22 @@ buildPythonPackage rec {
     '';
   };
 
-  disabledTests = [
-    # flaky, sometimes fail to strip uuid from AIMessageChunk before comparing to test value
-    "test_map_stream"
-  ]
-  ++ lib.optionals stdenv.isDarwin [
-    # Langchain-core the following tests due to the test comparing execution time with magic values.
-    "test_queue_for_streaming_via_sync_call"
-    "test_same_event_loop"
-  ];
+  disabledTests =
+    [
+      # flaky, sometimes fail to strip uuid from AIMessageChunk before comparing to test value
+      "test_map_stream"
+      # Compares with machine-specific timings
+      "test_rate_limit_invoke"
+      "test_rate_limit_stream"
+    ]
+    ++ lib.optionals stdenv.isDarwin [
+      # Langchain-core the following tests due to the test comparing execution time with magic values.
+      "test_queue_for_streaming_via_sync_call"
+      "test_same_event_loop"
+      # Comparisons with magic numbers
+      "test_rate_limit_ainvoke"
+      "test_rate_limit_astream"
+    ];
 
   meta = {
     description = "Building applications with LLMs through composability";
