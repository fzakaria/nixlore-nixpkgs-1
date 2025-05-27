From: "Philip Taron" <philip.taron@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 54/55] python3Packages.llm-*: use llm in the dependencies
Date: Tue, 27 May 2025 16:27:52 +0000
Message-ID: <411459.patch.42fa505cf79a@nixpkgs.nixlore.dev>
In-Reply-To: <411459@nixpkgs.nixlore.dev>
References: <411459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411459/commits/42fa505cf79a73532642eb2bda4b009e7bac87ee
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no circular dependency problems anymore.
---
 .../python-modules/llm-anthropic/default.nix        |  6 ++++--
 pkgs/development/python-modules/llm-cmd/default.nix | 13 +++++++------
 .../python-modules/llm-command-r/default.nix        |  8 ++++----
 .../python-modules/llm-deepseek/default.nix         |  7 ++-----
 .../development/python-modules/llm-docs/default.nix |  7 +++----
 .../development/python-modules/llm-echo/default.nix |  7 +++----
 .../python-modules/llm-fragments-github/default.nix |  8 +++-----
 .../python-modules/llm-fragments-pypi/default.nix   |  7 ++++---
 .../python-modules/llm-fragments-reader/default.nix |  7 +++----
 .../python-modules/llm-fragments-symbex/default.nix |  8 ++++----
 .../python-modules/llm-gemini/default.nix           |  6 ++----
 .../development/python-modules/llm-gguf/default.nix |  6 ++----
 pkgs/development/python-modules/llm-git/default.nix |  2 +-
 .../development/python-modules/llm-grok/default.nix |  6 ++----
 .../development/python-modules/llm-groq/default.nix |  6 ++++--
 .../python-modules/llm-hacker-news/default.nix      |  8 +++-----
 pkgs/development/python-modules/llm-jq/default.nix  |  7 ++-----
 .../python-modules/llm-llama-server/default.nix     |  9 +++------
 .../python-modules/llm-mistral/default.nix          |  2 +-
 .../python-modules/llm-ollama/default.nix           |  7 ++-----
 .../python-modules/llm-openai-plugin/default.nix    |  6 ++----
 .../python-modules/llm-openrouter/default.nix       |  2 +-
 .../python-modules/llm-pdf-to-images/default.nix    |  8 ++++----
 .../llm-sentence-transformers/default.nix           |  6 ++----
 .../python-modules/llm-templates-fabric/default.nix |  7 ++-----
 .../python-modules/llm-templates-github/default.nix |  7 ++-----
 .../python-modules/llm-tools-datasette/default.nix  |  7 +++----
 .../python-modules/llm-tools-quickjs/default.nix    |  8 ++++----
 .../python-modules/llm-tools-simpleeval/default.nix |  8 ++++----
 .../python-modules/llm-tools-sqlite/default.nix     |  7 +++----
 .../python-modules/llm-venice/default.nix           |  7 ++-----
 .../python-modules/llm-video-frames/default.nix     |  7 ++-----
 pkgs/development/python-modules/symbex/default.nix  |  6 +++---
 33 files changed, 93 insertions(+), 130 deletions(-)

diff --git a/pkgs/development/python-modules/llm-anthropic/default.nix b/pkgs/development/python-modules/llm-anthropic/default.nix
index f78daf8b73ed..41bc86f10a15 100644
--- a/pkgs/development/python-modules/llm-anthropic/default.nix
+++ b/pkgs/development/python-modules/llm-anthropic/default.nix
@@ -26,10 +26,12 @@ buildPythonPackage rec {
 
   build-system = [
     setuptools
-    llm
   ];
 
-  dependencies = [ anthropic ];
+  dependencies = [
+    anthropic
+    llm
+  ];
 
   nativeCheckInputs = [
     pytestCheckHook
diff --git a/pkgs/development/python-modules/llm-cmd/default.nix b/pkgs/development/python-modules/llm-cmd/default.nix
index e883cb87ecbc..30b1cd22250c 100644
--- a/pkgs/development/python-modules/llm-cmd/default.nix
+++ b/pkgs/development/python-modules/llm-cmd/default.nix
@@ -27,13 +27,11 @@ buildPythonPackage rec {
 
   # Only needed until https://github.com/simonw/llm-cmd/pull/18 is merged and released
   patches = [ ./fix-test.patch ];
-  build-system = [
-    setuptools
-    # Follows the reasoning from https://github.com/NixOS/nixpkgs/pull/327800#discussion_r1681586659 about including llm in build-system
-    llm
-  ];
+
+  build-system = [ setuptools ];
 
   dependencies = [
+    llm
     prompt-toolkit
     pygments
   ];
@@ -53,6 +51,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/simonw/llm-cmd";
     changelog = "https://github.com/simonw/llm-cmd/releases/tag/${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ erethon ];
+    maintainers = with lib.maintainers; [
+      erethon
+      philiptaron
+    ];
   };
 }
diff --git a/pkgs/development/python-modules/llm-command-r/default.nix b/pkgs/development/python-modules/llm-command-r/default.nix
index af96a7e8d057..386973b2df4a 100644
--- a/pkgs/development/python-modules/llm-command-r/default.nix
+++ b/pkgs/development/python-modules/llm-command-r/default.nix
@@ -23,13 +23,13 @@ buildPythonPackage rec {
     hash = "sha256-PxICRds9NJQP64HwoL7Oxd39yaIrMdAyQEbhaumJCgo=";
   };
 
-  build-system = [
-    setuptools
+  build-system = [ setuptools ];
+
+  dependencies = [
+    cohere
     llm
   ];
 
-  dependencies = [ cohere ];
-
   nativeCheckInputs = [
     pytestCheckHook
     pytest-recording
diff --git a/pkgs/development/python-modules/llm-deepseek/default.nix b/pkgs/development/python-modules/llm-deepseek/default.nix
index 8ff63bd96064..c0cb3668dc7f 100644
--- a/pkgs/development/python-modules/llm-deepseek/default.nix
+++ b/pkgs/development/python-modules/llm-deepseek/default.nix
@@ -19,12 +19,9 @@ buildPythonPackage rec {
     hash = "sha256-yrNvIGnU9Q/0H786DsM0wGEwfxZYIk8IXhqC4mWaQAA=";
   };
 
-  build-system = [
-    setuptools
-    llm
-  ];
+  build-system = [ setuptools ];
 
-  dependencies = [ ];
+  dependencies = [ llm ];
 
   pythonImportsCheck = [ "llm_deepseek" ];
 
diff --git a/pkgs/development/python-modules/llm-docs/default.nix b/pkgs/development/python-modules/llm-docs/default.nix
index 8ed974571607..c1d07f8b1c49 100644
--- a/pkgs/development/python-modules/llm-docs/default.nix
+++ b/pkgs/development/python-modules/llm-docs/default.nix
@@ -19,10 +19,9 @@ buildPythonPackage rec {
     hash = "sha256-+Ha6L2h8p/yA073MfO2Uvd6E4bKA2xAvaBWtvjqglOw=";
   };
 
-  build-system = [
-    setuptools
-    llm
-  ];
+  build-system = [ setuptools ];
+
+  dependencies = [ llm ];
 
   pythonImportsCheck = [ "llm_docs" ];
 
diff --git a/pkgs/development/python-modules/llm-echo/default.nix b/pkgs/development/python-modules/llm-echo/default.nix
index 756c4a743b46..588b6f64909d 100644
--- a/pkgs/development/python-modules/llm-echo/default.nix
+++ b/pkgs/development/python-modules/llm-echo/default.nix
@@ -21,10 +21,9 @@ buildPythonPackage rec {
     hash = "sha256-4345UIyaQx+mYYBAFD5AaX5YbjbnJQt8bKMD5Vl8VJc=";
   };
 
-  build-system = [
-    setuptools
-    llm
-  ];
+  build-system = [ setuptools ];
+
+  dependencies = [ llm ];
 
   nativeCheckInputs = [
     pytestCheckHook
diff --git a/pkgs/development/python-modules/llm-fragments-github/default.nix b/pkgs/development/python-modules/llm-fragments-github/default.nix
index 9b8c3d3c5a72..cf4874805c79 100644
--- a/pkgs/development/python-modules/llm-fragments-github/default.nix
+++ b/pkgs/development/python-modules/llm-fragments-github/default.nix
@@ -19,11 +19,9 @@ buildPythonPackage rec {
     hash = "sha256-7i1WRix5AAEG5EXJqtaU+QY56aL0SePdqz84z+C+iYM=";
   };
 
-  build-system = [
-    setuptools
-    llm
-  ];
-  dependencies = [ ];
+  build-system = [ setuptools ];
+
+  dependencies = [ llm ];
 
   pythonImportsCheck = [ "llm_fragments_github" ];
 
diff --git a/pkgs/development/python-modules/llm-fragments-pypi/default.nix b/pkgs/development/python-modules/llm-fragments-pypi/default.nix
index d30135b5378d..c07f2cbc4f01 100644
--- a/pkgs/development/python-modules/llm-fragments-pypi/default.nix
+++ b/pkgs/development/python-modules/llm-fragments-pypi/default.nix
@@ -20,11 +20,12 @@ buildPythonPackage rec {
     hash = "sha256-1XqAmuZ1WMHD6JbLbLsK9K4Uf3FvvKJD4mn1G2J/3C8=";
   };
 
-  build-system = [
-    hatchling
+  build-system = [ hatchling ];
+
+  dependencies = [
+    httpx
     llm
   ];
-  dependencies = [ httpx ];
 
   pythonImportsCheck = [ "llm_fragments_pypi" ];
 
diff --git a/pkgs/development/python-modules/llm-fragments-reader/default.nix b/pkgs/development/python-modules/llm-fragments-reader/default.nix
index 72aa5aaea539..b3b5aa4ad9ce 100644
--- a/pkgs/development/python-modules/llm-fragments-reader/default.nix
+++ b/pkgs/development/python-modules/llm-fragments-reader/default.nix
@@ -25,10 +25,9 @@ buildPythonPackage rec {
     hash = "sha256-2xdvOpMGsTtnerrlGiVSHoJrM+GQ7Zgv+zn2SAwYAL4=";
   };
 
-  build-system = [
-    setuptools
-    llm
-  ];
+  build-system = [ setuptools ];
+
+  dependencies = [ llm ];
 
   nativeCheckInputs = [
     pytestCheckHook
diff --git a/pkgs/development/python-modules/llm-fragments-symbex/default.nix b/pkgs/development/python-modules/llm-fragments-symbex/default.nix
index 2c1611ab2e27..c476c6a9ec6e 100644
--- a/pkgs/development/python-modules/llm-fragments-symbex/default.nix
+++ b/pkgs/development/python-modules/llm-fragments-symbex/default.nix
@@ -22,13 +22,13 @@ buildPythonPackage rec {
     hash = "sha256-LECMHv4tGMCY60JU68y2Sfxp97Px7T/RJVhYVDSFCy4=";
   };
 
-  build-system = [
-    setuptools
+  build-system = [ setuptools ];
+
+  dependencies = [
     llm
+    symbex
   ];
 
-  dependencies = [ symbex ];
-
   nativeCheckInputs = [
     pytestCheckHook
     writableTmpDirAsHomeHook
diff --git a/pkgs/development/python-modules/llm-gemini/default.nix b/pkgs/development/python-modules/llm-gemini/default.nix
index 4b746366fbdb..ab0976f2a97b 100644
--- a/pkgs/development/python-modules/llm-gemini/default.nix
+++ b/pkgs/development/python-modules/llm-gemini/default.nix
@@ -25,14 +25,12 @@ buildPythonPackage rec {
     hash = "sha256-aCP0YjcghzpgceuZRKGTN15wm7OIPCwcJAJJBxh78f4=";
   };
 
-  build-system = [
-    setuptools
-    llm
-  ];
+  build-system = [ setuptools ];
 
   dependencies = [
     httpx
     ijson
+    llm
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/llm-gguf/default.nix b/pkgs/development/python-modules/llm-gguf/default.nix
index 6d72228e943a..1a399f3861e6 100644
--- a/pkgs/development/python-modules/llm-gguf/default.nix
+++ b/pkgs/development/python-modules/llm-gguf/default.nix
@@ -25,13 +25,11 @@ buildPythonPackage rec {
     hash = "sha256-ihMOiQnTfgZKICVDoQHLOMahrd+GiB+HwWFBMyIcs0A=";
   };
 
-  build-system = [
-    setuptools
-    llm
-  ];
+  build-system = [ setuptools ];
 
   dependencies = [
     httpx
+    llm
     llama-cpp-python
   ];
 
diff --git a/pkgs/development/python-modules/llm-git/default.nix b/pkgs/development/python-modules/llm-git/default.nix
index 39c66027c601..957a54581de6 100644
--- a/pkgs/development/python-modules/llm-git/default.nix
+++ b/pkgs/development/python-modules/llm-git/default.nix
@@ -31,12 +31,12 @@ buildPythonPackage rec {
 
   build-system = [
     setuptools
-    llm
   ];
 
   dependencies = [
     click
     deepmerge
+    llm
     pyyaml
     rich
     pygments
diff --git a/pkgs/development/python-modules/llm-grok/default.nix b/pkgs/development/python-modules/llm-grok/default.nix
index 6c8baca68f7f..a2c5ac03adc3 100644
--- a/pkgs/development/python-modules/llm-grok/default.nix
+++ b/pkgs/development/python-modules/llm-grok/default.nix
@@ -25,12 +25,10 @@ buildPythonPackage rec {
     hash = "sha256-OeeU/53XKucLCtGvnl5RWc/QqF0TprB/SO8pnnK5fdw=";
   };
 
-  build-system = [
-    setuptools
-    llm
-  ];
+  build-system = [ setuptools ];
 
   dependencies = [
+    llm
     httpx
     httpx-sse
     rich
diff --git a/pkgs/development/python-modules/llm-groq/default.nix b/pkgs/development/python-modules/llm-groq/default.nix
index 8f2a04aa4f72..55364db0921b 100644
--- a/pkgs/development/python-modules/llm-groq/default.nix
+++ b/pkgs/development/python-modules/llm-groq/default.nix
@@ -22,10 +22,12 @@ buildPythonPackage rec {
 
   build-system = [
     setuptools
-    llm
   ];
 
-  dependencies = [ groq ];
+  dependencies = [
+    groq
+    llm
+  ];
 
   pythonImportsCheck = [ "llm_groq" ];
 
diff --git a/pkgs/development/python-modules/llm-hacker-news/default.nix b/pkgs/development/python-modules/llm-hacker-news/default.nix
index 3029de613c74..6c481e0212b6 100644
--- a/pkgs/development/python-modules/llm-hacker-news/default.nix
+++ b/pkgs/development/python-modules/llm-hacker-news/default.nix
@@ -19,11 +19,9 @@ buildPythonPackage rec {
     hash = "sha256-pywx9TAN/mnGR6Vv6YsPhLO4R5Geagw/bcydQjvTH5s=";
   };
 
-  build-system = [
-    setuptools
-    llm
-  ];
-  dependencies = [ ];
+  build-system = [ setuptools ];
+
+  dependencies = [ llm ];
 
   pythonImportsCheck = [ "llm_hacker_news" ];
 
diff --git a/pkgs/development/python-modules/llm-jq/default.nix b/pkgs/development/python-modules/llm-jq/default.nix
index 64c3149e8b96..f88e6ae566f4 100644
--- a/pkgs/development/python-modules/llm-jq/default.nix
+++ b/pkgs/development/python-modules/llm-jq/default.nix
@@ -18,12 +18,9 @@ buildPythonPackage rec {
     hash = "sha256-Mf/tbB9+UdmSRpulqv5Wagr8wjDcRrNs2741DNQZhO4=";
   };
 
-  build-system = [
-    setuptools
-    llm
-  ];
+  build-system = [ setuptools ];
 
-  dependencies = [ ];
+  dependencies = [ llm ];
 
   pythonImportsCheck = [ "llm_jq" ];
 
diff --git a/pkgs/development/python-modules/llm-llama-server/default.nix b/pkgs/development/python-modules/llm-llama-server/default.nix
index e6fcb5b3498c..cb0887020d41 100644
--- a/pkgs/development/python-modules/llm-llama-server/default.nix
+++ b/pkgs/development/python-modules/llm-llama-server/default.nix
@@ -21,12 +21,9 @@ buildPythonPackage rec {
     hash = "sha256-jtFSfGu3JhNUfTsspY+OFLTMt9jQrh6R05sK9KBOKTE=";
   };
 
-  build-system = [
-    setuptools
-    llm
-  ];
+  build-system = [ setuptools ];
 
-  dependencies = [ ];
+  dependencies = [ llm ];
 
   nativeCheckInputs = [
     pytestCheckHook
@@ -39,7 +36,7 @@ buildPythonPackage rec {
 
   meta = {
     description = "LLM plugin providing access to Mistral models using the Mistral API";
-    homepage = "Interact with llama-server models";
+    homepage = "https://github.com/simonw/llm-llama-server";
     changelog = "https://github.com/simonw/llm-llama-server/releases/tag/${version}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ philiptaron ];
diff --git a/pkgs/development/python-modules/llm-mistral/default.nix b/pkgs/development/python-modules/llm-mistral/default.nix
index 1aa42abacc6e..773868d5a875 100644
--- a/pkgs/development/python-modules/llm-mistral/default.nix
+++ b/pkgs/development/python-modules/llm-mistral/default.nix
@@ -27,12 +27,12 @@ buildPythonPackage rec {
 
   build-system = [
     setuptools
-    llm
   ];
 
   dependencies = [
     httpx
     httpx-sse
+    llm
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/llm-ollama/default.nix b/pkgs/development/python-modules/llm-ollama/default.nix
index fa7de12f294c..0df527ee0241 100644
--- a/pkgs/development/python-modules/llm-ollama/default.nix
+++ b/pkgs/development/python-modules/llm-ollama/default.nix
@@ -32,14 +32,11 @@ buildPythonPackage rec {
     hash = "sha256-iwrDqrPt/zwXypBwD7zDAcen4fQq6PXl7Xj5VUL2KWA=";
   };
 
-  build-system = [
-    setuptools
-    # Follows the reasoning from https://github.com/NixOS/nixpkgs/pull/327800#discussion_r1681586659 about including llm in build-system
-    llm
-  ];
+  build-system = [ setuptools ];
 
   dependencies = [
     click
+    llm
     ollama
     pydantic
   ];
diff --git a/pkgs/development/python-modules/llm-openai-plugin/default.nix b/pkgs/development/python-modules/llm-openai-plugin/default.nix
index 7543a341f3c1..49fd64c6acd2 100644
--- a/pkgs/development/python-modules/llm-openai-plugin/default.nix
+++ b/pkgs/development/python-modules/llm-openai-plugin/default.nix
@@ -25,12 +25,10 @@ buildPythonPackage rec {
     hash = "sha256-UoUxCwR+qOUufHuS0gw6A5Q7sB77VO4HYuMjFGN7mhA=";
   };
 
-  build-system = [
-    setuptools
-    llm
-  ];
+  build-system = [ setuptools ];
 
   dependencies = [
+    llm
     openai
   ];
 
diff --git a/pkgs/development/python-modules/llm-openrouter/default.nix b/pkgs/development/python-modules/llm-openrouter/default.nix
index 9c576d88e536..ada713681c69 100644
--- a/pkgs/development/python-modules/llm-openrouter/default.nix
+++ b/pkgs/development/python-modules/llm-openrouter/default.nix
@@ -27,11 +27,11 @@ buildPythonPackage rec {
 
   build-system = [
     setuptools
-    llm
   ];
 
   dependencies = [
     httpx
+    llm
     openai
   ];
 
diff --git a/pkgs/development/python-modules/llm-pdf-to-images/default.nix b/pkgs/development/python-modules/llm-pdf-to-images/default.nix
index bdf5d4ae785f..fd39db4914dd 100644
--- a/pkgs/development/python-modules/llm-pdf-to-images/default.nix
+++ b/pkgs/development/python-modules/llm-pdf-to-images/default.nix
@@ -23,13 +23,13 @@ buildPythonPackage rec {
     hash = "sha256-UWtCPdKrGE93NNjCroct5fPhq1pWIkngXXtRb+BHm8k=";
   };
 
-  build-system = [
-    setuptools
+  build-system = [ setuptools ];
+
+  dependencies = [
     llm
+    pymupdf
   ];
 
-  dependencies = [ pymupdf ];
-
   nativeCheckInputs = [
     pytestCheckHook
     writableTmpDirAsHomeHook
diff --git a/pkgs/development/python-modules/llm-sentence-transformers/default.nix b/pkgs/development/python-modules/llm-sentence-transformers/default.nix
index a9a702d0fa07..db7439998e87 100644
--- a/pkgs/development/python-modules/llm-sentence-transformers/default.nix
+++ b/pkgs/development/python-modules/llm-sentence-transformers/default.nix
@@ -23,13 +23,11 @@ buildPythonPackage rec {
     hash = "sha256-FDDMItKFEYEptiL3EHKgKVxClqRU9RaM3uD3xP0F4OM=";
   };
 
-  build-system = [
-    setuptools
-    llm
-  ];
+  build-system = [ setuptools ];
 
   dependencies = [
     einops
+    llm
     sentence-transformers
   ];
 
diff --git a/pkgs/development/python-modules/llm-templates-fabric/default.nix b/pkgs/development/python-modules/llm-templates-fabric/default.nix
index 979f9f8bae0f..c966d21915ea 100644
--- a/pkgs/development/python-modules/llm-templates-fabric/default.nix
+++ b/pkgs/development/python-modules/llm-templates-fabric/default.nix
@@ -19,12 +19,9 @@ buildPythonPackage rec {
     hash = "sha256-tfkSjeT9WstUsNCtVr3fMzqELFCtfYphqf3xFGvHaV0=";
   };
 
-  build-system = [
-    setuptools
-    llm
-  ];
+  build-system = [ setuptools ];
 
-  dependencies = [ ];
+  dependencies = [ llm ];
 
   pythonImportsCheck = [ "llm_templates_fabric" ];
 
diff --git a/pkgs/development/python-modules/llm-templates-github/default.nix b/pkgs/development/python-modules/llm-templates-github/default.nix
index 58a78512959d..ccf0d937f05d 100644
--- a/pkgs/development/python-modules/llm-templates-github/default.nix
+++ b/pkgs/development/python-modules/llm-templates-github/default.nix
@@ -19,12 +19,9 @@ buildPythonPackage rec {
     hash = "sha256-SFXrvpKrvfIP0JmXQt6OZ52kne4AEtiggbshyac9XQc=";
   };
 
-  build-system = [
-    setuptools
-    llm
-  ];
+  build-system = [ setuptools ];
 
-  dependencies = [ ];
+  dependencies = [ llm ];
 
   pythonImportsCheck = [ "llm_templates_github" ];
 
diff --git a/pkgs/development/python-modules/llm-tools-datasette/default.nix b/pkgs/development/python-modules/llm-tools-datasette/default.nix
index 5229c71bb6ea..4320fa797a1e 100644
--- a/pkgs/development/python-modules/llm-tools-datasette/default.nix
+++ b/pkgs/development/python-modules/llm-tools-datasette/default.nix
@@ -23,10 +23,9 @@ buildPythonPackage rec {
     hash = "sha256-Us9bPk2qpTlgJqQ0Cl9QdeqW+h8j+pmnkriM0WXEyyA=";
   };
 
-  build-system = [
-    setuptools
-    llm
-  ];
+  build-system = [ setuptools ];
+
+  dependencies = [ llm ];
 
   nativeCheckInputs = [
     llm-echo
diff --git a/pkgs/development/python-modules/llm-tools-quickjs/default.nix b/pkgs/development/python-modules/llm-tools-quickjs/default.nix
index b8f934c5a5b6..ad447a01ade1 100644
--- a/pkgs/development/python-modules/llm-tools-quickjs/default.nix
+++ b/pkgs/development/python-modules/llm-tools-quickjs/default.nix
@@ -23,13 +23,13 @@ buildPythonPackage rec {
     hash = "sha256-Si3VcHnRUj8Q/N8pRhltPOM6K64TX9DBH/u4WQxQJjQ=";
   };
 
-  build-system = [
-    setuptools
+  build-system = [ setuptools ];
+
+  dependencies = [
     llm
+    quickjs
   ];
 
-  dependencies = [ quickjs ];
-
   nativeCheckInputs = [
     llm-echo
     pytestCheckHook
diff --git a/pkgs/development/python-modules/llm-tools-simpleeval/default.nix b/pkgs/development/python-modules/llm-tools-simpleeval/default.nix
index 50a9a3f9ba24..06b5a31f8ea5 100644
--- a/pkgs/development/python-modules/llm-tools-simpleeval/default.nix
+++ b/pkgs/development/python-modules/llm-tools-simpleeval/default.nix
@@ -23,13 +23,13 @@ buildPythonPackage rec {
     hash = "sha256-IOmYu7zoim7Co/xIm5VLaGkCPI0o+2Nb2Pu3U2fH0BU=";
   };
 
-  build-system = [
-    setuptools
+  build-system = [ setuptools ];
+
+  dependencies = [
     llm
+    simpleeval
   ];
 
-  dependencies = [ simpleeval ];
-
   nativeCheckInputs = [
     llm-echo
     pytestCheckHook
diff --git a/pkgs/development/python-modules/llm-tools-sqlite/default.nix b/pkgs/development/python-modules/llm-tools-sqlite/default.nix
index 283084b8efc0..494c4c5994e5 100644
--- a/pkgs/development/python-modules/llm-tools-sqlite/default.nix
+++ b/pkgs/development/python-modules/llm-tools-sqlite/default.nix
@@ -22,10 +22,9 @@ buildPythonPackage rec {
     hash = "sha256-VAmK4cXzZWTWCU92TwMdhNJPvYPZ88t5BZe8vo60SZY=";
   };
 
-  build-system = [
-    setuptools
-    llm
-  ];
+  build-system = [ setuptools ];
+
+  dependencies = [ llm ];
 
   nativeCheckInputs = [
     llm-echo
diff --git a/pkgs/development/python-modules/llm-venice/default.nix b/pkgs/development/python-modules/llm-venice/default.nix
index 8885b55595ee..df24b6a20967 100644
--- a/pkgs/development/python-modules/llm-venice/default.nix
+++ b/pkgs/development/python-modules/llm-venice/default.nix
@@ -19,12 +19,9 @@ buildPythonPackage rec {
     hash = "sha256-vsb3oXGr+2FDJnTwYomICfald1ptben28hAJ8ypKiBI=";
   };
 
-  build-system = [
-    setuptools
-    llm
-  ];
+  build-system = [ setuptools ];
 
-  dependencies = [ ];
+  dependencies = [ llm ];
 
   # Reaches out to the real API
   doCheck = false;
diff --git a/pkgs/development/python-modules/llm-video-frames/default.nix b/pkgs/development/python-modules/llm-video-frames/default.nix
index b519b37bcb24..1591ead64395 100644
--- a/pkgs/development/python-modules/llm-video-frames/default.nix
+++ b/pkgs/development/python-modules/llm-video-frames/default.nix
@@ -19,12 +19,9 @@ buildPythonPackage rec {
     hash = "sha256-brTyBymoFuvSQzsD/4aWzFGCrh3yEmWbpsUNGKT9dcU=";
   };
 
-  build-system = [
-    setuptools
-    llm
-  ];
+  build-system = [ setuptools ];
 
-  dependencies = [ ];
+  dependencies = [ llm ];
 
   pythonImportsCheck = [ "llm_video_frames" ];
 
diff --git a/pkgs/development/python-modules/symbex/default.nix b/pkgs/development/python-modules/symbex/default.nix
index 7790641ab4fc..47405f4b8223 100644
--- a/pkgs/development/python-modules/symbex/default.nix
+++ b/pkgs/development/python-modules/symbex/default.nix
@@ -36,9 +36,9 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    description = "Ask questions of LLM documentation using LLM";
-    homepage = "https://github.com/simonw/llm-docs";
-    changelog = "https://github.com/simonw/llm-docs/releases/tag/${version}/CHANGELOG.md";
+    description = "Find the Python code for specified symbols";
+    homepage = "https://github.com/simonw/symbex";
+    changelog = "https://github.com/simonw/symbex/releases/tag/${version}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ philiptaron ];
   };
