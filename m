From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] python312Packages.jupyter-collaboration-ui: init at 1.0.0
Date: Sat, 02 Nov 2024 01:06:52 +0000
Message-ID: <353035.patch.ab133a3158c9@nixpkgs.nixlore.dev>
In-Reply-To: <353035@nixpkgs.nixlore.dev>
References: <353035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353035/commits/ab133a3158c9f7b5d21bc1ef9ca36c064d680bca
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jupyterlab/jupyter-collaboration/tree/main/projects/jupyter-collaboration-ui
---
 .../jupyter-collaboration-ui/default.nix      | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/jupyter-collaboration-ui/default.nix

diff --git a/pkgs/development/python-modules/jupyter-collaboration-ui/default.nix b/pkgs/development/python-modules/jupyter-collaboration-ui/default.nix
new file mode 100644
index 000000000000..2e571e222c25
--- /dev/null
+++ b/pkgs/development/python-modules/jupyter-collaboration-ui/default.nix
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
+  pname = "jupyter-collaboration-ui";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "jupyter_collaboration_ui";
+    inherit version;
+    hash = "sha256-hTyUmLzRvexNTZxTv4Mbflm+OTW9j0HReLpAJuk/WnY=";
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
+  pythonImportsCheck = [ "jupyter_collaboration_ui" ];
+
+  # no tests
+  doCheck = false;
+
+  passthru.tests = jupyter-collaboration.tests;
+
+  meta = {
+    description = "JupyterLab/Jupyter Notebook 7+ extension providing user interface integration for real time collaboration";
+    homepage = "https://github.com/jupyterlab/jupyter-collaboration/tree/main/projects/jupyter-collaboration-ui";
+    license = lib.licenses.bsd3;
+    maintainers = lib.teams.jupyter.members;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ae8070db1bb9..f2841ec66580 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6634,6 +6634,8 @@ self: super: with self; {
 
   jupyter-collaboration = callPackage ../development/python-modules/jupyter-collaboration { };
 
+  jupyter-collaboration-ui = callPackage ../development/python-modules/jupyter-collaboration-ui { };
+
   jupyter-contrib-core = callPackage ../development/python-modules/jupyter-contrib-core { };
 
   jupyter-console = callPackage ../development/python-modules/jupyter-console { };
