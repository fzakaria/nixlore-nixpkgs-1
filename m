From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.onnx2pytorch: init at 0.4.1
Date: Wed, 21 Aug 2024 16:31:03 +0000
Message-ID: <336354.patch.0a93337ee9e3@nixpkgs.nixlore.dev>
In-Reply-To: <336354@nixpkgs.nixlore.dev>
References: <336354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336354/commits/0a93337ee9e3e5fc12f4f01d2dd0975707759fb8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/onnx2pytorch/default.nix   | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 ++-
 2 files changed, 52 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/onnx2pytorch/default.nix

diff --git a/pkgs/development/python-modules/onnx2pytorch/default.nix b/pkgs/development/python-modules/onnx2pytorch/default.nix
new file mode 100644
index 000000000000..e8d4a63d98ff
--- /dev/null
+++ b/pkgs/development/python-modules/onnx2pytorch/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  torch,
+  onnx,
+  onnxruntime,
+  torchvision,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "onnx2pytorch";
+  version = "0.5.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Talmaj";
+    repo = "onnx2pytorch";
+    tag = "v${version}";
+    hash = "sha256-dK22RnJ46bNmHiX4m/2QFD6kEg6dh2gPo4YS5rcd6CI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    torch
+    onnx
+    onnxruntime
+    torchvision
+  ];
+
+  pythonImportsCheck = [ "onnx2pytorch" ];
+
+  pythonRelaxDeps = [ "torchvision" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = {
+    description = "Transform ONNX model to PyTorch representation";
+    homepage = "https://github.com/Talmaj/onnx2pytorch";
+    changelog = "https://github.com/Talmaj/onnx2pytorch/releases/tag/v${version}";
+    maintainers = with lib.maintainers; [ sigmanificient ];
+    license = lib.licenses.asl20;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 53242b64023c..4e4ecac9ce2d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9869,7 +9869,11 @@ self: super: with self; {
 
   onnx = callPackage ../development/python-modules/onnx { };
 
-  onnxconverter-common = callPackage ../development/python-modules/onnxconverter-common { };
+  onnx2pytorch = callPackage ../development/python-modules/onnx2pytorch { };
+
+  onnxconverter-common = callPackage ../development/python-modules/onnxconverter-common {
+    inherit (pkgs) protobuf;
+  };
 
   onnxmltools = callPackage ../development/python-modules/onnxmltools { };
 
