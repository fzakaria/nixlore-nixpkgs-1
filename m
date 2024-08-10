From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] khoj: 1.0.1 -> 1.20.2
Date: Sat, 10 Aug 2024 12:10:39 +0000
Message-ID: <333664.patch.a34e9b49f2f1@nixpkgs.nixlore.dev>
In-Reply-To: <333664@nixpkgs.nixlore.dev>
References: <333664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333664/commits/a34e9b49f2f14a1e2778811d92d37962529d2091
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kh/khoj/package.nix | 110 ++++++++++++++++++-------------
 1 file changed, 63 insertions(+), 47 deletions(-)

diff --git a/pkgs/by-name/kh/khoj/package.nix b/pkgs/by-name/kh/khoj/package.nix
index ad87e38fad32..aec472eadb4b 100644
--- a/pkgs/by-name/kh/khoj/package.nix
+++ b/pkgs/by-name/kh/khoj/package.nix
@@ -1,20 +1,21 @@
-{ lib
-, fetchFromGitHub
-, python3
-, postgresql
-, postgresqlTestHook
+{
+  lib,
+  fetchFromGitHub,
+  python3,
+  postgresql,
+  postgresqlTestHook,
 }:
 
 python3.pkgs.buildPythonApplication rec {
   pname = "khoj";
-  version = "1.0.1";
+  version = "1.20.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "debanjum";
     repo = "khoj";
-    tag = version;
-    hash = "sha256-lvOeYTrvW5MfhuJ3lj9n9TRlvpRwVP2vFeaEeJdqIec=";
+    rev = "refs/tags/${version}";
+    hash = "sha256-llVn9OR2EZvZsA0sRRSRqpqF3E67FkslQZeorya4hBA=";
   };
 
   env = {
@@ -28,65 +29,81 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   propagatedBuildInputs = with python3.pkgs; [
-    aiohttp
-    anyio
-    authlib
     beautifulsoup4
     dateparser
     defusedxml
-    django
     fastapi
-    google-auth
-    # gpt4all
-    gunicorn
-    httpx
-    itsdangerous
+    python-multipart
     jinja2
-    langchain
-    lxml
     openai
-    openai-whisper
-    pgvector
+    tiktoken
+    tenacity
+    magika
     pillow
-    psycopg2
     pydantic
-    pymupdf
-    python-multipart
     pyyaml
-    # rapidocr-onnxruntime
-    requests
     rich
     schedule
     sentence-transformers
-    stripe
-    tenacity
-    tiktoken
-    torch
+    einops
     transformers
-    tzdata
+    torch
     uvicorn
-  ];
-
-  nativeCheckInputs = with python3.pkgs; [
-    freezegun
-    factory-boy
-    pytest-xdist
-    trio
+    aiohttp
+    langchain
+    langchain-openai
+    langchain-community
+    requests
+    # Tenacity is duplicated in the upstream pyproject.toml file
+    anyio
+    pymupdf
+    django
+    authlib
+    # llama-cpp-python
+    itsdangerous
+    httpx
+    pgvector
+    psycopg2
+    lxml
+    tzdata
+    rapidocr-onnxruntime
+    openai-whisper
+    django-phonenumber-field
+    phonenumbers
+    markdownify
+    markdown-it-py
+    websockets
     psutil
-    pytest-django
-    pytestCheckHook
-  ] ++ [
-    (postgresql.withPackages (p: with p; [ pgvector ]))
-    postgresqlTestHook
+    huggingface-hub
+    apscheduler
+    pytz
+    cron-descriptor
+    # django_appscheduler
+    anthropic
+    docx2txt
   ];
 
+  nativeCheckInputs =
+    with python3.pkgs;
+    [
+      freezegun
+      factory-boy
+      pytest-xdist
+      trio
+      psutil
+      pytest-django
+      pytestCheckHook
+    ]
+    ++ [
+      (postgresql.withPackages (p: with p; [ pgvector ]))
+      postgresqlTestHook
+    ];
+
   preCheck = ''
     export HOME=$(mktemp -d)
   '';
 
-  pythonImportsCheck = [
-    "khoj"
-  ];
+  pythonImportsCheck = [ "khoj" ];
 
   disabledTests = [
     # Tests require network access
@@ -136,6 +153,5 @@ python3.pkgs.buildPythonApplication rec {
     changelog = "https://github.com/debanjum/khoj/releases/tag/${version}";
     license = licenses.agpl3Plus;
     maintainers = with maintainers; [ dit7ya ];
-    broken = true; # last successful build 2024-01-10
   };
 }
