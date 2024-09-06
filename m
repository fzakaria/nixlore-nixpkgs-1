From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python312Packages.langgraph: 0.2.4 -> 0.2.19
Date: Fri, 06 Sep 2024 11:02:22 +0000
Message-ID: <340049.patch.9535187fd1c7@nixpkgs.nixlore.dev>
In-Reply-To: <340049@nixpkgs.nixlore.dev>
References: <340049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340049/commits/9535187fd1c79744ab028dee190d4ec2de392042
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/langchain-ai/langgraph/compare/refs/tags/0.2.4...0.2.19

Changelog: https://github.com/langchain-ai/langgraph/releases/tag/0.2.19
---
 .../python-modules/langgraph/default.nix      | 34 +++++++++++++------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph/default.nix b/pkgs/development/python-modules/langgraph/default.nix
index 712e90a602c1..cb442e8919f4 100644
--- a/pkgs/development/python-modules/langgraph/default.nix
+++ b/pkgs/development/python-modules/langgraph/default.nix
@@ -1,43 +1,48 @@
 {
   lib,
   buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  langchain-core,
+  langgraph-checkpoint,
+
+  # tests
   aiosqlite,
   dataclasses-json,
-  fetchFromGitHub,
   grandalf,
   httpx,
-  langchain-core,
-  langgraph-sdk,
-  langgraph-checkpoint,
   langgraph-checkpoint-postgres,
   langgraph-checkpoint-sqlite,
-  psycopg,
   langsmith,
-  poetry-core,
+  psycopg,
   pydantic,
   pytest-asyncio,
   pytest-mock,
   pytest-repeat,
   pytest-xdist,
   pytestCheckHook,
-  pythonOlder,
   syrupy,
   postgresql,
   postgresqlTestHook,
+
+  # passthru
+  langgraph-sdk,
 }:
 
 buildPythonPackage rec {
   pname = "langgraph";
-  version = "0.2.4";
+  version = "0.2.19";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     rev = "refs/tags/${version}";
-    hash = "sha256-jUBaWXrHCXAph8EGEJnH7lbKIyjQ8oPt4eDMyIkbURo=";
+    hash = "sha256-qJIZAHftIKyWK0A/MjilalmmB8b8E7JtLnFn156hE08=";
   };
 
   postgresqlTestSetupPost = ''
@@ -65,6 +70,7 @@ buildPythonPackage rec {
     langgraph-checkpoint-sqlite
     langsmith
     psycopg
+    psycopg.pool
     pydantic
     pytest-asyncio
     pytest-mock
@@ -93,6 +99,12 @@ buildPythonPackage rec {
     "test_remove_message_via_state_update"
   ];
 
+  disabledTestPaths = [
+    # psycopg.errors.InsufficientPrivilege: permission denied to create database
+    "tests/test_pregel_async.py"
+    "tests/test_pregel.py"
+  ];
+
   passthru = {
     updateScript = langgraph-sdk.updateScript;
   };
