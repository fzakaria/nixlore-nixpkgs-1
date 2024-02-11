From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/12] python311Packages.litellm: 1.23.0 -> 1.23.9
Date: Sun, 11 Feb 2024 10:05:28 +0000
Message-ID: <287983.patch.777188914f6d@nixpkgs.nixlore.dev>
In-Reply-To: <287983@nixpkgs.nixlore.dev>
References: <287983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287983/commits/777188914f6dee812dffefc33a44b38f0aef2a94
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/BerriAI/litellm/compare/refs/tags/v1.23.0...v1.23.9

Changelog: https://github.com/BerriAI/litellm/releases/tag/v1.23.9
---
 .../python-modules/litellm/default.nix        | 78 ++++++++++++++-----
 1 file changed, 59 insertions(+), 19 deletions(-)

diff --git a/pkgs/development/python-modules/litellm/default.nix b/pkgs/development/python-modules/litellm/default.nix
index d34dece547a9..e15ddf71a009 100644
--- a/pkgs/development/python-modules/litellm/default.nix
+++ b/pkgs/development/python-modules/litellm/default.nix
@@ -1,31 +1,48 @@
 { lib
+, aiohttp
+, apscheduler
+, azure-identity
+, azure-keyvault-secrets
+, backoff
 , buildPythonPackage
+, click
+, fastapi
+, fastapi-sso
 , fetchFromGitHub
-, poetry-core
+, google-cloud-kms
+, gunicorn
 , importlib-metadata
+, jinja2
 , openai
+, orjson
+, poetry-core
+, prisma
+, pyjwt
 , python-dotenv
+, python-multipart
+, pythonOlder
+, pyyaml
+, requests
+, resend
+, rq
+, streamlit
 , tiktoken
 , tokenizers
-, click
-, jinja2
-, certifi
-, appdirs
-, aiohttp
+, uvicorn
 }:
-let
-  version = "1.23.0";
-in
-buildPythonPackage {
+
+buildPythonPackage rec {
   pname = "litellm";
-  inherit version;
+  version = "1.23.9";
   pyproject = true;
 
+  disabled = pythonOlder "3.8";
+
   src = fetchFromGitHub {
     owner = "BerriAI";
     repo = "litellm";
     rev = "refs/tags/v${version}";
-    hash = "sha256-Pl3Fet0TvGrNHNw4ssUMqa+UhzBYgqTydNfD96TeY7I=";
+    hash = "sha256-5VqYo9JhRwtPnk0z7w7jFKN8/E2JhZ50Zi4HgbFiyhE=";
   };
 
   postPatch = ''
@@ -37,18 +54,41 @@ buildPythonPackage {
   ];
 
   propagatedBuildInputs = [
+    aiohttp
+    click
+    importlib-metadata
+    jinja2
     openai
+    requests
     python-dotenv
     tiktoken
-    importlib-metadata
     tokenizers
-    click
-    jinja2
-    certifi
-    appdirs
-    aiohttp
   ];
 
+  passthru.optional-dependencies = {
+    proxy = [
+      apscheduler
+      backoff
+      fastapi
+      fastapi-sso
+      gunicorn
+      orjson
+      pyjwt
+      python-multipart
+      pyyaml
+      rq
+      uvicorn
+    ];
+    extra_proxy = [
+      azure-identity
+      azure-keyvault-secrets
+      google-cloud-kms
+      prisma
+      resend
+      streamlit
+    ];
+  };
+
   # the import check phase fails trying to do a network request to openai
   # pythonImportsCheck = [ "litellm" ];
 
@@ -58,8 +98,8 @@ buildPythonPackage {
   meta = with lib; {
     description = "Use any LLM as a drop in replacement for gpt-3.5-turbo. Use Azure, OpenAI, Cohere, Anthropic, Ollama, VLLM, Sagemaker, HuggingFace, Replicate (100+ LLMs)";
     homepage = "https://github.com/BerriAI/litellm";
-    license = licenses.mit;
     changelog = "https://github.com/BerriAI/litellm/releases/tag/v${version}";
+    license = licenses.mit;
     maintainers = with maintainers; [ happysalada ];
   };
 }
