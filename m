From: "Johan Herland" <johan@herland.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pytorch-memlab: init at 0.3.0
Date: Wed, 02 Jul 2025 14:30:45 +0000
Message-ID: <421806.patch.4a8f705f9e60@nixpkgs.nixlore.dev>
In-Reply-To: <421806@nixpkgs.nixlore.dev>
References: <421806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421806/commits/4a8f705f9e6090c3060bebe762cd51fdaaab77f8
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytorch-memlab/default.nix | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytorch-memlab/default.nix

diff --git a/pkgs/development/python-modules/pytorch-memlab/default.nix b/pkgs/development/python-modules/pytorch-memlab/default.nix
new file mode 100644
index 000000000000..c4a7fcf7a830
--- /dev/null
+++ b/pkgs/development/python-modules/pytorch-memlab/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  calmsize,
+  pandas,
+  torch,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "pytorch-memlab";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Stonesjtu";
+    repo = "pytorch_memlab";
+    tag = version;
+    hash = "sha256-wNgbipvi3vYr9Ka9hA7I+C4y8Nf6AiZXUoXX+qKtZ+I=";
+  };
+
+  build-system = [ setuptools ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  dependencies = [
+    calmsize
+    pandas
+    torch
+  ];
+
+  pythonImportsCheck = [ "pytorch_memlab" ];
+
+  # These tests require CUDA
+  disabledTestPaths = [
+    "test/test_courtesy.py"
+    "test/test_line_profiler.py"
+  ];
+
+  meta = {
+    description = "Simple and accurate CUDA memory management laboratory for pytorch";
+    homepage = "https://github.com/Stonesjtu/pytorch_memlab";
+    changelog = "https://github.com/Stonesjtu/pytorch_memlab/releases/tag/${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jherland ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5f4d3895fc5a..e2dcb5ad54aa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14777,6 +14777,8 @@ self: super: with self; {
 
   pytorch-lightning = callPackage ../development/python-modules/pytorch-lightning { };
 
+  pytorch-memlab = callPackage ../development/python-modules/pytorch-memlab { };
+
   pytorch-metric-learning = callPackage ../development/python-modules/pytorch-metric-learning { };
 
   pytorch-msssim = callPackage ../development/python-modules/pytorch-msssim { };
