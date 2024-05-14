From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.argilla: format with nixfmt
Date: Tue, 14 May 2024 21:38:29 +0000
Message-ID: <311753.patch.b8b69c7cee90@nixpkgs.nixlore.dev>
In-Reply-To: <311753@nixpkgs.nixlore.dev>
References: <311753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311753/commits/b8b69c7cee909df1354ab179786c9487759df43a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/argilla/default.nix        | 192 +++++++++---------
 1 file changed, 97 insertions(+), 95 deletions(-)

diff --git a/pkgs/development/python-modules/argilla/default.nix b/pkgs/development/python-modules/argilla/default.nix
index 101f7e228496..2d2e25a83ed5 100644
--- a/pkgs/development/python-modules/argilla/default.nix
+++ b/pkgs/development/python-modules/argilla/default.nix
@@ -1,63 +1,64 @@
-{ lib
-, aiofiles
-, aiosqlite
-, alembic
-, asyncpg
-, backoff
-, brotli-asgi
-, buildPythonPackage
-, cleanlab
-, datasets
-, deprecated
-, elasticsearch8
-, evaluate
-, factory-boy
-, faiss
-, fastapi
-, fetchFromGitHub
-, flyingsquid
-, greenlet
-, httpx
-, huggingface-hub
-, luqum
-, monotonic
-, numpy
-, openai
-, opensearch-py
-, packaging
-, pandas
-, passlib
-, peft
-, pgmpy
-, plotly
-, prodict
-, psutil
-, psycopg2
-, pydantic
-, pytest-asyncio
-, pytest-mock
-, pytestCheckHook
-, python-jose
-, python-multipart
-, pythonOlder
-, pythonRelaxDepsHook
-, pyyaml
-, rich
-, schedule
-, scikit-learn
-, sentence-transformers
-, seqeval
-, setuptools
-, smart-open
-, snorkel
-, spacy
-, spacy-transformers
-, sqlalchemy
-, tqdm
-, transformers
-, typer
-, uvicorn
-, wrapt
+{
+  lib,
+  aiofiles,
+  aiosqlite,
+  alembic,
+  asyncpg,
+  backoff,
+  brotli-asgi,
+  buildPythonPackage,
+  cleanlab,
+  datasets,
+  deprecated,
+  elasticsearch8,
+  evaluate,
+  factory-boy,
+  faiss,
+  fastapi,
+  fetchFromGitHub,
+  flyingsquid,
+  greenlet,
+  httpx,
+  huggingface-hub,
+  luqum,
+  monotonic,
+  numpy,
+  openai,
+  opensearch-py,
+  packaging,
+  pandas,
+  passlib,
+  peft,
+  pgmpy,
+  plotly,
+  prodict,
+  psutil,
+  psycopg2,
+  pydantic,
+  pytest-asyncio,
+  pytest-mock,
+  pytestCheckHook,
+  python-jose,
+  python-multipart,
+  pythonOlder,
+  pythonRelaxDepsHook,
+  pyyaml,
+  rich,
+  schedule,
+  scikit-learn,
+  sentence-transformers,
+  seqeval,
+  setuptools,
+  smart-open,
+  snorkel,
+  spacy,
+  spacy-transformers,
+  sqlalchemy,
+  tqdm,
+  transformers,
+  typer,
+  uvicorn,
+  wrapt,
 # , flair
 # , setfit
 # , spacy-huggingface-hub
@@ -87,13 +88,9 @@ buildPythonPackage rec {
     "wrapt"
   ];
 
-  build-system = [
-    setuptools
-  ];
+  build-system = [ setuptools ];
 
-  nativeBuildInputs = [
-    pythonRelaxDepsHook
-  ];
+  nativeBuildInputs = [ pythonRelaxDepsHook ];
 
   dependencies = [
     httpx
@@ -111,32 +108,39 @@ buildPythonPackage rec {
   ];
 
   passthru.optional-dependencies = {
-    server = [
-      aiofiles
-      aiosqlite
-      alembic
-      brotli-asgi
-      elasticsearch8
-      fastapi
-      greenlet
-      luqum
-      opensearch-py
-      passlib
-      psutil
-      python-jose
-      python-multipart
-      pyyaml
-      scikit-learn
-      smart-open
-      sqlalchemy
-      uvicorn
-    ] ++
-      elasticsearch8.optional-dependencies.async ++
-      uvicorn.optional-dependencies.standard ++
-      python-jose.optional-dependencies.cryptography ++
-      passlib.optional-dependencies.bcrypt;
-    postgresql = [ asyncpg psycopg2 ];
-    listeners = [ schedule prodict ];
+    server =
+      [
+        aiofiles
+        aiosqlite
+        alembic
+        brotli-asgi
+        elasticsearch8
+        fastapi
+        greenlet
+        luqum
+        opensearch-py
+        passlib
+        psutil
+        python-jose
+        python-multipart
+        pyyaml
+        scikit-learn
+        smart-open
+        sqlalchemy
+        uvicorn
+      ]
+      ++ elasticsearch8.optional-dependencies.async
+      ++ uvicorn.optional-dependencies.standard
+      ++ python-jose.optional-dependencies.cryptography
+      ++ passlib.optional-dependencies.bcrypt;
+    postgresql = [
+      asyncpg
+      psycopg2
+    ];
+    listeners = [
+      schedule
+      prodict
+    ];
     integrations = [
       cleanlab
       datasets
@@ -177,9 +181,7 @@ buildPythonPackage rec {
     factory-boy
   ] ++ lib.flatten (builtins.attrValues passthru.optional-dependencies);
 
-  disabledTestPaths = [
-    "tests/server/datasets/test_dao.py"
-  ];
+  disabledTestPaths = [ "tests/server/datasets/test_dao.py" ];
 
   meta = with lib; {
     description = "Open-source data curation platform for LLMs";
