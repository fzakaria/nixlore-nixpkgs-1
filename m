From: "Vonfry" <moooffice@vonfry.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.chromadb: init at 0.4.22
Date: Mon, 05 Feb 2024 07:45:25 +0000
Message-ID: <286445.patch.9ca2a8d4b0f7@nixpkgs.nixlore.dev>
In-Reply-To: <286445@nixpkgs.nixlore.dev>
References: <286445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286445/commits/9ca2a8d4b0f74080bd2dec21c0dfb80a65a75c66
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/chromadb/default.nix       | 92 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 94 insertions(+)
 create mode 100644 pkgs/development/python-modules/chromadb/default.nix

diff --git a/pkgs/development/python-modules/chromadb/default.nix b/pkgs/development/python-modules/chromadb/default.nix
new file mode 100644
index 000000000000..3a6d914547cb
--- /dev/null
+++ b/pkgs/development/python-modules/chromadb/default.nix
@@ -0,0 +1,92 @@
+{ buildPythonPackage
+, lib
+, pythonOlder
+, fetchPypi
+, setuptools
+, setuptools-scm
+, build
+, requests
+, pydantic
+, chroma-hnswlib
+, fastapi
+, uvicorn
+, numpy
+, posthog
+, pulsar
+, onnxruntime
+, opentelemetry-api
+, opentelemetry-exporter-otlp-proto-grpc
+, opentelemetry-instrumentation-fastapi
+, opentelemetry-sdk
+, tokenizers
+, pypika
+, tqdm
+, overrides
+, importlib-resources
+, grpcio
+, bcrypt
+, typer
+, kubernetes
+, tenacity
+, pyyaml
+, mmh3
+}:
+
+buildPythonPackage rec {
+  pname = "chromadb";
+  version = "0.4.22";
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-x5MUnhwru7Utd2AsbAWUxXUvBM2b4SYZJQ3a0ggq8no=";
+  };
+  format = "pyproject";
+
+  disabled = pythonOlder "3.9";
+
+  nativeBuildInputs = [
+    setuptools
+    setuptools-scm
+  ];
+
+  buildInputs = [
+    build
+    requests
+    pydantic
+    chroma-hnswlib
+    fastapi
+    uvicorn
+    numpy
+    posthog
+    pulsar
+    onnxruntime
+    opentelemetry-api
+    opentelemetry-exporter-otlp-proto-grpc
+    opentelemetry-instrumentation-fastapi
+    opentelemetry-sdk
+    tokenizers
+    pypika
+    tqdm
+    overrides
+    importlib-resources
+    grpcio
+    bcrypt
+    typer
+    kubernetes
+    tenacity
+    pyyaml
+    mmh3
+  ];
+
+  pythonImportsCheck = [
+    "chromadb"
+  ];
+
+  meta = {
+    changelog = "https://github.com/chroma-core/chroma/releases/tag/v${version}";
+    description = "the AI-native open-source embedding database";
+    homepage = "https://trychroma.com/";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ vonfry ];
+    mainProgram = "chroma";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ad7fb22d87a7..ec2b0616da06 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2047,6 +2047,8 @@ self: super: with self; {
     inherit (pkgs) chroma-hnswlib;
   };
 
+  chromadb = callPackage ../development/python-modules/chromadb { };
+
   chromaprint = callPackage ../development/python-modules/chromaprint { };
 
   ci-info = callPackage ../development/python-modules/ci-info { };
