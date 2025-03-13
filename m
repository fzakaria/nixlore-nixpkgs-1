From: "GueLaKais" <koroyeldiores@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] added nglview package declaration file
Date: Thu, 13 Mar 2025 18:17:36 +0000
Message-ID: <389581.patch.917e41bb9b22@nixpkgs.nixlore.dev>
In-Reply-To: <389581@nixpkgs.nixlore.dev>
References: <389581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389581/commits/917e41bb9b22c8d761635d5793ab9ee4ad673d5f
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/nglview/nglview.nix        | 77 +++++++++++++++++++
 1 file changed, 77 insertions(+)
 create mode 100644 pkgs/development/python-modules/nglview/nglview.nix

diff --git a/pkgs/development/python-modules/nglview/nglview.nix b/pkgs/development/python-modules/nglview/nglview.nix
new file mode 100644
index 000000000000..371ece99d823
--- /dev/null
+++ b/pkgs/development/python-modules/nglview/nglview.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nodejs,
+  notebook,
+  ipywidgets,
+  ipykernel,
+  numpy,
+  runCommand,
+  jupyter-packaging,
+  jupyter_core,
+  notebook-shim,
+}:
+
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
+  version = "3.0.3";
+
+  src = fetchFromGitHub {
+    owner = "arose";
+    repo = "nglview";
+    rev = "v${version}";
+    sha256 = "tkRz55W+iGKXZKqnAus3DmspS86td3mMuIVHz3pRCoI=";
+  };
+
+  nativeBuildInputs = [
+    nodejs
+    jupyter-packaging
+    jupyter_core
+    notebook-shim
+  ];
+
+  propagatedBuildInputs = [
+    notebook
+    ipywidgets
+    ipykernel
+    numpy
+  ];
+
+  postPatch = ''
+    substituteInPlace versioneer.py \
+      --replace "configparser.SafeConfigParser()" "configparser.ConfigParser()" \
+      --replace "parser.readfp(f)" "parser.read_file(f)"
+  '';
+
+  preBuild = ''
+    export HOME=$TMPDIR
+    cd js
+    cp -r ${nodeModules}/node_modules .
+    cd ..
+  '';
+
+  postInstall = ''
+    mkdir -p $out/share/jupyter/nbextensions
+    cp -r nglview/static $out/share/jupyter/nbextensions/nglview-js-widgets
+  '';
+
+  meta = with lib; {
+    description = "IPython/Jupyter widget to interactively view molecular structures and trajectories";
+    homepage = "https://github.com/arose/nglview";
+    license = licenses.mit;
+    maintainers = [ ];
+  };
+}
