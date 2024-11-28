From: "Alex Chapman" <alex@farfromthere.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] python312Packages.google-cloud-aiplatform: init at 1.73.0
Date: Thu, 28 Nov 2024 01:29:32 +0000
Message-ID: <359718.patch.70d60751810a@nixpkgs.nixlore.dev>
In-Reply-To: <359718@nixpkgs.nixlore.dev>
References: <359718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359718/commits/70d60751810af988775561f7c3914c43a9789303
X-GitHub-Login: AJChapman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../google-cloud-aiplatform/default.nix       | 218 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 220 insertions(+)
 create mode 100644 pkgs/development/python-modules/google-cloud-aiplatform/default.nix

diff --git a/pkgs/development/python-modules/google-cloud-aiplatform/default.nix b/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
new file mode 100644
index 000000000000..ef74bd88632e
--- /dev/null
+++ b/pkgs/development/python-modules/google-cloud-aiplatform/default.nix
@@ -0,0 +1,218 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  gitUpdater,
+
+  # dependencies
+  google-api-core,
+  google-auth,
+  proto-plus,
+  protobuf,
+  packaging,
+  google-cloud-storage,
+  google-cloud-bigquery,
+  google-cloud-resource-manager,
+  shapely,
+
+  # optional dependencies
+  # NB: Commented-out dependencies are either currently missing from nixpkgs,
+  # or only used in an optional extra which is currently missing another dependency.
+
+  # absl-py,
+  # cloudpickle,
+  docker,
+  docstring-parser,
+  # explainable-ai-sdk,
+  fastapi,
+  google-cloud-bigquery-storage,
+  # google-cloud-trace,
+  # google-vizier,
+  httpx,
+  immutabledict,
+  # langchain,
+  # langchain-core,
+  # langchain-google-vertexai,
+  # lit-nlp,
+  mlflow,
+  nltk,
+  numpy,
+  # openinference-instrumentation-langchain,
+  # opentelemetry-exporter-gcp-trace,
+  # opentelemetry-sdk,
+  pandas,
+  pyarrow,
+  pydantic,
+  # pytest-xdist,
+  pyyaml,
+  ray,
+  requests,
+  # scikit-learn,
+  sentencepiece,
+  setuptools,
+  starlette,
+  tensorboard-plugin-profile,
+  tensorflow,
+  # torch,
+  tqdm,
+  urllib3,
+  uvicorn,
+  werkzeug,
+# xgboost,
+# xgboost_ray,
+}:
+
+buildPythonPackage rec {
+  pname = "google-cloud-aiplatform";
+  version = "1.73.0";
+
+  format = "setuptools";
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "googleapis";
+    repo = "python-aiplatform";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-24NNMJ/m+VyEg/544GTCShFe1zGxel2fNkbFtwh0zfs=";
+  };
+
+  dependencies = [
+    google-api-core
+    google-auth
+    proto-plus
+    protobuf
+    packaging
+    google-cloud-storage
+    google-cloud-bigquery
+    google-cloud-resource-manager
+    shapely
+  ] ++ google-api-core.optional-dependencies.grpc;
+
+  optional-dependencies = rec {
+
+    profiler-deps = [
+      tensorboard-plugin-profile
+      werkzeug
+      tensorflow
+    ];
+
+    tensorboard-deps = [ tensorflow ] ++ profiler-deps;
+
+    metadata-deps = [
+      pandas
+      numpy
+    ];
+
+    xai-deps = [ tensorflow ];
+
+    # lit-deps = [
+    #   tensorflow
+    #   pandas
+    #   lit-nlp
+    #   explainable-ai-sdk
+    # ];
+
+    featurestore-deps = [
+      google-cloud-bigquery-storage
+      pyarrow
+    ];
+
+    pipelines-deps = [ pyyaml ];
+
+    datasets-deps = [ pyarrow ];
+
+    # vizier-deps = [ google-vizier ];
+
+    prediction-deps = [
+      docker
+      fastapi
+      httpx
+      starlette
+      uvicorn
+    ] ++ uvicorn.optional-dependencies.standard;
+
+    endpoint-deps = [ requests ];
+
+    private_endpoints-deps = [
+      urllib3
+      requests
+    ];
+
+    autologging-deps = [ mlflow ];
+
+    preview-deps = [ ];
+
+    ray-deps = [
+      ray
+      setuptools
+      google-cloud-bigquery-storage
+      google-cloud-bigquery
+      pandas
+      pyarrow
+      immutabledict
+    ];
+
+    genai-deps = [
+      pydantic
+      docstring-parser
+    ];
+
+    # ray_testing-deps = ray-deps ++ [
+    #     pytest-xdist
+    #     ray
+    #     scikit-learn
+    #     tensorflow
+    #     torch
+    #     xgboost
+    #     xgboost_ray
+    # ];
+
+    # reasoning_engine-deps = [
+    #     cloudpickle
+    #     google-cloud-trace
+    #     opentelemetry-sdk
+    #     opentelemetry-exporter-gcp-trace
+    #     pydantic
+    # ];
+
+    evaluation-deps = [
+      pandas
+      tqdm
+    ];
+
+    # langchain-deps = [
+    #   langchain
+    #   langchain-core
+    #   langchain-google-vertexai
+    #   openinference-instrumentation-langchain
+    # ];
+
+    # langchain_testing-deps =
+    #     langchain-deps
+    #         ++ reasoning_engine-deps
+    #         ++ [ absl-py pytest-xdist ];
+
+    tokenization-deps = [ sentencepiece ];
+
+    tokenization_testing-deps = tokenization-deps ++ [ nltk ];
+  };
+
+  pythonImportsCheck = [
+    "google.cloud.aiplatform"
+  ];
+
+  passthru.updateScript = gitUpdater {
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Gemini API and Generative AI on Vertex AI";
+    downloadPage = "https://github.com/googleapis/python-aiplatform/releases/tag/v${version}";
+    homepage = "https://github.com/googleapis/python-aiplatform";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ alexchapman ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cbdae3ce9157..08c5fb0cabfe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5265,6 +5265,8 @@ self: super: with self; {
 
   google-cloud-access-context-manager = callPackage ../development/python-modules/google-cloud-access-context-manager { };
 
+  google-cloud-aiplatform = callPackage ../development/python-modules/google-cloud-aiplatform { };
+
   google-cloud-appengine-logging = callPackage ../development/python-modules/google-cloud-appengine-logging { };
 
   google-cloud-artifact-registry = callPackage ../development/python-modules/google-cloud-artifact-registry { };
