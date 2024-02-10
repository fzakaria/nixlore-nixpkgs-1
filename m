From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.deepsparse: init at 1.8.0
Date: Sat, 10 Feb 2024 19:58:38 +0000
Message-ID: <287857.patch.6df0ddecfd94@nixpkgs.nixlore.dev>
In-Reply-To: <287857@nixpkgs.nixlore.dev>
References: <287857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287857/commits/6df0ddecfd944ac7b97d895f7d8baaa8856d25ce
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deepsparse/default.nix     | 76 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/deepsparse/default.nix

diff --git a/pkgs/development/python-modules/deepsparse/default.nix b/pkgs/development/python-modules/deepsparse/default.nix
new file mode 100644
index 000000000000..3940a6e04a2a
--- /dev/null
+++ b/pkgs/development/python-modules/deepsparse/default.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # nativeBuildInputs
+  autoPatchelfHook,
+  pythonRelaxDepsHook,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  click,
+  numpy,
+  onnx,
+  protobuf,
+  pydantic,
+  requests,
+  sparsezoo,
+  tqdm,
+
+  # checks
+  ndjson,
+  pytestCheckHook,
+  torchvision,
+}:
+
+buildPythonPackage rec {
+  pname = "deepsparse";
+  version = "1.8.0";
+  pyproject = true;
+
+  # Using pypi rather than GitHub build because it already contains the required proprietary binaries.
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-RhcU0NERiwsxgTm7DCp7XJ+s3numjRnT0Ys0AFeSwZg=";
+  };
+
+  nativeBuildInputs = [
+    # Necessary to patch deepsparse/arch.bin
+    autoPatchelfHook
+    pythonRelaxDepsHook
+  ];
+
+  pythonRelaxDeps = [ "onnx" ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    click
+    numpy
+    onnx
+    protobuf
+    pydantic
+    requests
+    sparsezoo
+    tqdm
+  ];
+
+  pythonImportsCheck = [ "deepsparse" ];
+
+  nativeCheckInputs = [
+    ndjson
+    pytestCheckHook
+    torchvision
+  ];
+
+  meta = {
+    description = "Sparsity-aware deep learning inference runtime for CPUs";
+    homepage = "https://github.com/neuralmagic/deepsparse";
+    changelog = "https://github.com/neuralmagic/deepsparse/releases/tag/v${version}";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7543f3ec1f8c..1700fd7ffd48 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3288,6 +3288,8 @@ self: super: with self; {
 
   deepsearch-toolkit = callPackage ../development/python-modules/deepsearch-toolkit { };
 
+  deepsparse = callPackage ../development/python-modules/deepsparse { };
+
   deeptoolsintervals = callPackage ../development/python-modules/deeptoolsintervals { };
 
   deepwave = callPackage ../development/python-modules/deepwave { };
