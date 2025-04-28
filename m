From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python313Packages.meds-testing-helpers: init at 0.3.0
Date: Mon, 28 Apr 2025 19:48:39 +0000
Message-ID: <402605.patch.c1a8a8daaf61@nixpkgs.nixlore.dev>
In-Reply-To: <402605@nixpkgs.nixlore.dev>
References: <402605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402605/commits/c1a8a8daaf6167806dc70e40cde169b62e9fa30c
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../meds-testing-helpers/default.nix          | 68 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 70 insertions(+)
 create mode 100644 pkgs/development/python-modules/meds-testing-helpers/default.nix

diff --git a/pkgs/development/python-modules/meds-testing-helpers/default.nix b/pkgs/development/python-modules/meds-testing-helpers/default.nix
new file mode 100644
index 000000000000..364bb2ff1bd7
--- /dev/null
+++ b/pkgs/development/python-modules/meds-testing-helpers/default.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  annotated-types,
+  hydra-core,
+  meds,
+  numpy,
+  polars,
+  pyarrow,
+  pytestCheckHook,
+  pytimeparse,
+  pytest-cov-stub,
+}:
+
+buildPythonPackage rec {
+  pname = "meds-testing-helpers";
+  version = "0.3.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Medical-Event-Data-Standard";
+    repo = "meds_testing_helpers";
+    rev = version;
+    hash = "sha256-I9ohHNHi0GBe9agcKkGTuNtiWLuMle88hbRoODw9VnY=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    annotated-types
+    hydra-core
+    meds
+    numpy
+    polars
+    pyarrow
+    pytimeparse
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-cov-stub
+  ];
+
+  # tests do not support being run from root of source tree;
+  # also, src/ contains some additional doctests but some fail on aarch64
+  # due to formatting width issues
+  preCheck = ''
+    export PATH=$out/bin:$PATH
+    cd tests/
+  '';
+
+  pythonImportsCheck = [
+    "meds_testing_helpers"
+  ];
+
+  meta = {
+    description = "Testing, benchmarking, and synthetic data generation helpers for MEDS tools, pipelines, and models";
+    homepage = "https://meds-testing-helpers.readthedocs.io";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2ce5580300dd..86f9a4a072d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9213,6 +9213,8 @@ self: super: with self; {
 
   meds = callPackage ../development/python-modules/meds { };
 
+  meds-testing-helpers = callPackage ../development/python-modules/meds-testing-helpers { };
+
   medvol = callPackage ../development/python-modules/medvol { };
 
   meeko = callPackage ../development/python-modules/meeko { };
