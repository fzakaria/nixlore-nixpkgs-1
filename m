From: "osbm" <osmanfbayram@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add package code
Date: Thu, 23 Jan 2025 14:03:23 +0000
Message-ID: <376133.patch.0cca31858b52@nixpkgs.nixlore.dev>
In-Reply-To: <376133@nixpkgs.nixlore.dev>
References: <376133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376133/commits/0cca31858b52e77ad61cd96162c92c141639cf0f
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/onnxsim/default.nix        | 62 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 ++
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/onnxsim/default.nix

diff --git a/pkgs/development/python-modules/onnxsim/default.nix b/pkgs/development/python-modules/onnxsim/default.nix
new file mode 100644
index 000000000000..3ba13087f196
--- /dev/null
+++ b/pkgs/development/python-modules/onnxsim/default.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+
+  # build dependencies
+  setuptools,
+  cmake
+
+  # TODO: add test dependencies
+}:
+buildPythonPackage rec {
+  pname = "onnxsim";
+  version = "0.4.36";
+  pyproject = true;
+
+  # upstream uses ssh submodules https://github.com/NixOS/nixpkgs/issues/195117
+  src = (
+    fetchFromGitHub {
+      owner = "daquexian";
+      repo = "onnx-simplifier";
+      rev = "v${version}";
+      sha256 = "sha256-T4j11tOBk4iUVxLLcCgwAZcJApEcyiZJ3tGA11TPrB4=";
+      fetchSubmodules = true;
+    }
+  ).overrideAttrs {
+      GIT_CONFIG_KEY_0 = "url.https://github.com/.insteadOf";
+      GIT_CONFIG_VALUE_0 = "git@github.com:";
+      GIT_CONFIG_COUNT = 1;
+  };
+
+  build-system = [
+    setuptools
+    cmake
+  ];
+
+  cmakeFlags = [
+    "-DONNX_USE_PROTOBUF_SHARED_LIBS=OFF"
+    "-DProtobuf_USE_STATIC_LIBS=ON"
+  ];
+
+  env = {
+    PROTOCOL_BUFFERS_PYTHON_IMPLEMENTATION = "python";
+    ONNXSIM_PKG_NAME="onnxsim";
+  };
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "onnxsim" ];
+
+  # TODO: this package also exports a onnxsim command, test it
+  meta = {
+    description = "Simplify and optimize ONNX models";
+    homepage = "https://github.com/daquexian/onnx-simplifier";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ osbm ];
+  };
+}
+
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a957a5cefaf4..5ef08144487b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9648,6 +9648,10 @@ self: super: with self; {
 
   onnxruntime-tools = callPackage ../development/python-modules/onnxruntime-tools { };
 
+  onnxsim = callPackage ../development/python-modules/onnxsim { };
+
+  onnx-simplifier = callPackage ../development/python-modules/onnxsim { };
+
   onvif-zeep = callPackage ../development/python-modules/onvif-zeep { };
 
   onvif-zeep-async = callPackage ../development/python-modules/onvif-zeep-async { };
