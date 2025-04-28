From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python313Packages.meds-transforms: init at 0.6.1
Date: Mon, 28 Apr 2025 19:48:41 +0000
Message-ID: <402605.patch.17c0de145317@nixpkgs.nixlore.dev>
In-Reply-To: <402605@nixpkgs.nixlore.dev>
References: <402605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402605/commits/17c0de1453171185f6c44e96773c7398e319cb70
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../meds-transforms/default.nix               | 79 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/python-modules/meds-transforms/default.nix

diff --git a/pkgs/development/python-modules/meds-transforms/default.nix b/pkgs/development/python-modules/meds-transforms/default.nix
new file mode 100644
index 000000000000..31edaf6d5a84
--- /dev/null
+++ b/pkgs/development/python-modules/meds-transforms/default.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  filelock,
+  hydra-core,
+  meds,
+  meds-testing-helpers,
+  numpy,
+  polars,
+  pretty-print-directory,
+  pyarrow,
+  pytestCheckHook,
+  pytest-cov-stub,
+}:
+
+buildPythonPackage rec {
+  pname = "meds-transforms";
+  version = "0.6.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mmcdermott";
+    repo = "MEDS_transforms";
+    tag = version;
+    hash = "sha256-72PQK0MUC3hEDclvvkgV+t6LipyiGWqYew9ik9TOJM4=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    filelock
+    hydra-core
+    meds
+    meds-testing-helpers
+    numpy
+    polars
+    pretty-print-directory
+    pyarrow
+  ];
+
+  pythonRelaxDeps = [ "polars" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  pytestFlagsArray = [ "tests" ];
+
+  preCheck = ''
+    export PATH=$out/bin:$PATH
+  '';
+
+  disabledTests = [
+    # requires unpackaged optional dependencies
+    "test_example_pipeline_parallel"
+    # tries to run pip
+    "test_simple_example_pipeline"
+  ];
+
+  pythonImportsCheck = [
+    "MEDS_transforms"
+  ];
+
+  meta = {
+    description = "Simple set of Polars-based ETL and transformation functions for MEDS data";
+    homepage = "https://github.com/mmcdermott/MEDS_transforms";
+    changelog = "https://github.com/mmcdermott/MEDS_transforms/releases/tag/${src.tag}";
+    mainProgram = "MEDS_transform-pipeline";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b5b17f90e81e..5540dcb785b2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9215,6 +9215,8 @@ self: super: with self; {
 
   meds-testing-helpers = callPackage ../development/python-modules/meds-testing-helpers { };
 
+  meds-transforms = callPackage ../development/python-modules/meds-transforms { };
+
   medvol = callPackage ../development/python-modules/medvol { };
 
   meeko = callPackage ../development/python-modules/meeko { };
