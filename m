From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.unstructured: 0.18.31 -> 0.27.39 (#574291)
Date: Sat, 12 Dec 2026 17:56:42 +0000
Message-ID: <601445.patch.7b46a5c792a1@nixpkgs.nixlore.dev>
In-Reply-To: <601445@nixpkgs.nixlore.dev>
References: <601445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601445/commits/7b46a5c792a1793057ed7b578486460a94d7f4f1
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/unstructured/default.nix   | 295 ++++++------------
 1 file changed, 89 insertions(+), 206 deletions(-)

diff --git a/pkgs/development/python-modules/unstructured/default.nix b/pkgs/development/python-modules/unstructured/default.nix
index e936e156b501..422e6d8580f5 100644
--- a/pkgs/development/python-modules/unstructured/default.nix
+++ b/pkgs/development/python-modules/unstructured/default.nix
@@ -2,309 +2,192 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  symlinkJoin,
 
   # build-system
-  setuptools,
+  hatchling,
 
-  # core networking and async dependencies
-  anyio,
-  backoff,
-  certifi,
-  httpcore,
-  httpx,
-  h11,
-  nest-asyncio,
-  requests,
-  requests-toolbelt,
-  sniffio,
-  urllib3,
-
-  # core parsing and processing
+  # dependencies
   beautifulsoup4,
-  chardet,
+  certifi,
   charset-normalizer,
   emoji,
+  filelock,
   filetype,
   html5lib,
-  idna,
-  joblib,
-  # jsonpath-python,
-  nltk,
-  nltk-data,
-  olefile,
-  orderly-set,
-  python-dateutil,
+  installer,
+  langdetect,
+  lxml,
+  nh3,
+  numba,
+  numpy,
+  psutil,
   python-iso639,
   python-magic,
   python-oxmsg,
   rapidfuzz,
   regex,
-  soupsieve,
-  webencodings,
-
-  # core data handling
-  dataclasses-json,
-  deepdiff,
-  marshmallow,
-  mypy-extensions,
-  packaging,
-  typing-extensions,
-  typing-inspect,
-
-  # core system utilities
-  cffi,
-  cryptography,
-  psutil,
-  pycparser,
-  six,
+  requests,
+  spacy,
+  spacy-models,
   tqdm,
+  typing-extensions,
+  unstructured-client,
+  urllib3,
   wrapt,
 
-  # document format support
+  # optional-dependencies
+  google-cloud-vision,
   markdown,
+  msoffcrypto-tool,
+  openai-whisper,
+  openpyxl,
+  pandas,
+  pdf2image,
   pdfminer-six,
-  pdfplumber,
   # pi-heif,
   pikepdf,
   pypandoc,
   pypdf,
   python-docx,
-  unstructured-client,
-  # unstructured-pytesseract,
-  # optional dependencies
-  # csv
-  pytz,
-  tzdata,
-  # markdown
-  importlib-metadata,
-  zipp,
-  # pdf
-  opencv-python,
-  paddlepaddle,
-  pdf2image,
-  # unstructured-paddleocr,
-  # pptx
-  lxml,
-  pillow,
   python-pptx,
-  xlsxwriter,
-  # xslx
-  et-xmlfile,
-  networkx,
-  numpy,
-  numba,
-  openpyxl,
-  pandas,
-  xlrd,
-  # huggingface
-  langdetect,
-  sacremoses,
   sentencepiece,
+  tiktoken,
   torch,
   transformers,
-  # local-inference
   unstructured-inference,
-  # test dependencies
-  pytestCheckHook,
-  black,
-  coverage,
-  click,
-  freezegun,
-  # , label-studio-sdk
-  mypy,
-  pytest-cov-stub,
-  pytest-mock,
-  vcrpy,
-  grpcio,
+  # unstructured-pytesseract,
+  xlrd,
 }:
-let
-  version = "0.18.31";
 
-  # unstructured downloads these NLTK corpora at import time unless they are already on
-  # nltk.data.path, which fails in offline or read-only builds. Bundle them and register
-  # the directory in postPatch. It must be named "nltk_data": unstructured's resolver
-  # uses paths ending in "nltk_data" as-is and appends "/nltk_data" to any others.
-  nltkData = symlinkJoin {
-    name = "nltk_data";
-    paths = with nltk-data; [
-      averaged-perceptron-tagger-eng
-      punkt-tab
-    ];
-  };
-in
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "unstructured";
-  inherit version;
+  version = "0.27.39";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Unstructured-IO";
     repo = "unstructured";
-    tag = version;
-    hash = "sha256-2RGwuCVnoKkqYFVzW7nWuaB9B4IguKSfLO7u1qqAALk=";
+    tag = finalAttrs.version;
+    hash = "sha256-7mJKaUR64BgOBGJTe4kTfuxHqynY3bGdgouhe1uw8kM=";
   };
 
-  build-system = [ setuptools ];
-
+  # unstructured downloads the en_core_web_sm spaCy model into site-packages on first use
+  # unless it is already installed, which fails in the read-only store. The model is a
+  # dependency below, so turn the download off to get a clear error if it ever goes missing.
   postPatch = ''
-    substituteInPlace unstructured/nlp/tokenize.py \
-      --replace-fail 'import nltk' 'import nltk; nltk.data.path.append("${nltkData}")'
+    substituteInPlace unstructured/partition/utils/config.py \
+      --replace-fail '_get_bool("UNSTRUCTURED_SPACY_AUTO_INSTALL", True)' \
+                     '_get_bool("UNSTRUCTURED_SPACY_AUTO_INSTALL", False)'
   '';
 
+  build-system = [ hatchling ];
+
+  pythonRelaxDeps = [ "installer" ];
+
   dependencies = [
-    # Base dependencies
-    anyio
-    backoff
     beautifulsoup4
     certifi
-    cffi
-    chardet
     charset-normalizer
-    click
-    cryptography
-    dataclasses-json
-    deepdiff
     emoji
+    filelock
     filetype
-    h11
     html5lib
-    httpcore
-    httpx
-    idna
-    joblib
-    # jsonpath-python
+    installer
     langdetect
     lxml
-    marshmallow
-    mypy-extensions
-    nest-asyncio
-    nltk
+    nh3
     numba
     numpy
-    olefile
-    orderly-set
-    packaging
     psutil
-    pycparser
-    pypdf
-    python-dateutil
     python-iso639
     python-magic
     python-oxmsg
     rapidfuzz
     regex
     requests
-    requests-toolbelt
-    six
-    sniffio
-    soupsieve
+    spacy
+    spacy-models.en_core_web_sm
     tqdm
     typing-extensions
-    typing-inspect
     unstructured-client
     urllib3
-    webencodings
     wrapt
   ];
 
-  optional-dependencies = rec {
-    all-docs = csv ++ docx ++ epub ++ pdf ++ req-markdown ++ odt ++ org ++ pptx ++ xlsx;
-    csv = [
-      numpy
-      pandas
-      python-dateutil
-      pytz
-      tzdata
-    ];
-    docx = [
-      lxml
-      python-docx
-      typing-extensions
-    ];
+  optional-dependencies = lib.fix (self: {
+    csv = [ pandas ];
+    doc = self.docx;
+    docx = [ python-docx ];
     epub = [ pypandoc ];
-    req-markdown = [
-      importlib-metadata
-      markdown
-      zipp
-    ];
-    odt = [
-      lxml
-      pypandoc
-      python-docx
-      typing-extensions
-    ];
-    org = [
-      pypandoc
-    ];
-    paddleocr = [
-      opencv-python
-      # paddlepaddle # 3.12 not supported for now
-      pdf2image
-      # unstructured-paddleocr
-    ];
-    pdf = [
+    image = [
+      google-cloud-vision
       pdf2image
       pdfminer-six
-      pdfplumber
       # pi-heif
       pikepdf
       pypdf
       unstructured-inference
       # unstructured-pytesseract
     ];
-    pptx = [
-      lxml
-      pillow
-      python-pptx
-      xlsxwriter
+    md = [ markdown ];
+    odt = [
+      pypandoc
+      python-docx
     ];
+    org = [ pypandoc ];
+    pdf = self.image;
+    ppt = self.pptx;
+    pptx = [ python-pptx ];
+    rtf = [ pypandoc ];
+    rst = [ pypandoc ];
+    tsv = self.csv;
     xlsx = [
-      et-xmlfile
-      networkx
-      numpy
+      msoffcrypto-tool
       openpyxl
       pandas
       xlrd
     ];
+    audio = [ openai-whisper ];
+    all-docs = lib.unique (
+      self.audio
+      ++ self.csv
+      ++ self.docx
+      ++ self.epub
+      ++ self.image
+      ++ self.md
+      ++ self.odt
+      ++ self.org
+      ++ self.pptx
+      ++ self.rtf
+      ++ self.rst
+      ++ self.xlsx
+    );
+    chunking-tokens = [ tiktoken ];
     huggingface = [
-      langdetect
-      sacremoses
       sentencepiece
       torch
       transformers
     ];
-  };
+    local-inference = self.all-docs;
+    # paddleocr: unstructured-paddleocr is not packaged
+  });
 
   pythonImportsCheck = [
     "unstructured"
-    # exercises the bundled NLTK corpora lookup, so the build catches an attempted download
     "unstructured.nlp.tokenize"
+    "unstructured.partition.auto"
   ];
 
-  # the import-time NLTK download is handled via nltkData above, but the test suite has
-  # further offline/data requirements that are not yet verified, so keep it disabled.
+  # The test suite needs network access, example documents and many unpackaged
+  # dependencies (unstructured-pytesseract, langdetect-rs, pip-licenses, ...).
   doCheck = false;
 
-  nativeCheckInputs = [
-    pytestCheckHook
-    black
-    coverage
-    click
-    freezegun
-    mypy
-    pytest-cov-stub
-    pytest-mock
-    vcrpy
-    grpcio
-  ];
-
   meta = {
     description = "Open source libraries and APIs to build custom preprocessing pipelines for labeling, training, or production machine learning pipelines";
-    mainProgram = "unstructured-ingest";
+    mainProgram = "unstructured";
     homepage = "https://github.com/Unstructured-IO/unstructured";
-    changelog = "https://github.com/Unstructured-IO/unstructured/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/Unstructured-IO/unstructured/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ happysalada ];
   };
-}
+})
