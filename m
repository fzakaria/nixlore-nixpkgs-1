From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python311Packages.unstructured-client: init at 0.22.0
Date: Sun, 31 Mar 2024 13:53:50 +0000
Message-ID: <300481.patch.05ae033d2d52@nixpkgs.nixlore.dev>
In-Reply-To: <300481@nixpkgs.nixlore.dev>
References: <300481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/300481/commits/05ae033d2d527c79c4f2d389b26cef410ead2018
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unstructured-client: fix dateutil ref

unstructured-client: fixes

unstructured-client: fixes

unstructured-client: fixes

unstructured-client: fixes

python311Packages.unstructured: update-dependency list

unstructured: fixes

unstructured-client: fixes
---
 .../unstructured-client/default.nix           |  77 ++++++++++
 .../python-modules/unstructured/default.nix   | 143 +++++++++++++-----
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 184 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/development/python-modules/unstructured-client/default.nix

diff --git a/pkgs/development/python-modules/unstructured-client/default.nix b/pkgs/development/python-modules/unstructured-client/default.nix
new file mode 100644
index 000000000000..f2cdd179a65c
--- /dev/null
+++ b/pkgs/development/python-modules/unstructured-client/default.nix
@@ -0,0 +1,77 @@
+{ lib
+, buildPythonPackage
+, fetchFromGitHub
+, setuptools
+, certifi
+, charset-normalizer
+, dataclasses-json
+, deepdiff
+, idna
+, jsonpath-python
+, marshmallow
+, mypy-extensions
+, packaging
+, pypdf
+, python-dateutil
+, requests
+, six
+, typing-inspect
+, typing-extensions
+, urllib3
+, pytestCheckHook
+, requests-mock
+}:
+
+buildPythonPackage rec {
+  pname = "unstructured-python-client";
+  version = "0.22.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Unstructured-IO";
+    repo = "unstructured-python-client";
+    rev = "v${version}";
+    hash = "sha256-C3kpDD+EA1jJurZpGV0nVFqcwEOz4Daem8p2HKDR9gA=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    certifi
+    charset-normalizer
+    dataclasses-json
+    deepdiff
+    idna
+    jsonpath-python
+    marshmallow
+    mypy-extensions
+    packaging
+    pypdf
+    python-dateutil
+    requests
+    six
+    typing-inspect
+    typing-extensions
+    urllib3
+  ];
+
+  # tests do network access, 50% fail
+  doCheck = false;
+
+  pythonImportsCheck = [ "unstructured_client" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    requests-mock
+  ];
+
+  meta = with lib; {
+    description = "A Python client for the Unstructured hosted API";
+    homepage = "https://github.com/Unstructured-IO/unstructured-python-client";
+    changelog = "https://github.com/Unstructured-IO/unstructured-python-client/blob/${src.rev}/RELEASES.md";
+    license = licenses.mit;
+    maintainers = with maintainers; [ happysalada ];
+  };
+}
diff --git a/pkgs/development/python-modules/unstructured/default.nix b/pkgs/development/python-modules/unstructured/default.nix
index 9c5a39aa7175..c4132fb140a1 100644
--- a/pkgs/development/python-modules/unstructured/default.nix
+++ b/pkgs/development/python-modules/unstructured/default.nix
@@ -4,24 +4,38 @@
 # propagated build inputs
 , chardet
 , filetype
+, python-magic
 , lxml
-, msg-parser
 , nltk
-, openpyxl
+, tabulate
+, requests
+, beautifulsoup4
+, emoji
+, dataclasses-json
+, python-iso639
+, langdetect
+, numpy
+, rapidfuzz
+, backoff
+, typing-extensions
+, unstructured-client
+, wrapt
+# optional-dependencies
 , pandas
+, python-docx
+, pypandoc
+, markdown
+, msg-parser
+, onnx
 , pdf2image
 , pdfminer-six
-, pillow
-, pypandoc
-, python-docx
+, pikepdf
+, pillow-heif
+, pypdf
 , python-pptx
-, python-magic
-, markdown
-, requests
-, tabulate
+, openpyxl
 , xlrd
-# optional-dependencies
-, langdetect
+, networkx
 , sacremoses
 , sentencepiece
 , torch
@@ -57,28 +71,81 @@
 }:
 let
   version = "0.13.0";
+  csv = [ pandas ];
+  tsv = csv;
+  doc = [ python-docx ];
+  docx = doc;
+  epub = [ pypandoc ];
+  md = [ markdown ];
+  msg = [ msg-parser ];
+  odt = [ python-docx pypandoc ];
+  # paddleocr = [ unstructured.paddleocr ];
+  org = [ pypandoc ];
+  rtf = org;
+  rst = org;
+  image = [
+    onnx
+    pdf2image
+    pdfminer-six
+    pikepdf
+    pillow-heif
+    pypdf
+    unstructured-inference
+    # unstructured.pytessseract
+  ];
+  pdf = image;
+  pptx = [ python-pptx ];
+  ppt = pptx;
+  xlsx = [ openpyxl pandas xlrd networkx ];
+  all-docs = [ csv docx epub image md msg odt org pdf pptx xlsx ];
   optional-dependencies = {
-    huggingflace = [
-      langdetect
-      sacremoses
-      sentencepiece
-      torch
-      transformers
-    ];
-    local-inference = [ unstructured-inference ];
-    s3 = [ s3fs fsspec ];
+    inherit csv doc docx epub image md msg odt org pdf ppt pptx rtf rst tsv xlsx all-docs;
+    # data ingest
+    # airtable = []
+    # astra = []
     azure = [ adlfs fsspec ];
+    # azure-cognitive-search = []
+    # biomed = []
+    # box = []
+    # chroma = []
+    # clarifai = []
+    confluence = [ atlassian-python-api ];
+    # delta-table = []
     discord = [ ]; # discord-py
+    dropbox = []; # dropboxdrivefs fsspec
+    elasticsearch = [ elasticsearch8 jq ];
+    gcs = []; # gcsfs fsspec
     github = [ pygithub ];
     gitlab = [ python-gitlab ];
+    google-drive = [ google-api-python-client ];
+    # hubspot = []
+    # jira = []
+    # mongodb = []
+    # notion = []
+    # onedrive = []
+    # opensearch = []
+    # outlook = []
+    # pinecone = []
+    # postgres = []
+    # qdrant = []
     reddit = [ praw ];
+    s3 = [ s3fs fsspec ];
+    # sharepoint = []
+    # salesforce = []
+    # sftp = []
     slack = [ slack-sdk ];
     wikipedia = [ wikipedia ];
-    google-drive = [ google-api-python-client ];
-    gcs = []; # gcsfs fsspec
-    elasticsearch = [ elasticsearch8 jq ];
-    dropbox = []; # dropboxdrivefs fsspec
-    confluence = [ atlassian-python-api ];
+    # weaviate = []
+
+    # all legacy requirements
+    huggingface = [
+      langdetect
+      sacremoses
+      sentencepiece
+      torch
+      transformers
+    ];
+    local-inference = all-docs;
   };
 in
 buildPythonPackage {
@@ -96,22 +163,22 @@ buildPythonPackage {
   propagatedBuildInputs = [
     chardet
     filetype
+    python-magic
     lxml
-    msg-parser
     nltk
-    openpyxl
-    pandas
-    pdf2image
-    pdfminer-six
-    pillow
-    pypandoc
-    python-docx
-    python-pptx
-    python-magic
-    markdown
-    requests
     tabulate
-    xlrd
+    requests
+    beautifulsoup4
+    emoji
+    dataclasses-json
+    python-iso639
+    langdetect
+    numpy
+    rapidfuzz
+    backoff
+    typing-extensions
+    unstructured-client
+    wrapt
   ];
 
   pythonImportsCheck = [ "unstructured" ];
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4b0ef8ce9fa4..70ce8d4236de 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16220,6 +16220,8 @@ self: super: with self; {
 
   unstructured-api-tools = callPackage ../development/python-modules/unstructured-api-tools { };
 
+  unstructured-client = callPackage ../development/python-modules/unstructured-client { };
+
   unstructured-inference = callPackage ../development/python-modules/unstructured-inference { };
 
   untangle = callPackage ../development/python-modules/untangle { };
