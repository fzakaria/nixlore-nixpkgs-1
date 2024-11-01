From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pytorch-bench: init at unstable-2024-07-18
Date: Fri, 01 Nov 2024 10:13:56 +0000
Message-ID: <352827.patch.f803fa80cc1d@nixpkgs.nixlore.dev>
In-Reply-To: <352827@nixpkgs.nixlore.dev>
References: <352827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352827/commits/f803fa80cc1d32370498d561c150abb88bb41d38
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pytorch-bench/default.nix  | 49 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 51 insertions(+)
 create mode 100644 pkgs/development/python-modules/pytorch-bench/default.nix

diff --git a/pkgs/development/python-modules/pytorch-bench/default.nix b/pkgs/development/python-modules/pytorch-bench/default.nix
new file mode 100644
index 000000000000..e705028b1db8
--- /dev/null
+++ b/pkgs/development/python-modules/pytorch-bench/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  colorama,
+  matplotlib,
+  numpy,
+  pynvml,
+  torch,
+  torchprofile,
+}:
+
+buildPythonPackage {
+  pname = "pytorch-bench";
+  version = "unstable-2024-07-18";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "MaximeGloesener";
+    repo = "torch-benchmark";
+    rev = "405a3fc2d147b43b4c1f7edb7aca0a60ba343ac5";
+    hash = "sha256-KU3dAf97A6lkMNTKRay23BMFQfn1ReAFNaJ0kG2RfnA=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    colorama
+    matplotlib
+    numpy
+    pynvml
+    torch
+    torchprofile
+  ];
+
+  pythonImportsCheck = [
+    "pytorch_bench"
+  ];
+
+  meta = {
+    description = "Benchmarking tool for torch";
+    homepage = "https://github.com/MaximeGloesener/torch-benchmark";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dec0803ece86..b68012dcf33f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13093,6 +13093,8 @@ self: super: with self; {
 
   pytools = callPackage ../development/python-modules/pytools { };
 
+  pytorch-bench = callPackage ../development/python-modules/pytorch-bench { };
+
   pytorch-lightning = callPackage ../development/python-modules/pytorch-lightning { };
 
   pytorch-metric-learning = callPackage ../development/python-modules/pytorch-metric-learning { };
