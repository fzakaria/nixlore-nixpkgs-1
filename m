From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llm-ollama: move to pythonPackages as it is not an application
Date: Wed, 08 Jan 2025 15:39:49 +0000
Message-ID: <372171.patch.c9672dbeb433@nixpkgs.nixlore.dev>
In-Reply-To: <372171@nixpkgs.nixlore.dev>
References: <372171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372171/commits/c9672dbeb433e0575a4998df94b645150fb477f7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llm-ollama/package.nix        | 54 ---------------
 .../python-modules/llm-ollama/default.nix     | 66 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 68 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/by-name/ll/llm-ollama/package.nix
 create mode 100644 pkgs/development/python-modules/llm-ollama/default.nix

diff --git a/pkgs/by-name/ll/llm-ollama/package.nix b/pkgs/by-name/ll/llm-ollama/package.nix
deleted file mode 100644
index 2ab3d8023509..000000000000
--- a/pkgs/by-name/ll/llm-ollama/package.nix
+++ /dev/null
@@ -1,54 +0,0 @@
-{
-  lib,
-  python3Packages,
-  fetchFromGitHub,
-}:
-
-python3Packages.buildPythonApplication rec {
-  pname = "llm-ollama";
-  version = "0.8.1";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "taketwo";
-    repo = "llm-ollama";
-    tag = version;
-    hash = "sha256-9AgHX2FJRXSKZOLt7JR/9Fg4i2HGNQY2vSsJa4+2BGQ=";
-  };
-
-  build-system = with python3Packages; [
-    setuptools
-    # Follows the reasoning from https://github.com/NixOS/nixpkgs/pull/327800#discussion_r1681586659 about including llm in build-system
-    llm
-  ];
-
-  dependencies = with python3Packages; [
-    click
-    ollama
-    pydantic
-  ];
-
-  nativeCheckInputs = [
-    python3Packages.pytestCheckHook
-  ];
-
-  # These tests try to access the filesystem and fail
-  disabledTests = [
-    "test_registered_model"
-    "test_registered_chat_models"
-    "test_registered_embedding_models"
-    "test_registered_models_when_ollama_is_down"
-  ];
-
-  pythonImportCheck = [
-    "llm_ollama"
-  ];
-
-  meta = {
-    description = "LLM plugin providing access to Ollama models using HTTP API";
-    homepage = "https://github.com/taketwo/llm-ollama";
-    changelog = "https://github.com/taketwo/llm-ollama/releases/tag/${version}";
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ erethon ];
-  };
-}
diff --git a/pkgs/development/python-modules/llm-ollama/default.nix b/pkgs/development/python-modules/llm-ollama/default.nix
new file mode 100644
index 000000000000..23760ce6f9d9
--- /dev/null
+++ b/pkgs/development/python-modules/llm-ollama/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+  llm,
+
+  # dependencies
+  click,
+  ollama,
+  pydantic,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "llm-ollama";
+  version = "0.8.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "taketwo";
+    repo = "llm-ollama";
+    tag = version;
+    hash = "sha256-9AgHX2FJRXSKZOLt7JR/9Fg4i2HGNQY2vSsJa4+2BGQ=";
+  };
+
+  build-system = [
+    setuptools
+    # Follows the reasoning from https://github.com/NixOS/nixpkgs/pull/327800#discussion_r1681586659 about including llm in build-system
+    llm
+  ];
+
+  dependencies = [
+    click
+    ollama
+    pydantic
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # These tests try to access the filesystem and fail
+  disabledTests = [
+    "test_registered_model"
+    "test_registered_chat_models"
+    "test_registered_embedding_models"
+    "test_registered_models_when_ollama_is_down"
+  ];
+
+  pythonImportCheck = [
+    "llm_ollama"
+  ];
+
+  meta = {
+    description = "LLM plugin providing access to Ollama models using HTTP API";
+    homepage = "https://github.com/taketwo/llm-ollama";
+    changelog = "https://github.com/taketwo/llm-ollama/releases/tag/${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ erethon ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 219366808473..93bc9bfecaa0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7621,6 +7621,8 @@ self: super: with self; {
 
   llm-gguf = callPackage ../development/python-modules/llm-gguf { };
 
+  llm-ollama = callPackage ../development/python-modules/llm-ollama { };
+
   llmx = callPackage ../development/python-modules/llmx { };
 
   llvmlite = callPackage ../development/python-modules/llvmlite {
