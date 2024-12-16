From: "happysalada" <raphael@megzari.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] unstructured-api: 0.0.61 -> 0.0.82
Date: Mon, 16 Dec 2024 15:47:33 +0000
Message-ID: <365635.patch.9876b50f6200@nixpkgs.nixlore.dev>
In-Reply-To: <365635@nixpkgs.nixlore.dev>
References: <365635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365635/commits/9876b50f6200e094f59826ab3dbf76f54b50bf00
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/unstructured-api/default.nix | 136 ++++++++++++++++++++--
 1 file changed, 128 insertions(+), 8 deletions(-)

diff --git a/pkgs/servers/unstructured-api/default.nix b/pkgs/servers/unstructured-api/default.nix
index 2e15a8325046..5f323fdd3053 100644
--- a/pkgs/servers/unstructured-api/default.nix
+++ b/pkgs/servers/unstructured-api/default.nix
@@ -13,20 +13,140 @@ let
     packages:
     with packages;
     [
-      unstructured-api-tools
-      unstructured
-      pydantic
+      aiofiles
+      annotated-types
+      antlr4-python3-runtime
+      anyio
+      backoff
+      beautifulsoup4
+      cachetools
+      certifi
+      cffi
+      chardet
+      charset-normalizer
       click
+      coloredlogs
+      contourpy
+      cryptography
+      cycler
+      dataclasses-json
+      deprecated
+      effdet
+      emoji
+      et-xmlfile
+      eval-type-backport
+      fastapi
+      filelock
+      filetype
+      flatbuffers
+      fonttools
+      fsspec
+      google-api-core
+      google-auth
+      google-cloud-vision
+      googleapis-common-protos
+      grpcio
+      grpcio-status
+      h11
+      html5lib
+      httpcore
+      httpx
+      huggingface-hub
+      humanfriendly
+      idna
+      iopath
+      jinja2
+      joblib
+      jsonpath
+      kiwisolver
+      langdetect
+      layoutparser
+      lxml
+      markdown
+      markupsafe
+      marshmallow
+      matplotlib
+      mpmath
+      mypy-extensions
+      nest-asyncio
+      networkx
+      nltk
+      numpy
+      olefile
+      omegaconf
+      onnx
+      onnxruntime
+      opencv-python
+      openpyxl
+      packaging
+      pandas
+      pdf2image
+      pdfminer-six
+      pdfplumber
+      # pi-heif
+      pikepdf
+      pillow
+      portalocker
+      proto-plus
+      protobuf
+      psutil
+      pyasn1
+      pyasn1-modules
+      pycocotools
+      pycparser
+      pycryptodome
+      pydantic
+      pydantic-core
+      pypandoc
+      pyparsing
+      pypdf
+      # pypdfium2
+      python-dateutil
+      python-docx
+      # python-iso639
+      python-magic
+      python-multipart
+      # python-oxmsg
+      python-pptx
+      pytz
+      pyyaml
+      rapidfuzz
       ratelimit
+      regex
       requests
-      pypdf
-      pycryptodome
+      requests-toolbelt
+      rsa
       safetensors
+      scipy
+      six
+      sniffio
+      soupsieve
+      starlette
+      sympy
+      timm
+      tokenizers
+      torch
+      torchvision
+      tqdm
+      transformers
+      typing-extensions
+      typing-inspect
+      tzdata
+      unstructured
+      # unstructured-client
+      unstructured-inference
+      # unstructured-pytesseract
+      urllib3
       uvicorn
+      webencodings
+      wrapt
+      xlrd
+      xlsxwriter
     ]
-    ++ packages.unstructured.optional-dependencies.local-inference
+    ++ google-api-core.optional-dependencies.grpc
+    ++ unstructured.optional-dependencies.all-docs
   );
-  version = "0.0.61";
+  version = "0.0.82";
   unstructured_api_nltk_data = symlinkJoin {
     name = "unstructured_api_nltk_data";
 
@@ -44,7 +164,7 @@ stdenvNoCC.mkDerivation {
     owner = "Unstructured-IO";
     repo = "unstructured-api";
     rev = version;
-    hash = "sha256-Ucd+SKIES9E5WgKJjg8Vihjc1hMrJ9e956Sb7QlQea8=";
+    hash = "sha256-mvcARpewqC25x3ZdpM8QB7SjbqGoBL/rtxi90KdKdO8=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
