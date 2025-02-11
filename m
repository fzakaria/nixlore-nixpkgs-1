From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.shiny: fix build
Date: Tue, 11 Feb 2025 21:59:12 +0000
Message-ID: <381293.patch.813d065adb7d@nixpkgs.nixlore.dev>
In-Reply-To: <381293@nixpkgs.nixlore.dev>
References: <381293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381293/commits/813d065adb7d28076c1649a9761777dae5e38108
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/shiny/default.nix          | 49 ++++++++++++++++++-
 1 file changed, 48 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/shiny/default.nix b/pkgs/development/python-modules/shiny/default.nix
index 30aab3785a67..07d667fcc20d 100644
--- a/pkgs/development/python-modules/shiny/default.nix
+++ b/pkgs/development/python-modules/shiny/default.nix
@@ -3,21 +3,34 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  setuptools-scm,
 
   appdirs,
   asgiref,
   click,
   htmltools,
+  libsass,
   linkify-it-py,
   markdown-it-py,
   mdit-py-plugins,
+  narwhals,
+  orjson,
+  packaging,
+  prompt-toolkit,
   python-multipart,
   questionary,
   starlette,
+  typing-extensions,
   uvicorn,
   watchfiles,
   websockets,
 
+  anthropic,
+  cacert,
+  google-generativeai,
+  langchain-core,
+  ollama,
+  openai,
   pytestCheckHook,
   pytest-asyncio,
   pytest-playwright,
@@ -25,6 +38,7 @@
   pytest-timeout,
   pytest-rerunfailures,
   pandas,
+  polars,
 }:
 
 buildPythonPackage rec {
@@ -39,7 +53,11 @@ buildPythonPackage rec {
     hash = "sha256-8bo2RHuIP7X7EaOlHd+2m4XU287owchAwiqPnpjKFjI=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
   dependencies = [
     appdirs
     asgiref
@@ -48,16 +66,35 @@ buildPythonPackage rec {
     linkify-it-py
     markdown-it-py
     mdit-py-plugins
+    narwhals
+    orjson
+    packaging
+    prompt-toolkit
     python-multipart
     questionary
+    setuptools
     starlette
+    typing-extensions
     uvicorn
     watchfiles
     websockets
   ];
 
+  optional-dependencies = {
+    theme = [
+      libsass
+      # FIXME package brand-yml
+    ];
+  };
+
   pythonImportsCheck = [ "shiny" ];
+
   nativeCheckInputs = [
+    anthropic
+    google-generativeai
+    langchain-core
+    ollama
+    openai
     pytestCheckHook
     pytest-asyncio
     pytest-playwright
@@ -65,6 +102,16 @@ buildPythonPackage rec {
     pytest-timeout
     pytest-rerunfailures
     pandas
+    polars
+  ] ++ lib.flatten (lib.attrValues optional-dependencies);
+
+  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+
+  disabledTests = [
+    # ValueError: A tokenizer is required to impose `token_limits` on messages
+    "test_chat_message_trimming"
+    # https://github.com/posit-dev/py-shiny/pull/1791
+    "test_as_ollama_message"
   ];
 
   meta = {
