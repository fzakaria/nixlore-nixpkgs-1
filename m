From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python3Packages.langchain-deepseek: init at 0.1.3"
Date: Tue, 06 May 2025 21:43:20 +0000
Message-ID: <404757.patch.ea3a08a9b3d8@nixpkgs.nixlore.dev>
In-Reply-To: <404757@nixpkgs.nixlore.dev>
References: <404757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404757/commits/ea3a08a9b3d834fa3c2b895de6090503df434a16
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-core/update.sh   |  1 -
 .../langchain-deepseek/default.nix            | 78 -------------------
 .../python-modules/langchain/default.nix      |  4 +-
 pkgs/top-level/python-packages.nix            |  2 -
 4 files changed, 2 insertions(+), 83 deletions(-)
 delete mode 100644 pkgs/development/python-modules/langchain-deepseek/default.nix

diff --git a/pkgs/development/python-modules/langchain-core/update.sh b/pkgs/development/python-modules/langchain-core/update.sh
index cae8ebaf4c79..0d295d19d536 100755
--- a/pkgs/development/python-modules/langchain-core/update.sh
+++ b/pkgs/development/python-modules/langchain-core/update.sh
@@ -10,7 +10,6 @@ declare -ar packages=(
     langchain-chroma
     langchain-community
     langchain-core
-    langchain-deepseek
     langchain-fireworks
     langchain-groq
     langchain-huggingface
diff --git a/pkgs/development/python-modules/langchain-deepseek/default.nix b/pkgs/development/python-modules/langchain-deepseek/default.nix
deleted file mode 100644
index 50b5b2ad6401..000000000000
--- a/pkgs/development/python-modules/langchain-deepseek/default.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  pdm-backend,
-  poetry-core,
-
-  # dependencies
-  langchain-core,
-  langchain-openai,
-
-  # testing
-  langchain-tests,
-  pytestCheckHook,
-  pytest-asyncio,
-  syrupy,
-
-  # passthru
-  nix-update-script,
-}:
-
-buildPythonPackage rec {
-  pname = "langchain-deepseek";
-  version = "0.1.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "langchain-ai";
-    repo = "langchain";
-    tag = "langchain-deepseek==${version}";
-    hash = "sha256-nkL8QO1H29sA6g61Hgt7QrRAfwD3t+0m5JEHyPx8B7Y=";
-  };
-
-  sourceRoot = "${src.name}/libs/partners/deepseek";
-
-  build-system = [
-    pdm-backend
-  ];
-
-  pythonRelaxDeps = [
-    # Each component release requests the exact latest core.
-    # That prevents us from updating individual components.
-    "langchain-core"
-  ];
-
-  dependencies = [
-    langchain-core
-    langchain-openai
-  ];
-
-  nativeCheckInputs = [
-    langchain-tests
-    pytestCheckHook
-    pytest-asyncio
-    syrupy
-  ];
-
-  pytestFlagsArray = [ "tests/unit_tests" ];
-
-  pythonImportsCheck = [ "langchain_deepseek" ];
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [
-      "--version-regex"
-      "langchain-deepseek==([0-9.]+)"
-    ];
-  };
-
-  meta = {
-    changelog = "https://github.com/langchain-ai/langchain/releases/tag/langchain-deepseek==${version}";
-    description = "Integration package connecting DeepSeek and LangChain";
-    homepage = "https://github.com/langchain-ai/langchain/tree/master/libs/partners/deepseek";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ sarahec ];
-  };
-}
diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index 35390e75df76..cb67f1450edd 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -42,14 +42,14 @@
 
 buildPythonPackage rec {
   pname = "langchain";
-  version = "0.3.25";
+  version = "0.3.24";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain==${version}";
-    hash = "sha256-AzH1rZFqEH8sovZZfJykvsEmCedEZWigQFHWHl6/PdE=";
+    hash = "sha256-Up/pH2TxLPiPO49oIa2ZlNeH3TyN9sZSlNsqOIRmlxc=";
   };
 
   sourceRoot = "${src.name}/libs/langchain";
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0eb34fc8f6f..80ea77a4f8bb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7536,8 +7536,6 @@ self: super: with self; {
 
   langchain-core = callPackage ../development/python-modules/langchain-core { };
 
-  langchain-deepseek = callPackage ../development/python-modules/langchain-deepseek { };
-
   langchain-fireworks = callPackage ../development/python-modules/langchain-fireworks { };
 
   langchain-groq = callPackage ../development/python-modules/langchain-groq { };
