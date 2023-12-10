From: "paretoOptimalDev" <pareto.optimal@mailfence.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] WIP address review comments
Date: Sun, 10 Dec 2023 02:37:28 +0000
Message-ID: <273251.patch.e201a3d5c380@nixpkgs.nixlore.dev>
In-Reply-To: <273251@nixpkgs.nixlore.dev>
References: <273251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273251/commits/e201a3d5c38028dbae371993f3276ba1c1c31672
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index/default.nix    | 61 +++++++++++++++----
 1 file changed, 49 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index/default.nix b/pkgs/development/python-modules/llama-index/default.nix
index 2fd80c3b4516..59488c9448b6 100644
--- a/pkgs/development/python-modules/llama-index/default.nix
+++ b/pkgs/development/python-modules/llama-index/default.nix
@@ -7,6 +7,22 @@
 , dataclasses-json
 , httpx
 , openai
+, langchain
+, tiktoken
+, typing-extensions
+, typing-inspect
+, requests
+, asyncpg
+, pgvector
+# , psycopg-binary
+, optimum
+, sentencepiece
+, guidance
+# , lm-format-enforcer
+, jsonpath-ng
+, rank-bm25
+, scikit-learn
+, spacy
 , deprecated
 , tenacity
 , numpy
@@ -19,12 +35,13 @@
 , torch
 , nltk
 , aiostream
+, aiohttp
 }:
 
 buildPythonPackage rec {
   pname = "llama-index";
   version = "0.9.13";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "run-llama";
@@ -35,27 +52,47 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [ python.pkgs.poetry-core ];
 
+  # TODO enable tests with pytestCheckHook and pythonImportsCheck.
+https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md#testing-python-packages-testing-python-packages
+
   propagatedBuildInputs = [
-    pydantic
+    sqlalchemy
+    beautifulsoup4
     dataclasses-json
-    httpx
-    openai
     deprecated
-    tenacity
-    numpy
-    beautifulsoup4
-    pandas
     fsspec
+    httpx
+    langchain # optional
     nest-asyncio
-    sqlalchemy
-    transformers
-    torch
     nltk
+    numpy
+    openai
+    pandas
+    python
+    tenacity
+    tiktoken
+    typing-extensions
+    typing-inspect
+    requests
+    asyncpg # optional
+    pgvector # optional
+    # psycopg-binary # not in nixpkgs yet
+    optimum # optional
+    sentencepiece # optional
+    transformers # optional
+    guidance # optional
+    # lm-format-enforcer # not in nixpkgs yet
+    jsonpath-ng # optional
+    rank-bm25 # optional
+    scikit-learn # optional
+    spacy # optional
     aiostream
+    aiohttp
+
   ];
 
   meta = with lib; {
-    description = "LlamaIndex (formerly GPT Index) is a data framework for your LLM applications ";
+    description = "Interface between LLMs and your data";
     homepage = "https://github.com/run-llama/llama_index";
     license = licenses.mit;
     maintainers = with maintainers; [ paretoOptimalDev ];
