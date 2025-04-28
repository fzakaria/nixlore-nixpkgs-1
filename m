From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python313Packages.meds-extract: init at 0.5.0
Date: Mon, 28 Apr 2025 19:48:42 +0000
Message-ID: <402605.patch.6f96311d9e70@nixpkgs.nixlore.dev>
In-Reply-To: <402605@nixpkgs.nixlore.dev>
References: <402605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402605/commits/6f96311d9e70a47207d3d5b629c791d384be8cfe
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/meds-extract/default.nix   | 81 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/development/python-modules/meds-extract/default.nix

diff --git a/pkgs/development/python-modules/meds-extract/default.nix b/pkgs/development/python-modules/meds-extract/default.nix
new file mode 100644
index 000000000000..bc5446c7d5a6
--- /dev/null
+++ b/pkgs/development/python-modules/meds-extract/default.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  hydra-core,
+  meds,
+  meds-transforms,
+  numpy,
+  polars,
+  pyarrow,
+  universal-pathlib,
+  hydra-joblib-launcher,
+  meds-testing-helpers,
+  pytestCheckHook,
+  pytest-cov-stub,
+  pytest-notebook,
+}:
+
+buildPythonPackage rec {
+  pname = "meds-extract";
+  version = "0.5.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "mmcdermott";
+    repo = "MEDS_extract";
+    rev = version;
+    hash = "sha256-/cALKE+xoGlneMMl+QK6soGwMMK4WgGgL2F8UqquDsQ=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    hydra-core
+    meds
+    meds-transforms
+    numpy
+    polars
+    pyarrow
+    universal-pathlib
+  ];
+
+  nativeCheckInputs = [
+    hydra-joblib-launcher
+    meds-testing-helpers
+    meds-transforms
+    pytestCheckHook
+    pytest-cov-stub
+    pytest-notebook
+  ];
+
+  preCheck = ''
+    rm -rf src/
+  '';
+
+  optional-dependencies = {
+    local_parallelism = [
+      hydra-joblib-launcher
+    ];
+    # Not in nixpkgs:
+    # slurm_parallelism = [
+    #   hydra-submitit-launcher
+    # ];
+  };
+
+  pythonImportsCheck = [
+    "MEDS_extract"
+  ];
+
+  meta = {
+    description = "Helpers to aid in building ETLs for MEDS datasets leveraging the MEDS-Transforms library";
+    homepage = "https://github.com/mmcdermott/MEDS_extract.git";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5540dcb785b2..3e8abdbdb1cd 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9213,6 +9213,8 @@ self: super: with self; {
 
   meds = callPackage ../development/python-modules/meds { };
 
+  meds-extract = callPackage ../development/python-modules/meds-extract { };
+
   meds-testing-helpers = callPackage ../development/python-modules/meds-testing-helpers { };
 
   meds-transforms = callPackage ../development/python-modules/meds-transforms { };
