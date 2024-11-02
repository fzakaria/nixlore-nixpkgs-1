From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] python312Packages.jupyter-docprovider: init at 1.0.0
Date: Sat, 02 Nov 2024 01:06:53 +0000
Message-ID: <353035.patch.3e566da3a778@nixpkgs.nixlore.dev>
In-Reply-To: <353035@nixpkgs.nixlore.dev>
References: <353035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353035/commits/3e566da3a778fb66ef5a583f8282ac4c841c4d38
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jupyterlab/jupyter-collaboration/tree/main/projects/jupyter-docprovider
---
 .../jupyter-docprovider/default.nix           | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/jupyter-docprovider/default.nix

diff --git a/pkgs/development/python-modules/jupyter-docprovider/default.nix b/pkgs/development/python-modules/jupyter-docprovider/default.nix
new file mode 100644
index 000000000000..d32dc1b31140
--- /dev/null
+++ b/pkgs/development/python-modules/jupyter-docprovider/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  hatch-jupyter-builder,
+  jupyter-collaboration,
+}:
+
+buildPythonPackage rec {
+  pname = "jupyter-docprovider";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "jupyter_docprovider";
+    inherit version;
+    hash = "sha256-EcO3GqdbhRxawHwfSnjOHfFmYjpZy2NuuGc5CSW/xlY=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail ', "jupyterlab>=4.0.0"' ""
+  '';
+
+  build-system = [
+    hatchling
+    hatch-jupyter-builder
+  ];
+
+  pythonImportsCheck = [ "jupyter_docprovider" ];
+
+  # no tests
+  doCheck = false;
+
+  passthru.tests = jupyter-collaboration.tests;
+
+  meta = {
+    description = "JupyterLab/Jupyter Notebook 7+ extension integrating collaborative shared models";
+    homepage = "https://github.com/jupyterlab/jupyter-collaboration/tree/main/projects/jupyter-docprovider";
+    license = lib.licenses.bsd3;
+    maintainers = lib.teams.jupyter.members;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f2841ec66580..14b6da712c8c 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6642,6 +6642,8 @@ self: super: with self; {
 
   jupyter-core = callPackage ../development/python-modules/jupyter-core { };
 
+  jupyter-docprovider = callPackage ../development/python-modules/jupyter-docprovider { };
+
   jupyter-events = callPackage ../development/python-modules/jupyter-events { };
 
   jupyter-highlight-selected-word = callPackage ../development/python-modules/jupyter-highlight-selected-word { };
