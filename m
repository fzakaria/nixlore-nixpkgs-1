From: =?utf-8?q?Edward_Tj=C3=B6rnhammar?= <ed@cflags.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.haystack-ai: init at 2.2.3
Date: Wed, 26 Jun 2024 11:10:22 +0000
Message-ID: <322625.patch.368f4c41f80c@nixpkgs.nixlore.dev>
In-Reply-To: <322625@nixpkgs.nixlore.dev>
References: <322625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322625/commits/368f4c41f80c1465e0352c842192cb05ad208784
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In effect: python3Packages.{farm-haystack => haystack-ai}

Co-Authored-By: happysalada <raphael@megzari.com>
---
 .../python-modules/farm-haystack/default.nix  | 272 ------------------
 .../python-modules/haystack-ai/default.nix    | 272 ++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   4 +-
 4 files changed, 275 insertions(+), 274 deletions(-)
 delete mode 100644 pkgs/development/python-modules/farm-haystack/default.nix
 create mode 100644 pkgs/development/python-modules/haystack-ai/default.nix

diff --git a/pkgs/development/python-modules/farm-haystack/default.nix b/pkgs/development/python-modules/farm-haystack/default.nix
deleted file mode 100644
index f2139a61bc25..000000000000
--- a/pkgs/development/python-modules/farm-haystack/default.nix
+++ /dev/null
@@ -1,272 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  hatchling,
-  boilerpy3,
-  events,
-  httpx,
-  jsonschema,
-  lazy-imports,
-  more-itertools,
-  networkx,
-  pandas,
-  pillow,
-  platformdirs,
-  posthog,
-  prompthub-py,
-  pydantic,
-  quantulum3,
-  rank-bm25,
-  requests,
-  requests-cache,
-  scikit-learn,
-  sseclient-py,
-  tenacity,
-  tiktoken,
-  tqdm,
-  transformers,
-  openai-whisper,
-  boto3,
-  botocore,
-  # , beir
-  selenium,
-  coverage,
-  dulwich,
-  # , jupytercontrib
-  mkdocs,
-  mypy,
-  pre-commit,
-  psutil,
-  # , pydoc-markdown
-  pylint,
-  pytest,
-  pytest-asyncio,
-  pytest-cov,
-  # , pytest-custom-exit-code
-  python-multipart,
-  reno,
-  responses,
-  toml,
-  tox,
-  watchdog,
-  elastic-transport,
-  elasticsearch,
-  # , azure-ai-formrecognizer
-  beautifulsoup4,
-  markdown,
-  python-docx,
-  python-frontmatter,
-  python-magic,
-  tika,
-  black,
-  huggingface-hub,
-  sentence-transformers,
-  mlflow,
-  rapidfuzz,
-  scipy,
-  seqeval,
-  pdf2image,
-  pytesseract,
-  faiss,
-  # , faiss-gpu
-  pinecone-client,
-  onnxruntime,
-  onnxruntime-tools,
-  # , onnxruntime-gpu
-  opensearch-py,
-  pymupdf,
-  langdetect,
-  nltk,
-  canals,
-  jinja2,
-  openai,
-  aiorwlock,
-  ray,
-  psycopg2,
-  sqlalchemy,
-  sqlalchemy-utils,
-  weaviate-client,
-}:
-
-buildPythonPackage rec {
-  pname = "farm-haystack";
-  version = "2.2.3";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "deepset-ai";
-    repo = "haystack";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-vaZ8bn36Eezf3/SnJ6ao0CvFZaHrpgbX+nM0IOqG2oo=";
-  };
-
-  nativeBuildInputs = [
-    hatchling
-  ];
-
-  pythonRemoveDeps = [
-    # We call it faiss, not faiss-cpu.
-    "faiss-cpu"
-  ];
-
-  propagatedBuildInputs = [
-    boilerpy3
-    events
-    httpx
-    jsonschema
-    lazy-imports
-    more-itertools
-    networkx
-    pandas
-    pillow
-    platformdirs
-    posthog
-    prompthub-py
-    pydantic
-    quantulum3
-    rank-bm25
-    requests
-    requests-cache
-    scikit-learn
-    sseclient-py
-    tenacity
-    tiktoken
-    tqdm
-    transformers
-  ];
-
-  env.HOME = "$(mktemp -d)";
-
-  passthru.optional-dependencies = {
-    # all = [
-    #   farm-haystack
-    # ];
-    # all-gpu = [
-    #   farm-haystack
-    # ];
-    audio = [ openai-whisper ];
-    aws = [
-      boto3
-      botocore
-    ];
-    # beir = [
-    #   beir
-    # ];
-    colab = [ pillow ];
-    crawler = [ selenium ];
-    dev = [
-      coverage
-      dulwich
-      # jupytercontrib
-      mkdocs
-      mypy
-      pre-commit
-      psutil
-      # pydoc-markdown
-      pylint
-      pytest
-      pytest-asyncio
-      pytest-cov
-      # pytest-custom-exit-code
-      python-multipart
-      reno
-      responses
-      toml
-      tox
-      watchdog
-    ];
-    elasticsearch7 = [
-      elastic-transport
-      elasticsearch
-    ];
-    elasticsearch8 = [
-      elastic-transport
-      elasticsearch
-    ];
-    file-conversion = [
-      # azure-ai-formrecognizer
-      beautifulsoup4
-      markdown
-      python-docx
-      python-frontmatter
-      python-magic
-      # python-magic-bin
-      tika
-    ];
-    formatting = [ black ];
-    inference = [
-      huggingface-hub
-      sentence-transformers
-      transformers
-    ];
-    metrics = [
-      mlflow
-      rapidfuzz
-      scipy
-      seqeval
-    ];
-    ocr = [
-      pdf2image
-      pytesseract
-    ];
-    only-faiss = [ faiss ];
-    # only-faiss-gpu = [
-    #   faiss-gpu
-    # ];
-    only-pinecone = [ pinecone-client ];
-    onnx = [
-      onnxruntime
-      onnxruntime-tools
-    ];
-    # onnx-gpu = [
-    #   onnxruntime-gpu
-    #   onnxruntime-tools
-    # ];
-    opensearch = [ opensearch-py ];
-    pdf = [ pymupdf ];
-    preprocessing = [
-      langdetect
-      nltk
-    ];
-    preview = [
-      canals
-      jinja2
-      lazy-imports
-      openai
-      pandas
-      rank-bm25
-      requests
-      tenacity
-      tqdm
-    ];
-    ray = [
-      aiorwlock
-      ray
-    ];
-    sql = [
-      psycopg2
-      sqlalchemy
-      sqlalchemy-utils
-    ];
-    weaviate = [ weaviate-client ];
-  };
-
-  # the setup for test is intensive, hopefully can be done at some point
-  doCheck = false;
-
-  pythonImportsCheck = [ "haystack" ];
-
-  meta = with lib; {
-    description = "LLM orchestration framework to build customizable, production-ready LLM applications";
-    longDescription = ''
-      LLM orchestration framework to build customizable, production-ready LLM applications. Connect components (models, vector DBs, file converters) to pipelines or agents that can interact with your data. With advanced retrieval methods, it's best suited for building RAG, question answering, semantic search or conversational agent chatbots
-    '';
-    changelog = "https://github.com/deepset-ai/haystack/releases/tag/${src.rev}";
-    homepage = "https://github.com/deepset-ai/haystack";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ happysalada ];
-    # https://github.com/deepset-ai/haystack/issues/5304
-    broken = versionAtLeast pydantic.version "2";
-  };
-}
diff --git a/pkgs/development/python-modules/haystack-ai/default.nix b/pkgs/development/python-modules/haystack-ai/default.nix
new file mode 100644
index 000000000000..5d3a7876e954
--- /dev/null
+++ b/pkgs/development/python-modules/haystack-ai/default.nix
@@ -0,0 +1,272 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  boilerpy3,
+  events,
+  httpx,
+  jsonschema,
+  lazy-imports,
+  more-itertools,
+  networkx,
+  pandas,
+  pillow,
+  platformdirs,
+  posthog,
+  prompthub-py,
+  pydantic,
+  quantulum3,
+  rank-bm25,
+  requests,
+  requests-cache,
+  scikit-learn,
+  sseclient-py,
+  tenacity,
+  tiktoken,
+  tqdm,
+  transformers,
+  openai-whisper,
+  boto3,
+  botocore,
+  # , beir
+  selenium,
+  coverage,
+  dulwich,
+  # , jupytercontrib
+  mkdocs,
+  mypy,
+  pre-commit,
+  psutil,
+  # , pydoc-markdown
+  pylint,
+  pytest,
+  pytest-asyncio,
+  pytest-cov,
+  # , pytest-custom-exit-code
+  python-multipart,
+  reno,
+  responses,
+  toml,
+  tox,
+  watchdog,
+  elastic-transport,
+  elasticsearch,
+  # , azure-ai-formrecognizer
+  beautifulsoup4,
+  markdown,
+  python-docx,
+  python-frontmatter,
+  python-magic,
+  tika,
+  black,
+  huggingface-hub,
+  sentence-transformers,
+  mlflow,
+  rapidfuzz,
+  scipy,
+  seqeval,
+  pdf2image,
+  pytesseract,
+  faiss,
+  # , faiss-gpu
+  pinecone-client,
+  onnxruntime,
+  onnxruntime-tools,
+  # , onnxruntime-gpu
+  opensearch-py,
+  pymupdf,
+  langdetect,
+  nltk,
+  canals,
+  jinja2,
+  openai,
+  aiorwlock,
+  ray,
+  psycopg2,
+  sqlalchemy,
+  sqlalchemy-utils,
+  weaviate-client,
+}:
+
+buildPythonPackage rec {
+  pname = "haystack-ai";
+  version = "2.2.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "deepset-ai";
+    repo = "haystack";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-vaZ8bn36Eezf3/SnJ6ao0CvFZaHrpgbX+nM0IOqG2oo=";
+  };
+
+  nativeBuildInputs = [
+    hatchling
+  ];
+
+  pythonRemoveDeps = [
+    # We call it faiss, not faiss-cpu.
+    "faiss-cpu"
+  ];
+
+  propagatedBuildInputs = [
+    boilerpy3
+    events
+    httpx
+    jsonschema
+    lazy-imports
+    more-itertools
+    networkx
+    pandas
+    pillow
+    platformdirs
+    posthog
+    prompthub-py
+    pydantic
+    quantulum3
+    rank-bm25
+    requests
+    requests-cache
+    scikit-learn
+    sseclient-py
+    tenacity
+    tiktoken
+    tqdm
+    transformers
+  ];
+
+  env.HOME = "$(mktemp -d)";
+
+  passthru.optional-dependencies = {
+    # all = [
+    #   farm-haystack
+    # ];
+    # all-gpu = [
+    #   farm-haystack
+    # ];
+    audio = [ openai-whisper ];
+    aws = [
+      boto3
+      botocore
+    ];
+    # beir = [
+    #   beir
+    # ];
+    colab = [ pillow ];
+    crawler = [ selenium ];
+    dev = [
+      coverage
+      dulwich
+      # jupytercontrib
+      mkdocs
+      mypy
+      pre-commit
+      psutil
+      # pydoc-markdown
+      pylint
+      pytest
+      pytest-asyncio
+      pytest-cov
+      # pytest-custom-exit-code
+      python-multipart
+      reno
+      responses
+      toml
+      tox
+      watchdog
+    ];
+    elasticsearch7 = [
+      elastic-transport
+      elasticsearch
+    ];
+    elasticsearch8 = [
+      elastic-transport
+      elasticsearch
+    ];
+    file-conversion = [
+      # azure-ai-formrecognizer
+      beautifulsoup4
+      markdown
+      python-docx
+      python-frontmatter
+      python-magic
+      # python-magic-bin
+      tika
+    ];
+    formatting = [ black ];
+    inference = [
+      huggingface-hub
+      sentence-transformers
+      transformers
+    ];
+    metrics = [
+      mlflow
+      rapidfuzz
+      scipy
+      seqeval
+    ];
+    ocr = [
+      pdf2image
+      pytesseract
+    ];
+    only-faiss = [ faiss ];
+    # only-faiss-gpu = [
+    #   faiss-gpu
+    # ];
+    only-pinecone = [ pinecone-client ];
+    onnx = [
+      onnxruntime
+      onnxruntime-tools
+    ];
+    # onnx-gpu = [
+    #   onnxruntime-gpu
+    #   onnxruntime-tools
+    # ];
+    opensearch = [ opensearch-py ];
+    pdf = [ pymupdf ];
+    preprocessing = [
+      langdetect
+      nltk
+    ];
+    preview = [
+      canals
+      jinja2
+      lazy-imports
+      openai
+      pandas
+      rank-bm25
+      requests
+      tenacity
+      tqdm
+    ];
+    ray = [
+      aiorwlock
+      ray
+    ];
+    sql = [
+      psycopg2
+      sqlalchemy
+      sqlalchemy-utils
+    ];
+    weaviate = [ weaviate-client ];
+  };
+
+  # the setup for test is intensive, hopefully can be done at some point
+  doCheck = false;
+
+  pythonImportsCheck = [ "haystack" ];
+
+  meta = with lib; {
+    description = "LLM orchestration framework to build customizable, production-ready LLM applications";
+    longDescription = ''
+      LLM orchestration framework to build customizable, production-ready LLM applications. Connect components (models, vector DBs, file converters) to pipelines or agents that can interact with your data. With advanced retrieval methods, it's best suited for building RAG, question answering, semantic search or conversational agent chatbots
+    '';
+    changelog = "https://github.com/deepset-ai/haystack/releases/tag/${src.rev}";
+    homepage = "https://github.com/deepset-ai/haystack";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ happysalada ];
+    # https://github.com/deepset-ai/haystack/issues/5304
+    broken = versionAtLeast pydantic.version "2";
+  };
+}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 5bc297c3a223..d9356aa4546c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -163,6 +163,7 @@ mapAliases ({
   face_recognition_models = face-recognition-models; # added 2022-10-15
   factory_boy = factory-boy; # added 2023-10-08
   fake_factory = throw "fake_factory has been removed because it is unused and deprecated by upstream since 2016."; # added 2022-05-30
+  farm-haystack = throw "farm-haystack was removed in favor of haystack-ai"; # added 2024-07-03
   faster-fifo = throw "faster-fifo has been removed since it was an unused leaf package"; # added 2024-07-02
   fastnlo_toolkit = fastnlo-toolkit; # added 2024-01-03
   fastpair = throw "fastpair is unmaintained upstream and has therefore been removed"; # added 2024-05-01
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 39b8b28be828..3728f70d33ed 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4151,8 +4151,6 @@ self: super: with self; {
 
   farama-notifications = callPackage ../development/python-modules/farama-notifications { };
 
-  farm-haystack = callPackage ../development/python-modules/farm-haystack { };
-
   fastai = callPackage ../development/python-modules/fastai { };
 
   fastapi = callPackage ../development/python-modules/fastapi { };
@@ -5408,6 +5406,8 @@ self: super: with self; {
 
   hawkauthlib = callPackage ../development/python-modules/hawkauthlib { };
 
+  haystack-ai = callPackage ../development/python-modules/haystack-ai { };
+
   hcloud = callPackage ../development/python-modules/hcloud { };
 
   hcs-utils = callPackage ../development/python-modules/hcs-utils { };
