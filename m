From: =?utf-8?q?Lo=C3=AFc_Reynier?= <loic@loicreynier.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] python311Packages.docarray: init at 0.40.0
Date: Tue, 04 Jun 2024 15:49:55 +0000
Message-ID: <317230.patch.f585bcb8cb50@nixpkgs.nixlore.dev>
In-Reply-To: <317230@nixpkgs.nixlore.dev>
References: <317230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317230/commits/f585bcb8cb50971b699ee2f882deb9459f91f7ed
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/docarray/default.nix       | 110 ++++++++++++++++++
 .../python-modules/langchain/default.nix      |   6 +-
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 114 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/development/python-modules/docarray/default.nix

diff --git a/pkgs/development/python-modules/docarray/default.nix b/pkgs/development/python-modules/docarray/default.nix
new file mode 100644
index 000000000000..38a96d96991c
--- /dev/null
+++ b/pkgs/development/python-modules/docarray/default.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+  poetry-core,
+  numpy,
+  orjson,
+  pydantic,
+  rich,
+  types-requests,
+  typing-inspect,
+  # Optional dependencies
+  av,
+  elasticsearch,
+  elastic-transport,
+  fastapi,
+  hnswlib,
+  jax,
+  lz4,
+  jaxlib,
+  pandas,
+  pillow,
+  types-pillow,
+  protobuf,
+  pymilvus,
+  pydub,
+  qdrant-client,
+  redis,
+  smart-open,
+  torch,
+  trimesh,
+  weaviate-client,
+}:
+buildPythonPackage rec {
+  pname = "docarray";
+  version = "0.40.0";
+  format = "pyproject";
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    inherit pname version;
+    owner = "docarray";
+    repo = "docarray";
+    rev = "v${version}";
+    hash = "sha256-Vqmfn36UYb3s5Y1OtxtHgU5bCJaWKb5Perqr6X3A9xA=";
+  };
+
+  build-system = [ poetry-core ];
+
+  dependencies = [
+    numpy
+    orjson
+    pydantic
+    rich
+    types-requests
+    typing-inspect
+  ];
+
+  optional-dependencies = {
+    proto = [
+      protobuf
+      lz4
+    ];
+    pandas = [ pandas ];
+    image = [
+      pillow
+      types-pillow
+    ];
+    video = [ av ];
+    audio = [ pydub ];
+    mesh = [ trimesh ];
+    hnswlib = [
+      hnswlib
+      protobuf
+    ];
+    elasticsearch = [
+      elasticsearch
+      elastic-transport
+    ];
+    jac = [
+      # jina-hubble-sdk
+    ];
+    aws = [ smart-open ];
+    torch = [ torch ];
+    web = [ fastapi ];
+    qdrant = [ qdrant-client ];
+    weaviate = [ weaviate-client ];
+    milvus = [ pymilvus ];
+    redis = [ redis ];
+    jax = [
+      jaxlib
+      jax
+    ];
+    epsilla = [
+      # pyepsilla
+    ];
+  };
+
+  pythonImportsCheck = [ "docarray" ];
+
+  meta = with lib; {
+    description = "Library expertly crafted for the representation, transmission, storage, and retrieval of multimodal data";
+    homepage = "https://docs.docarray.org/";
+    changelog = "https://github.com/docarray/docarray/blob/main/CHANGELOG.md";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ loicreynier ];
+  };
+}
diff --git a/pkgs/development/python-modules/langchain/default.nix b/pkgs/development/python-modules/langchain/default.nix
index 804f63a88e9f..5a8256bc482d 100644
--- a/pkgs/development/python-modules/langchain/default.nix
+++ b/pkgs/development/python-modules/langchain/default.nix
@@ -11,6 +11,7 @@
   clarifai,
   cohere,
   dataclasses-json,
+  docarray,
   esprima,
   fetchFromGitHub,
   freezegun,
@@ -48,7 +49,6 @@
   transformers,
   typer,
 }:
-
 buildPythonPackage rec {
   pname = "langchain";
   version = "0.1.52";
@@ -105,9 +105,7 @@ buildPythonPackage rec {
     text_helpers = [ chardet ];
     clarifai = [ clarifai ];
     cohere = [ cohere ];
-    docarray = [
-      # docarray
-    ];
+    docarray = [ docarray ];
     embeddings = [ sentence-transformers ];
     javascript = [ esprima ];
     azure = [
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ed3a7e5c1000..38b79f5453f7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3458,6 +3458,8 @@ self: super: with self; {
 
   doc8 = callPackage ../development/python-modules/doc8 { };
 
+  docarray = callPackage ../development/python-modules/docarray { };
+
   docformatter = callPackage ../development/python-modules/docformatter { };
 
   docker = callPackage ../development/python-modules/docker { };
