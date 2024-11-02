From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.daltonlens: init at 0.1.5
Date: Sat, 02 Nov 2024 00:43:12 +0000
Message-ID: <353033.patch.db8c8b5413f3@nixpkgs.nixlore.dev>
In-Reply-To: <353033@nixpkgs.nixlore.dev>
References: <353033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353033/commits/db8c8b5413f3169f04b092353bd2a9f5d6c1663e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/daltonlens/default.nix     | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/daltonlens/default.nix

diff --git a/pkgs/development/python-modules/daltonlens/default.nix b/pkgs/development/python-modules/daltonlens/default.nix
new file mode 100644
index 000000000000..5410f4d2ab2e
--- /dev/null
+++ b/pkgs/development/python-modules/daltonlens/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  setuptools-git,
+  numpy,
+  pillow,
+  pytestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "daltonlens";
+  version = "0.1.5";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-T7fXlRdFtcVw5WURPqZhCmulUi1ZnCfCXgcLtTHeNas=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-git
+  ];
+
+  dependencies = [
+    numpy
+    pillow
+  ];
+
+  pythonImportsCheck = [
+    "daltonlens"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  pytestFlagsArray = [
+    "tests/"
+  ];
+
+  disabledTestPaths = [
+    "tests/test_generate.py"
+  ];
+
+  meta = {
+    description = "R&D companion package for the desktop application DaltonLens";
+    homepage = "https://github.com/DaltonLens/DaltonLens-Python";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ aleksana ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ae8070db1bb9..9f95f067f063 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2844,6 +2844,8 @@ self: super: with self; {
 
   dalle-mini = callPackage ../development/python-modules/dalle-mini { };
 
+  daltonlens = callPackage ../development/python-modules/daltonlens { };
+
   daphne = callPackage ../development/python-modules/daphne { };
 
   daqp = callPackage ../development/python-modules/daqp { };
