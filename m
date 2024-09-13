From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.great-tables: init at 0.11.0
Date: Fri, 13 Sep 2024 16:19:21 +0000
Message-ID: <341616.patch.576a02afedfd@nixpkgs.nixlore.dev>
In-Reply-To: <341616@nixpkgs.nixlore.dev>
References: <341616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341616/commits/576a02afedfd192619beb5895fd078ec89c97ce9
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/great-tables/default.nix   | 86 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/development/python-modules/great-tables/default.nix

diff --git a/pkgs/development/python-modules/great-tables/default.nix b/pkgs/development/python-modules/great-tables/default.nix
new file mode 100644
index 000000000000..c3dabbc8233e
--- /dev/null
+++ b/pkgs/development/python-modules/great-tables/default.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  pytestCheckHook,
+  pytest-cov-stub,
+  babel,
+  commonmark,
+  htmltools,
+  importlib-metadata,
+  importlib-resources,
+  ipykernel,
+  ipython,
+  numpy,
+  typing-extensions,
+  pandas,
+  polars,
+  pyarrow,
+  requests,
+  syrupy,
+}:
+
+buildPythonPackage rec {
+  pname = "great-tables";
+  version = "0.11.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchFromGitHub {
+    owner = "posit-dev";
+    repo = "great-tables";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-ccS//fSFa6sytKv0izRxIdnHoNICr7P90Eo+v62RmVA=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    babel
+    commonmark
+    htmltools
+    importlib-metadata
+    importlib-resources
+    numpy
+    typing-extensions
+  ];
+
+  pythonImportsCheck = [ "great_tables" ];
+
+  nativeCheckInputs = [
+    ipykernel
+    ipython
+    pandas
+    polars
+    pyarrow
+    pytestCheckHook
+    pytest-cov-stub
+    requests
+    syrupy
+  ];
+
+  disabledTestPaths = [
+    "tests/test_shiny.py" # requires `shiny` python package, not in Nixpkgs
+  ];
+
+  disabledTests = [
+    # require selenium with chrome driver:
+    "test_save_image_file"
+    "test_save_non_png"
+  ];
+
+  meta = {
+    description = "Library for rendering and formatting dataframes";
+    homepage = "https://github.com/posit-dev/great-tables";
+    changelog = "https://github.com/posit-dev/great-tables/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fb1c6cdddf59..b4b279db6233 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5358,6 +5358,8 @@ self: super: with self; {
 
   greatfet = callPackage ../development/python-modules/greatfet { };
 
+  great-tables = callPackage ../development/python-modules/great-tables { };
+
   greeclimate = callPackage ../development/python-modules/greeclimate { };
 
   green = callPackage ../development/python-modules/green { };
