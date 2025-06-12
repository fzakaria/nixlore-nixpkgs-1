From: "Stefan" <stefan@eu90h.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python-modules.langchain-google-genai: init at 2.1.5
Date: Thu, 12 Jun 2025 03:20:15 +0000
Message-ID: <416029.patch.af9937b22486@nixpkgs.nixlore.dev>
In-Reply-To: <416029@nixpkgs.nixlore.dev>
References: <416029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416029/commits/af9937b224867c2c94182ed9bb63fedaee5430f9
X-GitHub-Login: eu90h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../langchain-google-genai/default.nix        | 89 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 91 insertions(+)
 create mode 100644 pkgs/development/python-modules/langchain-google-genai/default.nix

diff --git a/pkgs/development/python-modules/langchain-google-genai/default.nix b/pkgs/development/python-modules/langchain-google-genai/default.nix
new file mode 100644
index 000000000000..0bb29afa3d52
--- /dev/null
+++ b/pkgs/development/python-modules/langchain-google-genai/default.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  poetry-core,
+
+  # dependencies
+  filetype,
+  google-api-core,
+  google-auth,
+  google-generativeai,
+  langchain-core,
+  pydantic,
+
+  # tests
+  freezegun,
+  langchain-tests,
+  numpy,
+  pytest-asyncio,
+  pytest-mock,
+  pytestCheckHook,
+  syrupy,
+
+  # passthru
+  gitUpdater,
+}:
+
+buildPythonPackage rec {
+  pname = "langchain-google-genai";
+  version = "2.1.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "langchain-ai";
+    repo = "langchain-google";
+    tag = "libs/genai/v${version}";
+    hash = "sha256-NCy4PHUSChsMVSebshDRGsg/koY7S4+mvI+GlIqW4q4=";
+  };
+
+  sourceRoot = "${src.name}/libs/genai";
+
+  build-system = [ poetry-core ];
+
+  pythonRelaxDeps = [
+    # Each component release requests the exact latest core.
+    # That prevents us from updating individual components.
+    "langchain-core"
+  ];
+
+  dependencies = [
+    filetype
+    google-api-core
+    google-auth
+    google-generativeai
+    langchain-core
+    pydantic
+  ];
+
+  nativeCheckInputs = [
+    freezegun
+    langchain-tests
+    numpy
+    pytest-asyncio
+    pytest-mock
+    pytestCheckHook
+    syrupy
+  ];
+
+  pytestFlagsArray = [ "tests/unit_tests" ];
+
+  pythonImportsCheck = [ "langchain_google_genai" ];
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "libs/genai/v";
+  };
+
+  meta = {
+    changelog = "https://github.com/langchain-ai/langchain-google/releases/tag/${src.tag}";
+    description = "LangChain integrations for Google Gemini";
+    homepage = "https://github.com/langchain-ai/langchain-google/tree/main/libs/genai";
+    license = lib.licenses.mit;
+    maintainers = [
+      lib.maintainers.eu90h
+      lib.maintainers.sarahec
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 35539f3ee485..834e5bf7af12 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7699,6 +7699,8 @@ self: super: with self; {
 
   langchain-fireworks = callPackage ../development/python-modules/langchain-fireworks { };
 
+  langchain-google-genai = callPackage ../development/python-modules/langchain-google-genai { };
+
   langchain-groq = callPackage ../development/python-modules/langchain-groq { };
 
   langchain-huggingface = callPackage ../development/python-modules/langchain-huggingface { };
