From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.sagemaker-mlflow: init at 0.1.0
Date: Sun, 13 Oct 2024 16:50:29 +0000
Message-ID: <348307.patch.b8ec1309e699@nixpkgs.nixlore.dev>
In-Reply-To: <348307@nixpkgs.nixlore.dev>
References: <348307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348307/commits/b8ec1309e6995dd5504b5b6f69b7a5ac256115e9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sagemaker-mlflow/default.nix              | 74 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/development/python-modules/sagemaker-mlflow/default.nix

diff --git a/pkgs/development/python-modules/sagemaker-mlflow/default.nix b/pkgs/development/python-modules/sagemaker-mlflow/default.nix
new file mode 100644
index 000000000000..152ef3b78eb3
--- /dev/null
+++ b/pkgs/development/python-modules/sagemaker-mlflow/default.nix
@@ -0,0 +1,74 @@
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
+  mlflow,
+
+  # tests
+  pytestCheckHook,
+  scikit-learn,
+}:
+
+buildPythonPackage rec {
+  pname = "sagemaker-mlflow";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "aws";
+    repo = "sagemaker-mlflow";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-1bonIqZ+cFxCOxoFWn1MLBOIiB1wUX69/lUTPPupJaw=";
+  };
+
+  postPatch = ''
+    substituteInPlace VERSION \
+      --replace-fail "${version}.dev0" "${version}"
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    boto3
+    mlflow
+  ];
+
+  pythonImportsCheck = [
+    "sagemaker_mlflow"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    scikit-learn
+  ];
+
+  disabledTests = [
+    # AssertionError: assert 's3' in '/build/source/not implemented/0/d3c16d2bad4245bf9fc68f86d2e7599d/artifacts'
+    "test_log_metric"
+
+    # AssertionError: assert 'not implemented' == 'mw'
+    "test_request_header"
+
+    # Require internet access
+    "test_auth_provider_returns_correct_sigv4"
+    "test_log_artifact"
+    "test_presigned_url"
+    "test_presigned_url_with_fields"
+  ];
+
+  meta = {
+    description = "MLFlow plugin for SageMaker";
+    homepage = "https://github.com/aws/sagemaker-mlflow";
+    changelog = "https://github.com/aws/sagemaker-mlflow/releases/tag/v${version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b3a7fb14646b..ab4e0784c5b8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13962,6 +13962,8 @@ self: super: with self; {
 
   sagemaker-core = callPackage ../development/python-modules/sagemaker-core { };
 
+  sagemaker-mlflow = callPackage ../development/python-modules/sagemaker-mlflow { };
+
   salib = callPackage ../development/python-modules/salib { };
 
   salmon-mail = callPackage ../development/python-modules/salmon-mail { };
