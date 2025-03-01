From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python312Packages.langgraph: 0.2.70 -> 0.3.2
Date: Sat, 01 Mar 2025 21:48:17 +0000
Message-ID: <386226.patch.1b2a6f81f009@nixpkgs.nixlore.dev>
In-Reply-To: <386226@nixpkgs.nixlore.dev>
References: <386226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386226/commits/1b2a6f81f0093791bb2b38443be468b993f2eb01
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langgraph/default.nix      | 73 +++++++++++++++++--
 1 file changed, 68 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph/default.nix b/pkgs/development/python-modules/langgraph/default.nix
index c2a4326df3d2..7b6eca4f8834 100644
--- a/pkgs/development/python-modules/langgraph/default.nix
+++ b/pkgs/development/python-modules/langgraph/default.nix
@@ -22,6 +22,7 @@
   langgraph-checkpoint-sqlite,
   langsmith,
   psycopg,
+  psycopg-pool,
   pydantic,
   pytest-asyncio,
   pytest-mock,
@@ -32,17 +33,75 @@
   postgresql,
   postgresqlTestHook,
 }:
+let
+  # langgraph-prebuilt isn't meant to be a standalone package but is bundled into langgraph at build time.
+  # It exists so the langgraph team can iterate on it without having to rebuild langgraph.
+  langgraph-prebuilt = buildPythonPackage rec {
+    pname = "langgraph-prebuilt";
+    version = "0.1.1";
+    pyproject = true;
+
+    src = fetchFromGitHub {
+      owner = "langchain-ai";
+      repo = "langgraph";
+      tag = "prebuilt==${version}";
+      hash = "sha256-Kyyr4BSrUReC6jBp4LItuS/JNSzGK5IUaPl7UaLse78=";
+    };
+
+    sourceRoot = "${src.name}/libs/prebuilt";
+
+    build-system = [ poetry-core ];
+
+    dependencies = [
+      langchain-core
+      langgraph-checkpoint
+    ];
+
+    skipPythonImportsCheck = true; # This will be packaged with langgraph
+
+    # postgresql doesn't play nicely with the darwin sandbox:
+    # FATAL:  could not create shared memory segment: Operation not permitted
+    doCheck = !stdenv.hostPlatform.isDarwin;
+
+    nativeCheckInputs = [
+      pytestCheckHook
+      postgresql
+      postgresqlTestHook
+    ];
+
+    checkInputs = [
+      langgraph-checkpoint
+      langgraph-checkpoint-postgres
+      langgraph-checkpoint-sqlite
+      psycopg
+      psycopg-pool
+      pytest-asyncio
+      pytest-mock
+    ];
+
+    preCheck = ''
+      export PYTHONPATH=${src}/libs/langgraph:$PYTHONPATH
+    '';
+
+    pytestFlagsArray = [
+      "-W"
+      "ignore::pytest.PytestDeprecationWarning"
+      "-W"
+      "ignore::DeprecationWarning"
+    ];
 
+  };
+in
 buildPythonPackage rec {
   pname = "langgraph";
-  version = "0.2.70";
+  version = "0.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     tag = "${version}";
-    hash = "sha256-Vz2ZoikEZuMvt3j9tvBIcXCwWSrCV8MI7x9PIHodl8Y=";
+    hash = "sha256-EawVIzG+db2k6/tQyUHCF6SzlO77QTXsYRUm3XpLu/c=";
   };
 
   postgresqlTestSetupPost = ''
@@ -57,6 +116,7 @@ buildPythonPackage rec {
   dependencies = [
     langchain-core
     langgraph-checkpoint
+    langgraph-prebuilt
     langgraph-sdk
   ];
 
@@ -67,6 +127,12 @@ buildPythonPackage rec {
   doCheck = !stdenv.hostPlatform.isDarwin;
 
   nativeCheckInputs = [
+    pytestCheckHook
+    postgresql
+    postgresqlTestHook
+  ];
+
+  checkInputs = [
     aiosqlite
     dataclasses-json
     grandalf
@@ -82,10 +148,7 @@ buildPythonPackage rec {
     pytest-mock
     pytest-repeat
     pytest-xdist
-    pytestCheckHook
     syrupy
-    postgresql
-    postgresqlTestHook
   ];
 
   disabledTests = [
