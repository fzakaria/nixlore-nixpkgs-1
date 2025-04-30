From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.langchain-deepseek: init at 0.1.3
Date: Wed, 30 Apr 2025 18:36:21 +0000
Message-ID: <403123.patch.0cc42f8454aa@nixpkgs.nixlore.dev>
In-Reply-To: <403123@nixpkgs.nixlore.dev>
References: <403123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403123/commits/0cc42f8454aa210b270c0d0dc99fae7f3db5ce76
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

homepage: https://github.com/langchain-ai/langchain/tree/master/libs/partners/deepseek


changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-deepseek%3D%3D0.1.3
---
 .../langchain-deepseek/default.nix            | 79 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/python-modules/langchain-deepseek/default.nix

diff --git a/pkgs/development/python-modules/langchain-deepseek/default.nix b/pkgs/development/python-modules/langchain-deepseek/default.nix
new file mode 100644
index 000000000000..775bda9224e3
--- /dev/null
+++ b/pkgs/development/python-modules/langchain-deepseek/default.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  pdm-backend,
+  poetry-core,
+
+  # dependencies
+  langchain-core,
+  langchain-openai,
+
+  # testing
+  langchain-tests,
+  pytestCheckHook,
+  pytest-asyncio,
+  syrupy,
+
+  # passthru
+  nix-update-script,
+}:
+
+buildPythonPackage rec {
+  pname = "langchain-deepseek";
+  version = "0.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "langchain-ai";
+    repo = "langchain";
+    tag = "langchain-deepseek==${version}";
+    hash = "sha256-nkL8QO1H29sA6g61Hgt7QrRAfwD3t+0m5JEHyPx8B7Y=";
+  };
+
+  sourceRoot = "${src.name}/libs/partners/deepseek";
+
+  build-system = [
+    pdm-backend
+    poetry-core
+  ];
+
+  pythonRelaxDeps = [
+    # Each component release requests the exact latest core.
+    # That prevents us from updating individual components.
+    "langchain-core"
+  ];
+
+  dependencies = [
+    langchain-core
+    langchain-openai
+  ];
+
+  nativeCheckInputs = [
+    langchain-tests
+    pytestCheckHook
+    pytest-asyncio
+    syrupy
+  ];
+
+  pytestFlagsArray = [ "tests/unit_tests" ];
+
+  pythonImportsCheck = [ "langchain_deepseek" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "langchain-deepseek==([0-9.]+)"
+    ];
+  };
+
+  meta = {
+    changelog = "https://github.com/langchain-ai/langchain/releases/tag/langchain-deepseek==${version}";
+    description = "Integration package connecting DeepSeek and LangChain";
+    homepage = "https://github.com/langchain-ai/langchain/tree/master/libs/partners/deepseek";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sarahec ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 36c2db9e9a03..f2f59a1ee204 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7532,6 +7532,8 @@ self: super: with self; {
 
   langchain-core = callPackage ../development/python-modules/langchain-core { };
 
+  langchain-deepseek = callPackage ../development/python-modules/langchain-deepseek { };
+
   langchain-groq = callPackage ../development/python-modules/langchain-groq { };
 
   langchain-huggingface = callPackage ../development/python-modules/langchain-huggingface { };
