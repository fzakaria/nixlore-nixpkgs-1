From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/23] python313Packages.llama-index-workflows: init at 1.0.1
Date: Sat, 31 May 2025 08:52:07 +0000
Message-ID: <412620.patch.3addb08d1614@nixpkgs.nixlore.dev>
In-Reply-To: <412620@nixpkgs.nixlore.dev>
References: <412620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412620/commits/3addb08d161420925d25369f8bbea8582b066ef9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

An event-driven, async-first, step-based way to control the
execution flow of AI applications like Agents
---
 .../llama-index-workflows/default.nix         | 40 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/llama-index-workflows/default.nix

diff --git a/pkgs/development/python-modules/llama-index-workflows/default.nix b/pkgs/development/python-modules/llama-index-workflows/default.nix
new file mode 100644
index 000000000000..78d738d83a71
--- /dev/null
+++ b/pkgs/development/python-modules/llama-index-workflows/default.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildPythonPackage,
+  eval-type-backport,
+  fetchPypi,
+  hatchling,
+  llama-index-instrumentation,
+  pydantic,
+}:
+
+buildPythonPackage rec {
+  pname = "llama-index-workflows";
+  version = "1.0.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "llama_index_workflows";
+    inherit version;
+    hash = "sha256-B6aM9YBA1GmvjQX1YhdBiuZARVfwJUv/IqdIGYeBjj8=";
+  };
+
+  pythonRelaxDeps = [ "pydantic" ];
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    eval-type-backport
+    llama-index-instrumentation
+    pydantic
+  ];
+
+  pythonImportsCheck = [ "workflows" ];
+
+  meta = {
+    description = "An event-driven, async-first, step-based way to control the execution flow of AI applications like Agents";
+    homepage = "https://pypi.org/project/llama-index-workflows/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9c1343e9e387..8bf8b075bc19 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8389,6 +8389,8 @@ self: super: with self; {
     callPackage ../development/python-modules/llama-index-vector-stores-qdrant
       { };
 
+  llama-index-workflows = callPackage ../development/python-modules/llama-index-workflows { };
+
   llama-parse = callPackage ../development/python-modules/llama-parse { };
 
   llamaindex-py-client = callPackage ../development/python-modules/llamaindex-py-client { };
