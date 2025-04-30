From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-fireworks: init at 0.3.0
Date: Wed, 30 Apr 2025 19:03:07 +0000
Message-ID: <403131.patch.804880c2431a@nixpkgs.nixlore.dev>
In-Reply-To: <403131@nixpkgs.nixlore.dev>
References: <403131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403131/commits/804880c2431a6e49b6c959b572362c315fd94881
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

homepage: https://github.com/langchain-ai/langchain/tree/master/libs/partners/fireworks

changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-fireworks%3D%3D0.3.0
---
 .../python-modules/langchain-core/update.sh   |  1 +
 .../langchain-fireworks/default.nix           | 79 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 82 insertions(+)
 create mode 100644 pkgs/development/python-modules/langchain-fireworks/default.nix

diff --git a/pkgs/development/python-modules/langchain-core/update.sh b/pkgs/development/python-modules/langchain-core/update.sh
index 5568df95e43b..a023b975c7d6 100755
--- a/pkgs/development/python-modules/langchain-core/update.sh
+++ b/pkgs/development/python-modules/langchain-core/update.sh
@@ -9,6 +9,7 @@ declare -ar packages=(
     langchain-chroma
     langchain-community
     langchain-core
+    langchain-fireworks
     langchain-groq
     langchain-huggingface
     langchain-mongodb
diff --git a/pkgs/development/python-modules/langchain-fireworks/default.nix b/pkgs/development/python-modules/langchain-fireworks/default.nix
new file mode 100644
index 000000000000..4e32c0473914
--- /dev/null
+++ b/pkgs/development/python-modules/langchain-fireworks/default.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+
+  # build-system
+  pdm-backend,
+
+  # dependencies
+  aiohttp,
+  fireworks-ai,
+  langchain-core,
+  openai,
+  pydantic,
+
+  # tests
+  langchain-tests,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "langchain-fireworks";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "langchain-ai";
+    repo = "langchain";
+    tag = "langchain-fireworks==${version}";
+    hash = "sha256-OZou323FAk2I4YuQV7sllbzDwFQWy/90FK3gIHnEBd0=";
+  };
+
+  sourceRoot = "${src.name}/libs/partners/fireworks";
+
+  build-system = [ pdm-backend ];
+
+  dependencies = [
+    aiohttp
+    fireworks-ai
+    langchain-core
+    openai
+    pydantic
+  ];
+
+  pythonRelaxDeps = [
+    # Each component release requests the exact latest core.
+    # That prevents us from updating individual components.
+    "langchain-core"
+  ];
+
+  nativeCheckInputs = [
+    langchain-tests
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [ "tests/unit_tests" ];
+
+  pythonImportsCheck = [ "langchain_fireworks" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "langchain-fireworks==([0-9.]+)"
+    ];
+  };
+
+  meta = {
+    changelog = "https://github.com/langchain-ai/langchain/releases/tag/langchain-fireworks==${version}";
+    description = "Build LangChain applications with Fireworks";
+    homepage = "https://github.com/langchain-ai/langchain/tree/master/libs/partners/fireworks";
+    license = lib.licenses.mit;
+    maintainers = [
+      lib.maintainers.sarahec
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 36c2db9e9a03..bc4aa57f1ab5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7532,6 +7532,8 @@ self: super: with self; {
 
   langchain-core = callPackage ../development/python-modules/langchain-core { };
 
+  langchain-fireworks = callPackage ../development/python-modules/langchain-fireworks { };
+
   langchain-groq = callPackage ../development/python-modules/langchain-groq { };
 
   langchain-huggingface = callPackage ../development/python-modules/langchain-huggingface { };
