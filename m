From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.nglview: init at 3.1.4
Date: Thu, 02 Jan 2025 14:43:05 +0000
Message-ID: <370257.patch.14b42e61424b@nixpkgs.nixlore.dev>
In-Reply-To: <370257@nixpkgs.nixlore.dev>
References: <370257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370257/commits/14b42e61424bcd9a288ff4df2a0e894570f7393b
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nglview/default.nix        | 98 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 100 insertions(+)
 create mode 100644 pkgs/development/python-modules/nglview/default.nix

diff --git a/pkgs/development/python-modules/nglview/default.nix b/pkgs/development/python-modules/nglview/default.nix
new file mode 100644
index 000000000000..d68a906e304e
--- /dev/null
+++ b/pkgs/development/python-modules/nglview/default.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  buildPythonPackage,
+  pythonOlder,
+  fetchFromGitHub,
+  nodejs,
+  notebook,
+  ipywidgets,
+  ipykernel,
+  numpy,
+  runCommand,
+  jupyter-packaging,
+  jupyter-core,
+  notebook-shim,
+  setuptools-scm,
+  writableTmpDirAsHomeHook,
+  pytestCheckHook,
+  mock,
+  pillow,
+  ase,
+}:
+let
+  nodeModules = runCommand "nglview-node-modules" { } ''
+    mkdir -p $out/node_modules/@jupyter-widgets/base
+    cat > $out/node_modules/@jupyter-widgets/base/package.json <<EOF
+    {
+      "name": "@jupyter-widgets/base",
+      "version": "4.1.1",
+      "main": "lib/index.js"
+    }
+    EOF
+  '';
+in
+buildPythonPackage rec {
+  pname = "nglview";
+  version = "3.1.4";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "nglviewer";
+    repo = "nglview";
+    tag = "v${version}";
+    hash = "sha256-QY7rn6q67noWeoLn0RU2Sn5SeJON+Br/j+aNMlK1PDo=";
+  };
+
+  build-system = [
+    nodejs
+    jupyter-packaging
+    jupyter-core
+    notebook-shim
+    setuptools-scm
+    writableTmpDirAsHomeHook
+  ];
+
+  dependencies = [
+    notebook
+    ipywidgets
+    ipykernel
+    numpy
+  ];
+
+  preBuild = ''
+    cd js
+    cp -r ${nodeModules}/node_modules .
+    cd ..
+  '';
+
+  pythonImportsCheck = [ "nglview" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    mock
+    pillow
+    ase
+  ];
+
+  disabledTests = [
+    # requires parmed
+    "test_show_schrodinger"
+    # requires older moviepy
+    "test_movie_maker"
+  ];
+
+  postInstall = ''
+    mkdir -p $out/share/jupyter/nbextensions
+    cp -r nglview/static $out/share/jupyter/nbextensions/nglview-js-widgets
+  '';
+
+  meta = {
+    description = "IPython/Jupyter widget to interactively view molecular structures and trajectories";
+    homepage = "https://github.com/nglviewer/nglview";
+    changelog = "https://github.com/nglviewer/nglview/releases/tag/v${version}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ guelakais ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2410fd2a0d2a..5264737ca668 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9284,6 +9284,8 @@ self: super: with self; {
 
   ndcurves = toPythonModule (pkgs.ndcurves.override { python3Packages = self; pythonSupport = true; });
 
+  nglview = callPackage ../development/python-modules/nglview { };
+
   nomadnet = callPackage ../development/python-modules/nomadnet { };
 
   nonbloat-db = callPackage ../development/python-modules/nonbloat-db { };
