From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/55] python3Packages.llm: introduce mkPluginTest and use it
Date: Tue, 27 May 2025 16:27:21 +0000
Message-ID: <411459.patch.794f8c04b063@nixpkgs.nixlore.dev>
In-Reply-To: <411459@nixpkgs.nixlore.dev>
References: <411459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411459/commits/794f8c04b063b49a49118800112e63d9e4d35327
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since there's no fixpoint function support for `buildPythonPackage` yet,
each of the llm modules imports itself for its tests. Works!
---
 .../python-modules/llm-anthropic/default.nix  |  7 +++--
 .../llm-anthropic/tests/llm-plugin.nix        | 22 ---------------
 .../python-modules/llm-cmd/default.nix        |  6 ++---
 .../llm-cmd/tests/llm-plugin.nix              | 22 ---------------
 .../python-modules/llm-command-r/default.nix  |  6 ++---
 .../llm-command-r/tests/llm-plugin.nix        | 22 ---------------
 .../python-modules/llm-deepseek/default.nix   |  7 ++---
 .../llm-deepseek/tests/llm-plugin.nix         | 22 ---------------
 .../llm-fragments-github/default.nix          |  6 ++---
 .../llm-fragments-github/tests/llm-plugin.nix | 22 ---------------
 .../llm-fragments-pypi/default.nix            |  6 ++---
 .../llm-fragments-pypi/tests/llm-plugin.nix   | 22 ---------------
 .../python-modules/llm-gemini/default.nix     |  6 ++---
 .../llm-gemini/tests/llm-plugin.nix           | 22 ---------------
 .../python-modules/llm-gguf/default.nix       |  6 ++---
 .../llm-gguf/tests/llm-plugin.nix             | 22 ---------------
 .../python-modules/llm-grok/default.nix       |  6 ++---
 .../llm-grok/tests/llm-plugin.nix             | 22 ---------------
 .../python-modules/llm-groq/default.nix       |  6 ++---
 .../llm-groq/tests/llm-plugin.nix             | 22 ---------------
 .../llm-hacker-news/default.nix               |  6 ++---
 .../llm-hacker-news/tests/llm-plugin.nix      | 22 ---------------
 .../python-modules/llm-jq/default.nix         |  7 ++---
 .../llm-jq/tests/llm-plugin.nix               | 23 ----------------
 .../python-modules/llm-mistral/default.nix    |  6 ++---
 .../llm-mistral/tests/llm-plugin.nix          | 22 ---------------
 .../python-modules/llm-ollama/default.nix     |  6 ++---
 .../llm-ollama/tests/llm-plugin.nix           | 24 -----------------
 .../llm-openai-plugin/default.nix             |  6 ++---
 .../llm-openai-plugin/tests/llm-plugin.nix    | 22 ---------------
 .../python-modules/llm-openrouter/default.nix |  8 +++---
 .../llm-openrouter/tests/llm-plugin.nix       | 22 ---------------
 .../llm-sentence-transformers/default.nix     |  6 ++---
 .../tests/llm-plugin.nix                      | 22 ---------------
 .../llm-templates-fabric/default.nix          |  7 +++--
 .../llm-templates-fabric/tests/llm-plugin.nix | 22 ---------------
 .../llm-templates-github/default.nix          |  7 +++--
 .../llm-templates-github/tests/llm-plugin.nix | 22 ---------------
 .../python-modules/llm-venice/default.nix     |  6 ++---
 .../llm-venice/tests/llm-plugin.nix           | 22 ---------------
 .../llm-video-frames/default.nix              |  7 +++--
 .../llm-video-frames/tests/llm-plugin.nix     | 22 ---------------
 .../python-modules/llm/default.nix            |  4 +++
 .../python-modules/llm/mk-plugin-test.nix     | 27 +++++++++++++++++++
 44 files changed, 78 insertions(+), 552 deletions(-)
 delete mode 100644 pkgs/development/python-modules/llm-anthropic/tests/llm-plugin.nix
 delete mode 100644 pkgs/development/python-modules/llm-cmd/tests/llm-plugin.nix
 delete mode 100644 pkgs/development/python-modules/llm-command-r/tests/llm-plugin.nix
 delete mode 100644 pkgs/development/python-modules/llm-deepseek/tests/llm-plugin.nix
 delete mode 100644 pkgs/development/python-modules/llm-fragments-github/tests/llm-plugin.nix
 delete mode 100644 pkgs/development/python-modules/llm-fragments-pypi/tests/llm-plugin.nix
 delete mode 100644 pkgs/development/python-modules/llm-gemini/tests/llm-plugin.nix
 delete mode 100644 pkgs/development/python-modules/llm-gguf/tests/llm-plugin.nix
 delete mode 100644 pkgs/development/python-modules/llm-grok/tests/llm-plugin.nix
 delete mode 100644 pkgs/development/python-modules/llm-groq/tests/llm-plugin.nix
 delete mode 100644 pkgs/development/python-modules/llm-hacker-news/tests/llm-plugin.nix
 delete mode 100644 pkgs/development/python-modules/llm-jq/tests/llm-plugin.nix
 delete mode 100644 pkgs/development/python-modules/llm-mistral/tests/llm-plugin.nix
 delete mode 100644 pkgs/development/python-modules/llm-ollama/tests/llm-plugin.nix
 delete mode 100644 pkgs/development/python-modules/llm-openai-plugin/tests/llm-plugin.nix
 delete mode 100644 pkgs/development/python-modules/llm-openrouter/tests/llm-plugin.nix
 delete mode 100644 pkgs/development/python-modules/llm-sentence-transformers/tests/llm-plugin.nix
 delete mode 100644 pkgs/development/python-modules/llm-templates-fabric/tests/llm-plugin.nix
 delete mode 100644 pkgs/development/python-modules/llm-templates-github/tests/llm-plugin.nix
 delete mode 100644 pkgs/development/python-modules/llm-venice/tests/llm-plugin.nix
 delete mode 100644 pkgs/development/python-modules/llm-video-frames/tests/llm-plugin.nix
 create mode 100644 pkgs/development/python-modules/llm/mk-plugin-test.nix

diff --git a/pkgs/development/python-modules/llm-anthropic/default.nix b/pkgs/development/python-modules/llm-anthropic/default.nix
index a7377833ff54..6418ddc8c2cf 100644
--- a/pkgs/development/python-modules/llm-anthropic/default.nix
+++ b/pkgs/development/python-modules/llm-anthropic/default.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
   llm,
+  llm-anthropic,
   anthropic,
   pytestCheckHook,
   pytest-asyncio,
@@ -28,6 +28,7 @@ buildPythonPackage rec {
     setuptools
     llm
   ];
+
   dependencies = [ anthropic ];
 
   nativeCheckInputs = [
@@ -39,9 +40,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "llm_anthropic" ];
 
-  passthru.tests = {
-    llm-plugin = callPackage ./tests/llm-plugin.nix { };
-  };
+  passthru.tests = llm.mkPluginTest llm-anthropic;
 
   meta = {
     description = "LLM access to models by Anthropic, including the Claude series";
diff --git a/pkgs/development/python-modules/llm-anthropic/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-anthropic/tests/llm-plugin.nix
deleted file mode 100644
index a57802a8ad08..000000000000
--- a/pkgs/development/python-modules/llm-anthropic/tests/llm-plugin.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  runCommand,
-  python,
-  yq,
-}:
-let
-  venv = python.withPackages (ps: [
-    ps.llm
-    ps.llm-anthropic
-  ]);
-in
-runCommand "llm-anthropic-test-llm-plugin"
-  {
-    nativeBuildInputs = [
-      venv
-      yq
-    ];
-  }
-  ''
-    llm plugins | yq --exit-status 'any(.name == "llm-anthropic")'
-    touch "$out"
-  ''
diff --git a/pkgs/development/python-modules/llm-cmd/default.nix b/pkgs/development/python-modules/llm-cmd/default.nix
index 9fca11cad544..e883cb87ecbc 100644
--- a/pkgs/development/python-modules/llm-cmd/default.nix
+++ b/pkgs/development/python-modules/llm-cmd/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
   # build-system
@@ -11,6 +10,7 @@
   pygments,
   # tests
   pytestCheckHook,
+  llm-cmd,
 }:
 
 buildPythonPackage rec {
@@ -46,9 +46,7 @@ buildPythonPackage rec {
     "llm_cmd"
   ];
 
-  passthru.tests = {
-    llm-plugin = callPackage ./tests/llm-plugin.nix { };
-  };
+  passthru.tests = llm.mkPluginTest llm-cmd;
 
   meta = {
     description = "Use LLM to generate and execute commands in your shell";
diff --git a/pkgs/development/python-modules/llm-cmd/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-cmd/tests/llm-plugin.nix
deleted file mode 100644
index 1707195abbc7..000000000000
--- a/pkgs/development/python-modules/llm-cmd/tests/llm-plugin.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  runCommand,
-  python,
-  yq,
-}:
-let
-  venv = python.withPackages (ps: [
-    ps.llm
-    ps.llm-cmd
-  ]);
-in
-runCommand "llm-cmd-test-llm-plugin"
-  {
-    nativeBuildInputs = [
-      venv
-      yq
-    ];
-  }
-  ''
-    llm plugins | yq --exit-status 'any(.name == "llm-cmd")'
-    touch "$out"
-  ''
diff --git a/pkgs/development/python-modules/llm-command-r/default.nix b/pkgs/development/python-modules/llm-command-r/default.nix
index c6d894cfc39b..af96a7e8d057 100644
--- a/pkgs/development/python-modules/llm-command-r/default.nix
+++ b/pkgs/development/python-modules/llm-command-r/default.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
   llm,
+  llm-command-r,
   cohere,
   pytestCheckHook,
   pytest-recording,
@@ -38,9 +38,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "llm_command_r" ];
 
-  passthru.tests = {
-    llm-plugin = callPackage ./tests/llm-plugin.nix { };
-  };
+  passthru.tests = llm.mkPluginTest llm-command-r;
 
   meta = {
     description = "Access the Cohere Command R family of models";
diff --git a/pkgs/development/python-modules/llm-command-r/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-command-r/tests/llm-plugin.nix
deleted file mode 100644
index a57802a8ad08..000000000000
--- a/pkgs/development/python-modules/llm-command-r/tests/llm-plugin.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  runCommand,
-  python,
-  yq,
-}:
-let
-  venv = python.withPackages (ps: [
-    ps.llm
-    ps.llm-anthropic
-  ]);
-in
-runCommand "llm-anthropic-test-llm-plugin"
-  {
-    nativeBuildInputs = [
-      venv
-      yq
-    ];
-  }
-  ''
-    llm plugins | yq --exit-status 'any(.name == "llm-anthropic")'
-    touch "$out"
-  ''
diff --git a/pkgs/development/python-modules/llm-deepseek/default.nix b/pkgs/development/python-modules/llm-deepseek/default.nix
index a7a5333c682a..8ff63bd96064 100644
--- a/pkgs/development/python-modules/llm-deepseek/default.nix
+++ b/pkgs/development/python-modules/llm-deepseek/default.nix
@@ -1,11 +1,10 @@
 {
   lib,
-  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
   llm,
-  groq,
+  llm-deepseek,
 }:
 
 buildPythonPackage rec {
@@ -29,9 +28,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "llm_deepseek" ];
 
-  passthru.tests = {
-    llm-plugin = callPackage ./tests/llm-plugin.nix { };
-  };
+  passthru.tests = llm.mkPluginTest llm-deepseek;
 
   meta = {
     description = "LLM plugin providing access to Deepseek models.";
diff --git a/pkgs/development/python-modules/llm-deepseek/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-deepseek/tests/llm-plugin.nix
deleted file mode 100644
index f7a9ac60837c..000000000000
--- a/pkgs/development/python-modules/llm-deepseek/tests/llm-plugin.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  runCommand,
-  python,
-  yq,
-}:
-let
-  venv = python.withPackages (ps: [
-    ps.llm
-    ps.llm-deepseek
-  ]);
-in
-runCommand "llm-deepseek-test-llm-plugin"
-  {
-    nativeBuildInputs = [
-      venv
-      yq
-    ];
-  }
-  ''
-    llm plugins | yq --exit-status 'any(.name == "llm-deepseek")'
-    touch "$out"
-  ''
diff --git a/pkgs/development/python-modules/llm-fragments-github/default.nix b/pkgs/development/python-modules/llm-fragments-github/default.nix
index 67af612c7a55..dbadab8094de 100644
--- a/pkgs/development/python-modules/llm-fragments-github/default.nix
+++ b/pkgs/development/python-modules/llm-fragments-github/default.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
   llm,
+  llm-fragments-github,
 }:
 
 buildPythonPackage rec {
@@ -27,9 +27,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "llm_fragments_github" ];
 
-  passthru.tests = {
-    llm-plugin = callPackage ./tests/llm-plugin.nix { };
-  };
+  passthru.tests = llm.mkPluginTest llm-fragments-github;
 
   meta = {
     description = "Load GitHub repository contents as LLM fragments";
diff --git a/pkgs/development/python-modules/llm-fragments-github/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-fragments-github/tests/llm-plugin.nix
deleted file mode 100644
index 293494665727..000000000000
--- a/pkgs/development/python-modules/llm-fragments-github/tests/llm-plugin.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  runCommand,
-  python,
-  yq,
-}:
-let
-  venv = python.withPackages (ps: [
-    ps.llm
-    ps.llm-fragments-github
-  ]);
-in
-runCommand "llm-fragments-github-test-llm-plugin"
-  {
-    nativeBuildInputs = [
-      venv
-      yq
-    ];
-  }
-  ''
-    llm plugins | yq --exit-status 'any(.name == "llm-fragments-github")'
-    touch "$out"
-  ''
diff --git a/pkgs/development/python-modules/llm-fragments-pypi/default.nix b/pkgs/development/python-modules/llm-fragments-pypi/default.nix
index 8c7dc9f9168a..d30135b5378d 100644
--- a/pkgs/development/python-modules/llm-fragments-pypi/default.nix
+++ b/pkgs/development/python-modules/llm-fragments-pypi/default.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
   llm,
+  llm-fragments-pypi,
   httpx,
 }:
 
@@ -28,9 +28,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "llm_fragments_pypi" ];
 
-  passthru.tests = {
-    llm-plugin = callPackage ./tests/llm-plugin.nix { };
-  };
+  passthru.tests = llm.mkPluginTest llm-fragments-pypi;
 
   meta = {
     description = "LLM fragments plugin for PyPI packages metadata";
diff --git a/pkgs/development/python-modules/llm-fragments-pypi/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-fragments-pypi/tests/llm-plugin.nix
deleted file mode 100644
index 96329d01bf6b..000000000000
--- a/pkgs/development/python-modules/llm-fragments-pypi/tests/llm-plugin.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  runCommand,
-  python,
-  yq,
-}:
-let
-  venv = python.withPackages (ps: [
-    ps.llm
-    ps.llm-fragments-pypi
-  ]);
-in
-runCommand "llm-fragments-pypi-test-llm-plugin"
-  {
-    nativeBuildInputs = [
-      venv
-      yq
-    ];
-  }
-  ''
-    llm plugins | yq --exit-status 'any(.name == "llm-fragments-pypi")'
-    touch "$out"
-  ''
diff --git a/pkgs/development/python-modules/llm-gemini/default.nix b/pkgs/development/python-modules/llm-gemini/default.nix
index 7fa90627c6b7..e14f77bc63fe 100644
--- a/pkgs/development/python-modules/llm-gemini/default.nix
+++ b/pkgs/development/python-modules/llm-gemini/default.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
   llm,
+  llm-gemini,
   httpx,
   ijson,
   pytestCheckHook,
@@ -45,9 +45,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "llm_gemini" ];
 
-  passthru.tests = {
-    llm-plugin = callPackage ./tests/llm-plugin.nix { };
-  };
+  passthru.tests = llm.mkPluginTest llm-gemini;
 
   meta = {
     description = "LLM plugin to access Google's Gemini family of models";
diff --git a/pkgs/development/python-modules/llm-gemini/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-gemini/tests/llm-plugin.nix
deleted file mode 100644
index d1f2f6ffbe67..000000000000
--- a/pkgs/development/python-modules/llm-gemini/tests/llm-plugin.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  runCommand,
-  python,
-  yq,
-}:
-let
-  venv = python.withPackages (ps: [
-    ps.llm
-    ps.llm-gemini
-  ]);
-in
-runCommand "llm-gemini-test-llm-plugin"
-  {
-    nativeBuildInputs = [
-      venv
-      yq
-    ];
-  }
-  ''
-    llm plugins | yq --exit-status 'any(.name == "llm-gemini")'
-    touch "$out"
-  ''
diff --git a/pkgs/development/python-modules/llm-gguf/default.nix b/pkgs/development/python-modules/llm-gguf/default.nix
index 386c0c11b392..6d72228e943a 100644
--- a/pkgs/development/python-modules/llm-gguf/default.nix
+++ b/pkgs/development/python-modules/llm-gguf/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -11,6 +10,7 @@
   httpx,
   llama-cpp-python,
   llm,
+  llm-gguf,
 }:
 
 buildPythonPackage rec {
@@ -40,9 +40,7 @@ buildPythonPackage rec {
   # Tests require internet access (downloading models)
   doCheck = false;
 
-  passthru.tests = {
-    llm-plugin = callPackage ./tests/llm-plugin.nix { };
-  };
+  passthru.tests = llm.mkPluginTest llm-gguf;
 
   meta = {
     description = "Run models distributed as GGUF files using LLM";
diff --git a/pkgs/development/python-modules/llm-gguf/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-gguf/tests/llm-plugin.nix
deleted file mode 100644
index 97e1f51d6c26..000000000000
--- a/pkgs/development/python-modules/llm-gguf/tests/llm-plugin.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  runCommand,
-  python,
-  yq,
-}:
-let
-  venv = python.withPackages (ps: [
-    ps.llm
-    ps.llm-gguf
-  ]);
-in
-runCommand "llm-gguf-test-llm-plugin"
-  {
-    nativeBuildInputs = [
-      venv
-      yq
-    ];
-  }
-  ''
-    llm plugins | yq --exit-status 'any(.name == "llm-gguf")'
-    touch "$out"
-  ''
diff --git a/pkgs/development/python-modules/llm-grok/default.nix b/pkgs/development/python-modules/llm-grok/default.nix
index f326866798a0..6c8baca68f7f 100644
--- a/pkgs/development/python-modules/llm-grok/default.nix
+++ b/pkgs/development/python-modules/llm-grok/default.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
   llm,
+  llm-grok,
   httpx,
   httpx-sse,
   rich,
@@ -44,9 +44,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "llm_grok" ];
 
-  passthru.tests = {
-    llm-plugin = callPackage ./tests/llm-plugin.nix { };
-  };
+  passthru.tests = llm.mkPluginTest llm-grok;
 
   meta = {
     description = "LLM plugin providing access to Grok models using the xAI API";
diff --git a/pkgs/development/python-modules/llm-grok/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-grok/tests/llm-plugin.nix
deleted file mode 100644
index 5ea012b0de7f..000000000000
--- a/pkgs/development/python-modules/llm-grok/tests/llm-plugin.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  runCommand,
-  python,
-  yq,
-}:
-let
-  venv = python.withPackages (ps: [
-    ps.llm
-    ps.llm-grok
-  ]);
-in
-runCommand "llm-grok-test-llm-plugin"
-  {
-    nativeBuildInputs = [
-      venv
-      yq
-    ];
-  }
-  ''
-    llm plugins | yq --exit-status 'any(.name == "llm-grok")'
-    touch "$out"
-  ''
diff --git a/pkgs/development/python-modules/llm-groq/default.nix b/pkgs/development/python-modules/llm-groq/default.nix
index a3f02f2e0b8a..8f2a04aa4f72 100644
--- a/pkgs/development/python-modules/llm-groq/default.nix
+++ b/pkgs/development/python-modules/llm-groq/default.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
   llm,
+  llm-groq,
   groq,
 }:
 
@@ -29,9 +29,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "llm_groq" ];
 
-  passthru.tests = {
-    llm-plugin = callPackage ./tests/llm-plugin.nix { };
-  };
+  passthru.tests = llm.mkPluginTest llm-groq;
 
   meta = {
     description = "LLM plugin providing access to Groqcloud models.";
diff --git a/pkgs/development/python-modules/llm-groq/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-groq/tests/llm-plugin.nix
deleted file mode 100644
index 5d0ce63e91db..000000000000
--- a/pkgs/development/python-modules/llm-groq/tests/llm-plugin.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  runCommand,
-  python,
-  yq,
-}:
-let
-  venv = python.withPackages (ps: [
-    ps.llm
-    ps.llm-groq
-  ]);
-in
-runCommand "llm-groq-test-llm-plugin"
-  {
-    nativeBuildInputs = [
-      venv
-      yq
-    ];
-  }
-  ''
-    llm plugins | yq --exit-status 'any(.name == "llm-groq")'
-    touch "$out"
-  ''
diff --git a/pkgs/development/python-modules/llm-hacker-news/default.nix b/pkgs/development/python-modules/llm-hacker-news/default.nix
index 86e390b73303..3029de613c74 100644
--- a/pkgs/development/python-modules/llm-hacker-news/default.nix
+++ b/pkgs/development/python-modules/llm-hacker-news/default.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
   llm,
+  llm-hacker-news,
 }:
 
 buildPythonPackage rec {
@@ -27,9 +27,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "llm_hacker_news" ];
 
-  passthru.tests = {
-    llm-plugin = callPackage ./tests/llm-plugin.nix { };
-  };
+  passthru.tests = llm.mkPluginTest llm-hacker-news;
 
   meta = {
     description = "LLM plugin for pulling content from Hacker News";
diff --git a/pkgs/development/python-modules/llm-hacker-news/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-hacker-news/tests/llm-plugin.nix
deleted file mode 100644
index 85311225866a..000000000000
--- a/pkgs/development/python-modules/llm-hacker-news/tests/llm-plugin.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  runCommand,
-  python,
-  yq,
-}:
-let
-  venv = python.withPackages (ps: [
-    ps.llm
-    ps.llm-hacker-news
-  ]);
-in
-runCommand "llm-hacker-news-test-llm-plugin"
-  {
-    nativeBuildInputs = [
-      venv
-      yq
-    ];
-  }
-  ''
-    llm plugins | yq --exit-status 'any(.name == "llm-hacker-news")'
-    touch "$out"
-  ''
diff --git a/pkgs/development/python-modules/llm-jq/default.nix b/pkgs/development/python-modules/llm-jq/default.nix
index dab2b6727c9e..64c3149e8b96 100644
--- a/pkgs/development/python-modules/llm-jq/default.nix
+++ b/pkgs/development/python-modules/llm-jq/default.nix
@@ -1,11 +1,10 @@
 {
   lib,
-  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
   llm,
-  nix-update-script,
+  llm-jq,
 }:
 buildPythonPackage rec {
   pname = "llm-jq";
@@ -28,9 +27,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "llm_jq" ];
 
-  passthru.tests = {
-    llm-plugin = callPackage ./tests/llm-plugin.nix { };
-  };
+  passthru.tests = llm.mkPluginTest llm-jq;
 
   meta = {
     description = "Write and execute jq programs with the help of LLM";
diff --git a/pkgs/development/python-modules/llm-jq/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-jq/tests/llm-plugin.nix
deleted file mode 100644
index d659a2d52198..000000000000
--- a/pkgs/development/python-modules/llm-jq/tests/llm-plugin.nix
+++ /dev/null
@@ -1,23 +0,0 @@
-{
-  runCommand,
-  python,
-  yq,
-}:
-let
-  venv = python.withPackages (ps: [
-    ps.llm
-    ps.llm-jq
-  ]);
-in
-runCommand "llm-jq-test-llm-plugin"
-  {
-    nativeBuildInputs = [
-      venv
-      yq
-    ];
-  }
-  ''
-    llm plugins | yq --exit-status 'any(.name == "llm-jq")'
-    llm jq --help
-    touch "$out"
-  ''
diff --git a/pkgs/development/python-modules/llm-mistral/default.nix b/pkgs/development/python-modules/llm-mistral/default.nix
index 25af109cc023..016ca52b1c19 100644
--- a/pkgs/development/python-modules/llm-mistral/default.nix
+++ b/pkgs/development/python-modules/llm-mistral/default.nix
@@ -1,12 +1,12 @@
 {
   lib,
-  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
   httpx,
   httpx-sse,
   llm,
+  llm-mistral,
   pytestCheckHook,
   pytest-asyncio,
   pytest-httpx,
@@ -44,9 +44,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "llm_mistral" ];
 
-  passthru.tests = {
-    llm-plugin = callPackage ./tests/llm-plugin.nix { };
-  };
+  passthru.tests = llm.mkPluginTest llm-mistral;
 
   meta = {
     description = "LLM plugin providing access to Mistral models using the Mistral API";
diff --git a/pkgs/development/python-modules/llm-mistral/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-mistral/tests/llm-plugin.nix
deleted file mode 100644
index 23077de3b85e..000000000000
--- a/pkgs/development/python-modules/llm-mistral/tests/llm-plugin.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  runCommand,
-  python,
-  yq,
-}:
-let
-  venv = python.withPackages (ps: [
-    ps.llm
-    ps.llm-mistral
-  ]);
-in
-runCommand "llm-mistral-test-llm-plugin"
-  {
-    nativeBuildInputs = [
-      venv
-      yq
-    ];
-  }
-  ''
-    llm plugins | yq --exit-status 'any(.name == "llm-mistral")'
-    touch "$out"
-  ''
diff --git a/pkgs/development/python-modules/llm-ollama/default.nix b/pkgs/development/python-modules/llm-ollama/default.nix
index e8d13d4926c6..f0938ccf36b3 100644
--- a/pkgs/development/python-modules/llm-ollama/default.nix
+++ b/pkgs/development/python-modules/llm-ollama/default.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -18,6 +17,7 @@
   pytest-asyncio,
   pytest-mock,
   writableTmpDirAsHomeHook,
+  llm-ollama,
 }:
 
 buildPythonPackage rec {
@@ -55,9 +55,7 @@ buildPythonPackage rec {
     "llm_ollama"
   ];
 
-  passthru.tests = {
-    llm-plugin = callPackage ./tests/llm-plugin.nix { };
-  };
+  passthru.tests = llm.mkPluginTest llm-ollama;
 
   meta = {
     description = "LLM plugin providing access to Ollama models using HTTP API";
diff --git a/pkgs/development/python-modules/llm-ollama/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-ollama/tests/llm-plugin.nix
deleted file mode 100644
index c601b393ac62..000000000000
--- a/pkgs/development/python-modules/llm-ollama/tests/llm-plugin.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  runCommand,
-  python,
-  yq,
-  cacert,
-}:
-let
-  venv = python.withPackages (ps: [
-    ps.llm
-    ps.llm-ollama
-  ]);
-in
-runCommand "llm-ollama-test-llm-plugin"
-  {
-    nativeBuildInputs = [
-      venv
-      yq
-    ];
-    env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
-  }
-  ''
-    llm plugins | yq --exit-status 'any(.name == "llm-ollama")'
-    touch "$out"
-  ''
diff --git a/pkgs/development/python-modules/llm-openai-plugin/default.nix b/pkgs/development/python-modules/llm-openai-plugin/default.nix
index d978142bd1c7..7543a341f3c1 100644
--- a/pkgs/development/python-modules/llm-openai-plugin/default.nix
+++ b/pkgs/development/python-modules/llm-openai-plugin/default.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
   llm,
+  llm-openai-plugin,
   openai,
   pytestCheckHook,
   pytest-asyncio,
@@ -45,9 +45,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "llm_openai" ];
 
-  passthru.tests = {
-    llm-plugin = callPackage ./tests/llm-plugin.nix { };
-  };
+  passthru.tests = llm.mkPluginTest llm-openai-plugin;
 
   meta = {
     description = "OpenAI plugin for LLM";
diff --git a/pkgs/development/python-modules/llm-openai-plugin/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-openai-plugin/tests/llm-plugin.nix
deleted file mode 100644
index 8092b15a5c90..000000000000
--- a/pkgs/development/python-modules/llm-openai-plugin/tests/llm-plugin.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  runCommand,
-  python,
-  yq,
-}:
-let
-  venv = python.withPackages (ps: [
-    ps.llm
-    ps.llm-openai-plugin
-  ]);
-in
-runCommand "llm-openai-plugin-test-llm-plugin"
-  {
-    nativeBuildInputs = [
-      venv
-      yq
-    ];
-  }
-  ''
-    llm plugins | yq --exit-status 'any(.name == "llm-openai-plugin")'
-    touch "$out"
-  ''
diff --git a/pkgs/development/python-modules/llm-openrouter/default.nix b/pkgs/development/python-modules/llm-openrouter/default.nix
index bb6913547872..9c576d88e536 100644
--- a/pkgs/development/python-modules/llm-openrouter/default.nix
+++ b/pkgs/development/python-modules/llm-openrouter/default.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
   llm,
+  llm-openrouter,
   httpx,
   openai,
   pytestCheckHook,
@@ -14,7 +14,7 @@
 }:
 
 buildPythonPackage rec {
-  pname = "openrouter";
+  pname = "llm-openrouter";
   version = "0.4.1";
   pyproject = true;
 
@@ -44,9 +44,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "llm_openrouter" ];
 
-  passthru.tests = {
-    llm-plugin = callPackage ./tests/llm-plugin.nix { };
-  };
+  passthru.tests = llm.mkPluginTest llm-openrouter;
 
   meta = {
     description = "LLM plugin for models hosted by OpenRouter";
diff --git a/pkgs/development/python-modules/llm-openrouter/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-openrouter/tests/llm-plugin.nix
deleted file mode 100644
index 30e9fc6d5511..000000000000
--- a/pkgs/development/python-modules/llm-openrouter/tests/llm-plugin.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  runCommand,
-  python,
-  yq,
-}:
-let
-  venv = python.withPackages (ps: [
-    ps.llm
-    ps.llm-openrouter
-  ]);
-in
-runCommand "llm-openrouter-test-llm-plugin"
-  {
-    nativeBuildInputs = [
-      venv
-      yq
-    ];
-  }
-  ''
-    llm plugins | yq --exit-status 'any(.name == "llm-openrouter")'
-    touch "$out"
-  ''
diff --git a/pkgs/development/python-modules/llm-sentence-transformers/default.nix b/pkgs/development/python-modules/llm-sentence-transformers/default.nix
index 6eec7d0d5b7b..a9a702d0fa07 100644
--- a/pkgs/development/python-modules/llm-sentence-transformers/default.nix
+++ b/pkgs/development/python-modules/llm-sentence-transformers/default.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
   llm,
+  llm-sentence-transformers,
   einops,
   sentence-transformers,
   pytestCheckHook,
@@ -46,9 +46,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "llm_sentence_transformers" ];
 
-  passthru.tests = {
-    llm-plugin = callPackage ./tests/llm-plugin.nix { };
-  };
+  passthru.tests = llm.mkPluginTest llm-sentence-transformers;
 
   meta = {
     description = "LLM plugin for embeddings using sentence-transformers";
diff --git a/pkgs/development/python-modules/llm-sentence-transformers/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-sentence-transformers/tests/llm-plugin.nix
deleted file mode 100644
index 5ccaea86b403..000000000000
--- a/pkgs/development/python-modules/llm-sentence-transformers/tests/llm-plugin.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  runCommand,
-  python,
-  yq,
-}:
-let
-  venv = python.withPackages (ps: [
-    ps.llm
-    ps.llm-sentence-transformers
-  ]);
-in
-runCommand "llm-sentence-transformers-test-llm-plugin"
-  {
-    nativeBuildInputs = [
-      venv
-      yq
-    ];
-  }
-  ''
-    llm plugins | yq --exit-status 'any(.name == "llm-sentence-transformers")'
-    touch "$out"
-  ''
diff --git a/pkgs/development/python-modules/llm-templates-fabric/default.nix b/pkgs/development/python-modules/llm-templates-fabric/default.nix
index 0bbc11af790a..979f9f8bae0f 100644
--- a/pkgs/development/python-modules/llm-templates-fabric/default.nix
+++ b/pkgs/development/python-modules/llm-templates-fabric/default.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
   llm,
+  llm-templates-fabric,
 }:
 
 buildPythonPackage rec {
@@ -23,13 +23,12 @@ buildPythonPackage rec {
     setuptools
     llm
   ];
+
   dependencies = [ ];
 
   pythonImportsCheck = [ "llm_templates_fabric" ];
 
-  passthru.tests = {
-    llm-plugin = callPackage ./tests/llm-plugin.nix { };
-  };
+  passthru.tests = llm.mkPluginTest llm-templates-fabric;
 
   meta = {
     description = "Load LLM templates from Fabric";
diff --git a/pkgs/development/python-modules/llm-templates-fabric/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-templates-fabric/tests/llm-plugin.nix
deleted file mode 100644
index b00bdfbcaa9e..000000000000
--- a/pkgs/development/python-modules/llm-templates-fabric/tests/llm-plugin.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  runCommand,
-  python,
-  yq,
-}:
-let
-  venv = python.withPackages (ps: [
-    ps.llm
-    ps.llm-templates-fabric
-  ]);
-in
-runCommand "llm-templates-fabric-test-llm-plugin"
-  {
-    nativeBuildInputs = [
-      venv
-      yq
-    ];
-  }
-  ''
-    llm plugins | yq --exit-status 'any(.name == "llm-templates-fabric")'
-    touch "$out"
-  ''
diff --git a/pkgs/development/python-modules/llm-templates-github/default.nix b/pkgs/development/python-modules/llm-templates-github/default.nix
index f5e7d66b0f01..58a78512959d 100644
--- a/pkgs/development/python-modules/llm-templates-github/default.nix
+++ b/pkgs/development/python-modules/llm-templates-github/default.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
   llm,
+  llm-templates-github,
 }:
 
 buildPythonPackage rec {
@@ -23,13 +23,12 @@ buildPythonPackage rec {
     setuptools
     llm
   ];
+
   dependencies = [ ];
 
   pythonImportsCheck = [ "llm_templates_github" ];
 
-  passthru.tests = {
-    llm-plugin = callPackage ./tests/llm-plugin.nix { };
-  };
+  passthru.tests = llm.mkPluginTest llm-templates-github;
 
   meta = {
     description = "Load LLM templates from GitHub repositories";
diff --git a/pkgs/development/python-modules/llm-templates-github/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-templates-github/tests/llm-plugin.nix
deleted file mode 100644
index a9569f069638..000000000000
--- a/pkgs/development/python-modules/llm-templates-github/tests/llm-plugin.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  runCommand,
-  python,
-  yq,
-}:
-let
-  venv = python.withPackages (ps: [
-    ps.llm
-    ps.llm-templates-github
-  ]);
-in
-runCommand "llm-templates-github-test-llm-plugin"
-  {
-    nativeBuildInputs = [
-      venv
-      yq
-    ];
-  }
-  ''
-    llm plugins | yq --exit-status 'any(.name == "llm-templates-github")'
-    touch "$out"
-  ''
diff --git a/pkgs/development/python-modules/llm-venice/default.nix b/pkgs/development/python-modules/llm-venice/default.nix
index a7e4ad7264ac..460d814f1514 100644
--- a/pkgs/development/python-modules/llm-venice/default.nix
+++ b/pkgs/development/python-modules/llm-venice/default.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
   llm,
+  llm-venice,
 }:
 
 buildPythonPackage rec {
@@ -31,9 +31,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "llm_venice" ];
 
-  passthru.tests = {
-    llm-plugin = callPackage ./tests/llm-plugin.nix { };
-  };
+  passthru.tests = llm.mkPluginTest llm-venice;
 
   meta = {
     description = "LLM plugin to access models available via the Venice API";
diff --git a/pkgs/development/python-modules/llm-venice/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-venice/tests/llm-plugin.nix
deleted file mode 100644
index 5648d9a45703..000000000000
--- a/pkgs/development/python-modules/llm-venice/tests/llm-plugin.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  runCommand,
-  python,
-  yq,
-}:
-let
-  venv = python.withPackages (ps: [
-    ps.llm
-    ps.llm-venice
-  ]);
-in
-runCommand "llm-venice-test-llm-plugin"
-  {
-    nativeBuildInputs = [
-      venv
-      yq
-    ];
-  }
-  ''
-    llm plugins | yq --exit-status 'any(.name == "llm-venice")'
-    touch "$out"
-  ''
diff --git a/pkgs/development/python-modules/llm-video-frames/default.nix b/pkgs/development/python-modules/llm-video-frames/default.nix
index 5572eaad4ab6..b519b37bcb24 100644
--- a/pkgs/development/python-modules/llm-video-frames/default.nix
+++ b/pkgs/development/python-modules/llm-video-frames/default.nix
@@ -1,10 +1,10 @@
 {
   lib,
-  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
   llm,
+  llm-video-frames,
 }:
 
 buildPythonPackage rec {
@@ -23,13 +23,12 @@ buildPythonPackage rec {
     setuptools
     llm
   ];
+
   dependencies = [ ];
 
   pythonImportsCheck = [ "llm_video_frames" ];
 
-  passthru.tests = {
-    llm-plugin = callPackage ./tests/llm-plugin.nix { };
-  };
+  passthru.tests = llm.mkPluginTest llm-video-frames;
 
   meta = {
     description = "LLM plugin to turn a video into individual frames";
diff --git a/pkgs/development/python-modules/llm-video-frames/tests/llm-plugin.nix b/pkgs/development/python-modules/llm-video-frames/tests/llm-plugin.nix
deleted file mode 100644
index 0d72352fe75d..000000000000
--- a/pkgs/development/python-modules/llm-video-frames/tests/llm-plugin.nix
+++ /dev/null
@@ -1,22 +0,0 @@
-{
-  runCommand,
-  python,
-  yq,
-}:
-let
-  venv = python.withPackages (ps: [
-    ps.llm
-    ps.llm-video-frames
-  ]);
-in
-runCommand "llm-video-frames-test-llm-plugin"
-  {
-    nativeBuildInputs = [
-      venv
-      yq
-    ];
-  }
-  ''
-    llm plugins | yq --exit-status 'any(.name == "llm-video-frames")'
-    touch "$out"
-  ''
diff --git a/pkgs/development/python-modules/llm/default.nix b/pkgs/development/python-modules/llm/default.nix
index aa2515f19c73..477dd2dc48c4 100644
--- a/pkgs/development/python-modules/llm/default.nix
+++ b/pkgs/development/python-modules/llm/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  callPackage,
   buildPythonPackage,
   fetchFromGitHub,
   pytestCheckHook,
@@ -75,6 +76,9 @@ let
 
     passthru = {
       inherit withPlugins;
+      mkPluginTest = plugin: {
+        ${plugin.pname} = callPackage ./mk-plugin-test.nix { inherit llm plugin; };
+      };
     };
 
     meta = with lib; {
diff --git a/pkgs/development/python-modules/llm/mk-plugin-test.nix b/pkgs/development/python-modules/llm/mk-plugin-test.nix
new file mode 100644
index 000000000000..01a53ab28348
--- /dev/null
+++ b/pkgs/development/python-modules/llm/mk-plugin-test.nix
@@ -0,0 +1,27 @@
+{
+  cacert,
+  runCommand,
+  writableTmpDirAsHomeHook,
+  yq,
+  llm,
+  plugin,
+}:
+let
+  venv = llm.pythonModule.withPackages (_: [
+    llm
+    plugin
+  ]);
+in
+runCommand "${plugin.pname}-test"
+  {
+    nativeBuildInputs = [
+      venv
+      writableTmpDirAsHomeHook
+      yq
+    ];
+    env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+  }
+  ''
+    llm plugins | yq --exit-status 'any(.name == "${plugin.pname}")'
+    touch "$out"
+  ''
