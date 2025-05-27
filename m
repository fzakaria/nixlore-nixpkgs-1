From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/55] python3Packages.llm-openrouter: init at 0.4.1
Date: Tue, 27 May 2025 16:27:11 +0000
Message-ID: <411459.patch.31d4b6f6cd1f@nixpkgs.nixlore.dev>
In-Reply-To: <411459@nixpkgs.nixlore.dev>
References: <411459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411459/commits/31d4b6f6cd1f5d8434b7b70fc6054ac146e04687
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ll/llm/package.nix               |  5 +-
 .../python-modules/llm-openrouter/default.nix | 58 +++++++++++++++++++
 .../llm-openrouter/tests/llm-plugin.nix       | 22 +++++++
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 86 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/llm-openrouter/default.nix
 create mode 100644 pkgs/development/python-modules/llm-openrouter/tests/llm-plugin.nix

diff --git a/pkgs/by-name/ll/llm/package.nix b/pkgs/by-name/ll/llm/package.nix
index 6eb16f997dfc..19fb8dbf934c 100644
--- a/pkgs/by-name/ll/llm/package.nix
+++ b/pkgs/by-name/ll/llm/package.nix
@@ -12,6 +12,7 @@
   enable-llm-mistral ? false,
   enable-llm-ollama ? false,
   enable-llm-openai-plugin ? false,
+  enable-llm-openrouter ? false,
 }:
 
 let
@@ -29,6 +30,7 @@ let
     llm-mistral
     llm-ollama
     llm-openai-plugin
+    llm-openrouter
     ;
 in
 
@@ -46,6 +48,7 @@ toPythonApplication (
       ++ lib.optionals enable-llm-jq [ llm-jq ]
       ++ lib.optionals enable-llm-mistral [ llm-mistral ]
       ++ lib.optionals enable-llm-ollama [ llm-ollama ]
-      ++ lib.optionals enable-llm-openai-plugin [ llm-openai-plugin ];
+      ++ lib.optionals enable-llm-openai-plugin [ llm-openai-plugin ]
+      ++ lib.optionals enable-llm-openrouter [ llm-openrouter ];
   })
 )
diff --git a/pkgs/development/python-modules/llm-openrouter/default.nix b/pkgs/development/python-modules/llm-openrouter/default.nix
new file mode 100644
index 000000000000..bb6913547872
--- /dev/null
+++ b/pkgs/development/python-modules/llm-openrouter/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  callPackage,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  llm,
+  httpx,
+  openai,
+  pytestCheckHook,
+  inline-snapshot,
+  pytest-recording,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage rec {
+  pname = "openrouter";
+  version = "0.4.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "simonw";
+    repo = "llm-openrouter";
+    tag = version;
+    hash = "sha256-ojBkyXqEaqTcOv7mzTWL5Ihhb50zeVzeQZNA6DySuVg=";
+  };
+
+  build-system = [
+    setuptools
+    llm
+  ];
+
+  dependencies = [
+    httpx
+    openai
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    inline-snapshot
+    pytest-recording
+    writableTmpDirAsHomeHook
+  ];
+
+  pythonImportsCheck = [ "llm_openrouter" ];
+
+  passthru.tests = {
+    llm-plugin = callPackage ./tests/llm-plugin.nix { };
+  };
+
+  meta = {
+    description = "LLM plugin for models hosted by OpenRouter";
+    homepage = "https://github.com/simonw/llm-openrouter";
+    changelog = "https://github.com/simonw/llm-openrouter/releases/tag/${version}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ philiptaron ];
+  };
+}
diff --git a/pkgs/development/python-modules/llm-openrouter/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-openrouter/tests/llm-plugin.nix
new file mode 100644
index 000000000000..30e9fc6d5511
--- /dev/null
+++ b/pkgs/development/python-modules/llm-openrouter/tests/llm-plugin.nix
@@ -0,0 +1,22 @@
+{
+  runCommand,
+  python,
+  yq,
+}:
+let
+  venv = python.withPackages (ps: [
+    ps.llm
+    ps.llm-openrouter
+  ]);
+in
+runCommand "llm-openrouter-test-llm-plugin"
+  {
+    nativeBuildInputs = [
+      venv
+      yq
+    ];
+  }
+  ''
+    llm plugins | yq --exit-status 'any(.name == "llm-openrouter")'
+    touch "$out"
+  ''
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d55248fa3536..de9cd0b6d90e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8316,6 +8316,8 @@ self: super: with self; {
 
   llm-openai-plugin = callPackage ../development/python-modules/llm-openai-plugin { };
 
+  llm-openrouter = callPackage ../development/python-modules/llm-openrouter { };
+
   llmx = callPackage ../development/python-modules/llmx { };
 
   llvmlite = callPackage ../development/python-modules/llvmlite {
