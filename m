From: "osbm" <osmanfbayram@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.fastmri: init at 0.3.0
Date: Thu, 09 Jan 2025 23:20:47 +0000
Message-ID: <372506.patch.8664bcb5f6d5@nixpkgs.nixlore.dev>
In-Reply-To: <372506@nixpkgs.nixlore.dev>
References: <372506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372506/commits/8664bcb5f6d58a7b7fd5baee10fc5b3801281d87
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fastmri/default.nix        | 86 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/development/python-modules/fastmri/default.nix

diff --git a/pkgs/development/python-modules/fastmri/default.nix b/pkgs/development/python-modules/fastmri/default.nix
new file mode 100644
index 000000000000..abd6a219cc03
--- /dev/null
+++ b/pkgs/development/python-modules/fastmri/default.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  # build system
+  setuptools,
+  setuptools-scm,
+
+  # dependencies
+  numpy,
+  scikit-image,
+  torchvision,
+  torch,
+  runstats,
+  pytorch-lightning,
+  h5py,
+  pyyaml,
+  torchmetrics,
+  pandas,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "fastmri";
+  version = "0.3.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "facebookresearch";
+    repo = "fastMRI";
+    tag = "v${version}";
+    hash = "sha256-0IJV8OhY5kPWQwUYPKfmdI67TyYzDAPlwohdc0jWcV4=";
+  };
+
+  # banding_removal folder also has a subfolder named "fastmri"
+  # and np.product is substituted with np.prod in new numpy versions
+  postPatch = ''
+    substituteInPlace tests/test_math.py \
+      --replace-fail "np.product" "np.prod"
+    substituteInPlace tests/conftest.py \
+      --replace-fail "np.product" "np.prod"
+
+    rm -rf banding_removal
+  '';
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    numpy
+    scikit-image
+    torchvision
+    torch
+    runstats
+    pytorch-lightning
+    h5py
+    pyyaml
+    torchmetrics
+    pandas
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  disabledTestPaths = [
+    # much older version of pytorch-lightning is used
+    "tests/test_modules.py"
+  ];
+
+  pythonImportsCheck = [ "fastmri" ];
+
+  meta = {
+    description = "Pytorch-based MRI reconstruction tooling";
+    homepage = "https://github.com/facebookresearch/fastMRI";
+    changelog = "https://github.com/facebookresearch/fastMRI/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ osbm ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3e2d35671a11..7dfa5581ec91 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4509,6 +4509,8 @@ self: super: with self; {
     inherit (self) python;
   });
 
+  fastmri = callPackage ../development/python-modules/fastmri { };
+
   fastnumbers = callPackage ../development/python-modules/fastnumbers { };
 
   fastparquet = callPackage ../development/python-modules/fastparquet { };
