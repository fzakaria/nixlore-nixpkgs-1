From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python312Packages.lmnr: init at 0.4.60
Date: Sat, 15 Feb 2025 13:20:01 +0000
Message-ID: <382307.patch.3e8d2e799f08@nixpkgs.nixlore.dev>
In-Reply-To: <382307@nixpkgs.nixlore.dev>
References: <382307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382307/commits/3e8d2e799f08257a790cb4fc8903e9a4f6a9648d
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/lmnr/default.nix           | 156 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 158 insertions(+)
 create mode 100644 pkgs/development/python-modules/lmnr/default.nix

diff --git a/pkgs/development/python-modules/lmnr/default.nix b/pkgs/development/python-modules/lmnr/default.nix
new file mode 100644
index 000000000000..4bc875c1165a
--- /dev/null
+++ b/pkgs/development/python-modules/lmnr/default.nix
@@ -0,0 +1,156 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  aiohttp,
+  argparse,
+  grpcio,
+  opentelemetry-api,
+  opentelemetry-exporter-otlp-proto-grpc,
+  opentelemetry-exporter-otlp-proto-http,
+  opentelemetry-instrumentation-requests,
+  opentelemetry-instrumentation-sqlalchemy,
+  opentelemetry-instrumentation-threading,
+  opentelemetry-instrumentation-urllib3,
+  opentelemetry-sdk,
+  opentelemetry-semantic-conventions-ai,
+  pydantic,
+  python-dotenv,
+  requests,
+  tenacity,
+  tqdm,
+  # opentelemetry-instrumentation-alephalpha,
+  # opentelemetry-instrumentation-anthropic,
+  # opentelemetry-instrumentation-bedrock,
+  # opentelemetry-instrumentation-chromadb,
+  # opentelemetry-instrumentation-cohere,
+  # opentelemetry-instrumentation-google-generativeai,
+  # opentelemetry-instrumentation-groq,
+  # opentelemetry-instrumentation-haystack,
+  # opentelemetry-instrumentation-lancedb,
+  # opentelemetry-instrumentation-langchain,
+  # opentelemetry-instrumentation-llamaindex,
+  # opentelemetry-instrumentation-marqo,
+  # opentelemetry-instrumentation-milvus,
+  # opentelemetry-instrumentation-mistralai,
+  # opentelemetry-instrumentation-ollama,
+  # opentelemetry-instrumentation-openai,
+  # opentelemetry-instrumentation-pinecone,
+  # opentelemetry-instrumentation-qdrant,
+  # opentelemetry-instrumentation-replicate,
+  # opentelemetry-instrumentation-sagemaker,
+  # opentelemetry-instrumentation-together,
+  # opentelemetry-instrumentation-transformers,
+  # opentelemetry-instrumentation-vertexai,
+  # opentelemetry-instrumentation-watsonx,
+  # opentelemetry-instrumentation-weaviate,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "lmnr";
+  version = "0.4.60";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-CcFjyEaWO+4P+HnFP0iWfE5nOlmDuJQ8xulFsE23B/Y=";
+  };
+
+  build-system = [ poetry-core ];
+
+  # there is no need to pin grpcio, see the upstream comment
+  # https://github.com/lmnr-ai/lmnr-python/blob/bbf5d9c83fb1dbc96adb9e09be5f7326c8c93c65/pyproject.toml#L34-L35
+  # > explicitly freeze grpcio. Since 1.68.0, grpcio writes a warning message
+  # > that looks scary, but is harmless.
+  pythonRelaxDeps = [ "grpcio" ];
+
+  pythonRemoveDeps = [ "argparse" ];
+
+  dependencies = [
+    aiohttp
+    grpcio
+    opentelemetry-api
+    opentelemetry-exporter-otlp-proto-grpc
+    opentelemetry-exporter-otlp-proto-http
+    opentelemetry-instrumentation-requests
+    opentelemetry-instrumentation-sqlalchemy
+    opentelemetry-instrumentation-threading
+    opentelemetry-instrumentation-urllib3
+    opentelemetry-sdk
+    opentelemetry-semantic-conventions-ai
+    pydantic
+    python-dotenv
+    requests
+    tenacity
+    tqdm
+  ];
+
+  optional-dependencies = {
+    # alephalpha = [ opentelemetry-instrumentation-alephalpha ];
+    all = [
+      # opentelemetry-instrumentation-alephalpha
+      # opentelemetry-instrumentation-anthropic
+      # opentelemetry-instrumentation-bedrock
+      # opentelemetry-instrumentation-chromadb
+      # opentelemetry-instrumentation-cohere
+      # opentelemetry-instrumentation-google-generativeai
+      # opentelemetry-instrumentation-groq
+      # opentelemetry-instrumentation-haystack
+      # opentelemetry-instrumentation-lancedb
+      # opentelemetry-instrumentation-langchain
+      # opentelemetry-instrumentation-llamaindex
+      # opentelemetry-instrumentation-marqo
+      # opentelemetry-instrumentation-milvus
+      # opentelemetry-instrumentation-mistralai
+      # opentelemetry-instrumentation-ollama
+      # opentelemetry-instrumentation-openai
+      # opentelemetry-instrumentation-pinecone
+      # opentelemetry-instrumentation-qdrant
+      # opentelemetry-instrumentation-replicate
+      # opentelemetry-instrumentation-sagemaker
+      # opentelemetry-instrumentation-together
+      # opentelemetry-instrumentation-transformers
+      # opentelemetry-instrumentation-vertexai
+      # opentelemetry-instrumentation-watsonx
+      # opentelemetry-instrumentation-weaviate
+    ];
+    # anthropic = [ opentelemetry-instrumentation-anthropic ];
+    # bedrock = [ opentelemetry-instrumentation-bedrock ];
+    # chromadb = [ opentelemetry-instrumentation-chromadb ];
+    # cohere = [ opentelemetry-instrumentation-cohere ];
+    # google-generativeai = [ opentelemetry-instrumentation-google-generativeai ];
+    # groq = [ opentelemetry-instrumentation-groq ];
+    # haystack = [ opentelemetry-instrumentation-haystack ];
+    # lancedb = [ opentelemetry-instrumentation-lancedb ];
+    # langchain = [ opentelemetry-instrumentation-langchain ];
+    # llamaindex = [ opentelemetry-instrumentation-llamaindex ];
+    # marqo = [ opentelemetry-instrumentation-marqo ];
+    # milvus = [ opentelemetry-instrumentation-milvus ];
+    # mistralai = [ opentelemetry-instrumentation-mistralai ];
+    # ollama = [ opentelemetry-instrumentation-ollama ];
+    # openai = [ opentelemetry-instrumentation-openai ];
+    # pinecone = [ opentelemetry-instrumentation-pinecone ];
+    # qdrant = [ opentelemetry-instrumentation-qdrant ];
+    # replicate = [ opentelemetry-instrumentation-replicate ];
+    # sagemaker = [ opentelemetry-instrumentation-sagemaker ];
+    # together = [ opentelemetry-instrumentation-together ];
+    # transformers = [ opentelemetry-instrumentation-transformers ];
+    # vertexai = [ opentelemetry-instrumentation-vertexai ];
+    # watsonx = [ opentelemetry-instrumentation-watsonx ];
+    # weaviate = [ opentelemetry-instrumentation-weaviate ];
+  };
+
+  pythonImportsCheck = [ "lmnr" ];
+
+  # pypi tarball has no tests
+  doCheck = false;
+
+  meta = {
+    description = "Python SDK for Laminar";
+    homepage = "https://github.com/lmnr-ai/lmnr-python";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ natsukium ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7aa94feba827..987a20436331 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7716,6 +7716,8 @@ self: super: with self; {
 
   lmnotify = callPackage ../development/python-modules/lmnotify { };
 
+  lmnr = callPackage ../development/python-modules/lmnr { };
+
   lmtpd = callPackage ../development/python-modules/lmtpd { };
 
   lnkparse3 = callPackage ../development/python-modules/lnkparse3 { };
