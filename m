From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: 0.3.35 -> 0.4.3
Date: Wed, 20 Nov 2024 11:40:24 +0000
Message-ID: <357540.patch.6416e8b57085@nixpkgs.nixlore.dev>
In-Reply-To: <357540@nixpkgs.nixlore.dev>
References: <357540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/357540/commits/6416e8b57085ce9af0d7aeae9ee51e9e23acb67f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/open-webui/open-webui/compare/v0.3.35..v0.4.3

Intermediary diffs:
- https://github.com/open-webui/open-webui/compare/v0.4.2..v0.4.3
- https://github.com/open-webui/open-webui/compare/v0.4.1..v0.4.2
- https://github.com/open-webui/open-webui/compare/v0.4.0..v0.4.1
- https://github.com/open-webui/open-webui/compare/v0.3.35..v0.4.0

Changelogs:
- https://github.com/open-webui/open-webui/releases/tag/v0.4.3
- https://github.com/open-webui/open-webui/releases/tag/v0.4.2
- https://github.com/open-webui/open-webui/releases/tag/v0.4.1
- https://github.com/open-webui/open-webui/releases/tag/v0.4.0
---
 pkgs/by-name/op/open-webui/package.nix | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index d743dda45176..89ce2edf1547 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -2,24 +2,24 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  python311,
+  python312,
   nixosTests,
 }:
 let
   pname = "open-webui";
-  version = "0.3.35";
+  version = "0.4.3";
 
   src = fetchFromGitHub {
     owner = "open-webui";
     repo = "open-webui";
     rev = "refs/tags/v${version}";
-    hash = "sha256-H46qoOEajPKRU/Lbd6r7r0vRjWSd7uGoA0deaDv6HSw=";
+    hash = "sha256-OVj7yAHN3XMeqTa1oZIxEz9cwt4kW1ng+bwD44y/qQA=";
   };
 
   frontend = buildNpmPackage {
     inherit pname version src;
 
-    npmDepsHash = "sha256-ohWSfwZfC/jfOpnNSqsvMyYnukk3Xa3Tq32PAl8Ds60=";
+    npmDepsHash = "sha256-qT7oqOZSZjicsFnd7nsnGvW5ifAV16Ah/fPSaKlf7fw=";
 
     # Disabling `pyodide:fetch` as it downloads packages during `buildPhase`
     # Until this is solved, running python packages from the browser will not work.
@@ -41,7 +41,7 @@ let
     '';
   };
 in
-python311.pkgs.buildPythonApplication rec {
+python312.pkgs.buildPythonApplication rec {
   inherit pname version src;
   pyproject = true;
 
@@ -61,7 +61,8 @@ python311.pkgs.buildPythonApplication rec {
     "pytest-docker"
   ];
 
-  dependencies = with python311.pkgs; [
+  dependencies = with python312.pkgs; [
+    aiocache
     aiohttp
     alembic
     anthropic
@@ -86,22 +87,24 @@ python311.pkgs.buildPythonApplication rec {
     flask-cors
     fpdf2
     ftfy
-    qdrant-client
     google-generativeai
     googleapis-common-protos
     langchain
     langchain-chroma
     langchain-community
     langfuse
+    ldap3
     markdown
     nltk
     openai
     opencv-python-headless
     openpyxl
+    opensearch-py
     pandas
     passlib
     peewee
     peewee-migrate
+    pgvector
     psutil
     psycopg2-binary
     pydub
@@ -119,21 +122,22 @@ python311.pkgs.buildPythonApplication rec {
     python-socketio
     pytube
     pyxlsb
+    qdrant-client
     rank-bm25
     rapidocr-onnxruntime
     redis
     requests
     sentence-transformers
+    soundfile
     tiktoken
     unstructured
     uvicorn
     validators
-    xhtml2pdf
     xlrd
     youtube-transcript-api
   ];
 
-  build-system = with python311.pkgs; [ hatchling ];
+  build-system = with python312.pkgs; [ hatchling ];
 
   pythonImportsCheck = [ "open_webui" ];
 
@@ -144,11 +148,11 @@ python311.pkgs.buildPythonApplication rec {
   };
 
   meta = {
+    changelog = "https://github.com/open-webui/open-webui/blob/${src.rev}/CHANGELOG.md";
     description = "Comprehensive suite for LLMs with a user-friendly WebUI";
     homepage = "https://github.com/open-webui/open-webui";
-    changelog = "https://github.com/open-webui/open-webui/blob/${src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ shivaraj-bh ];
     mainProgram = "open-webui";
+    maintainers = with lib.maintainers; [ shivaraj-bh ];
   };
 }
