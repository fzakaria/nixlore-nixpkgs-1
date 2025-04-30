From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.langchain-xai: init at 0.2.3
Date: Wed, 30 Apr 2025 18:36:24 +0000
Message-ID: <403123.patch.8ddfe4a71503@nixpkgs.nixlore.dev>
In-Reply-To: <403123@nixpkgs.nixlore.dev>
References: <403123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403123/commits/8ddfe4a71503858d81d6a1affdd07816dddde456
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

homepage: https://github.com/langchain-ai/langchain/tree/master/libs/partners/xai

changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-xai%3D%3D0.2.3
---
 .../python-modules/langchain-xai/default.nix  | 79 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/python-modules/langchain-xai/default.nix

diff --git a/pkgs/development/python-modules/langchain-xai/default.nix b/pkgs/development/python-modules/langchain-xai/default.nix
new file mode 100644
index 000000000000..08f9c99dc773
--- /dev/null
+++ b/pkgs/development/python-modules/langchain-xai/default.nix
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
+  langchain-core,
+  langchain-openai,
+  requests,
+
+  # tests
+  langchain-tests,
+  pytest-asyncio,
+  pytest-mock,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "langchain-xai";
+  version = "0.2.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "langchain-ai";
+    repo = "langchain";
+    tag = "langchain-xai==${version}";
+    hash = "sha256-9pSwEHqh+WkHsjn7JNsyEy+U67ekTqAdHMAvAFanR8w=";
+  };
+
+  sourceRoot = "${src.name}/libs/partners/xai";
+
+  build-system = [ pdm-backend ];
+
+  dependencies = [
+    aiohttp
+    langchain-core
+    langchain-openai
+    requests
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
+    pytest-mock
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [ "tests/unit_tests" ];
+
+  pythonImportsCheck = [ "langchain_xai" ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "langchain-xai==([0-9.]+)"
+    ];
+  };
+
+  meta = {
+    changelog = "https://github.com/langchain-ai/langchain-xai/releases/tag/langchain-xai==${version}";
+    description = "Build LangChain applications with X AI";
+    homepage = "https://github.com/langchain-ai/langchain/tree/master/libs/partners/xai";
+    license = lib.licenses.mit;
+    maintainers = [
+      lib.maintainers.sarahec
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 87ebf9f508ff..6035f79a3255 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7552,6 +7552,8 @@ self: super: with self; {
 
   langchain-text-splitters = callPackage ../development/python-modules/langchain-text-splitters { };
 
+  langchain-xai = callPackage ../development/python-modules/langchain-xai { };
+
   langcodes = callPackage ../development/python-modules/langcodes { };
 
   langdetect = callPackage ../development/python-modules/langdetect { };
