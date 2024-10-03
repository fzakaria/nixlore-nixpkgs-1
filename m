From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.sagemaker-core: init at 1.0.10
Date: Thu, 03 Oct 2024 11:12:50 +0000
Message-ID: <346142.patch.c807d72468af@nixpkgs.nixlore.dev>
In-Reply-To: <346142@nixpkgs.nixlore.dev>
References: <346142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346142/commits/c807d72468afc494d08ab459ed827f49f3a3a285
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/sagemaker-core/default.nix | 82 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 84 insertions(+)
 create mode 100644 pkgs/development/python-modules/sagemaker-core/default.nix

diff --git a/pkgs/development/python-modules/sagemaker-core/default.nix b/pkgs/development/python-modules/sagemaker-core/default.nix
new file mode 100644
index 000000000000..2ae837fa6e40
--- /dev/null
+++ b/pkgs/development/python-modules/sagemaker-core/default.nix
@@ -0,0 +1,82 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  boto3,
+  importlib-metadata,
+  jsonschema,
+  mock,
+  platformdirs,
+  pydantic,
+  pyyaml,
+  rich,
+
+  # optional-dependencies
+  black,
+  pandas,
+  pylint,
+  pytest,
+}:
+
+buildPythonPackage rec {
+  pname = "sagemaker-core";
+  version = "1.0.10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "aws";
+    repo = "sagemaker-core";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-UloQJ5B10XXPbwsktVZzjcW7BLW8wCAw3wGmAkSl6wc=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonRelaxDeps = [
+    "importlib-metadata"
+    "mock"
+  ];
+
+  dependencies = [
+    boto3
+    importlib-metadata
+    jsonschema
+    mock
+    platformdirs
+    pydantic
+    pyyaml
+    rich
+  ];
+
+  optional-dependencies = {
+    codegen = [
+      black
+      pandas
+      pylint
+      pytest
+    ];
+  };
+
+  pythonImportsCheck = [
+    "sagemaker_core"
+  ];
+
+  # Only a single test which fails with:
+  # ValueError: Must setup local AWS configuration with a region supported by SageMaker.
+  doCheck = false;
+
+  meta = {
+    description = "Python SDK designed to provide an object-oriented interface for interacting with Amazon SageMaker resources";
+    homepage = "https://github.com/aws/sagemaker-core";
+    changelog = "https://github.com/aws/sagemaker-core/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c1800dfbba93..7d98e9096887 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13907,6 +13907,8 @@ self: super: with self; {
 
   sagemaker = callPackage ../development/python-modules/sagemaker { };
 
+  sagemaker-core = callPackage ../development/python-modules/sagemaker-core { };
+
   salib = callPackage ../development/python-modules/salib { };
 
   salmon-mail = callPackage ../development/python-modules/salmon-mail { };
