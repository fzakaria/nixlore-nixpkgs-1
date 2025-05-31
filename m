From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] python313Packages.llama-index-instrumentation: init at 0.2.0
Date: Sat, 31 May 2025 08:52:06 +0000
Message-ID: <412620.patch.aa2428466ee3@nixpkgs.nixlore.dev>
In-Reply-To: <412620@nixpkgs.nixlore.dev>
References: <412620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412620/commits/aa2428466ee34d842d4aef72e5bec9511dad7763
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-index-instrumentation/default.nix   | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 42 insertions(+)
 create mode 100644 pkgs/development/python-modules/llama-index-instrumentation/default.nix

diff --git a/pkgs/development/python-modules/llama-index-instrumentation/default.nix b/pkgs/development/python-modules/llama-index-instrumentation/default.nix
new file mode 100644
index 000000000000..d521e38c2726
--- /dev/null
+++ b/pkgs/development/python-modules/llama-index-instrumentation/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  deprecated,
+  fetchPypi,
+  hatchling,
+  pydantic,
+}:
+
+buildPythonPackage rec {
+  pname = "llama-index-instrumentation";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "llama_index_instrumentation";
+    inherit version;
+    hash = "sha256-roMzUiSH4iozcykkqaCN+0VvVJk8XJfYNA2zxiC3bxM=";
+  };
+
+  pythonRelaxDeps = [ "pydantic" ];
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    deprecated
+    pydantic
+  ];
+
+  pythonImportsCheck = [ "llama_index_instrumentation" ];
+
+  meta = {
+    description = "Support for instrumentation in LlamaIndex applications";
+    homepage = "https://pypi.org/project/llama-index-instrumentation/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 84bcd5c4a20b..9c1343e9e387 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8323,6 +8323,10 @@ self: super: with self; {
     callPackage ../development/python-modules/llama-index-indices-managed-llama-cloud
       { };
 
+  llama-index-instrumentation =
+    callPackage ../development/python-modules/llama-index-instrumentation
+      { };
+
   llama-index-legacy = callPackage ../development/python-modules/llama-index-legacy { };
 
   llama-index-llms-ollama = callPackage ../development/python-modules/llama-index-llms-ollama { };
