From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ipywebrtc: init at 0.6.0
Date: Tue, 29 Apr 2025 17:00:02 +0000
Message-ID: <402858.patch.dc8938ef6574@nixpkgs.nixlore.dev>
In-Reply-To: <402858@nixpkgs.nixlore.dev>
References: <402858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402858/commits/dc8938ef657480ba4be1f7923a27c98e2a4c467b
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ipywebrtc/default.nix      | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/ipywebrtc/default.nix

diff --git a/pkgs/development/python-modules/ipywebrtc/default.nix b/pkgs/development/python-modules/ipywebrtc/default.nix
new file mode 100644
index 000000000000..ac3474e4f103
--- /dev/null
+++ b/pkgs/development/python-modules/ipywebrtc/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  ipywidgets,
+  jupyter-packaging,
+  jupyterlab,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "ipywebrtc";
+  version = "0.6.0";
+  pyproject = true;
+
+  # Cannot fetch from github (and build javascript from source), as it fails with
+  # > Extensions require a devDependency on @jupyterlab/builder@^4.4.1, you have a dependency on 3.0.6
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-+Kw8wCs2M7WfOIrvZ5Yc/1f5ACj9MDuziGxjw9Yx2hM=";
+  };
+
+  build-system = [
+    jupyter-packaging
+    jupyterlab
+    setuptools
+  ];
+
+  # It seems pythonRelaxDeps doesn't work for these
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "jupyter_packaging~=" "jupyter_packaging>=" \
+      --replace-fail "jupyterlab~=" "jupyterlab>="
+  '';
+
+  dependencies = [
+    ipywidgets
+  ];
+
+  # No tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "ipywebrtc" ];
+
+  meta = {
+    description = "WebRTC and MediaStream API exposed in the Jupyter notebook/lab.";
+    homepage = "https://github.com/maartenbreddels/ipywebrtc";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ flokli ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bb05b2d1c6de..c4635989e890 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6861,6 +6861,8 @@ self: super: with self; {
 
   ipyvuetify = callPackage ../development/python-modules/ipyvuetify { };
 
+  ipywebrtc = callPackage ../development/python-modules/ipywebrtc { };
+
   ipywidgets = callPackage ../development/python-modules/ipywidgets { };
 
   ipyxact = callPackage ../development/python-modules/ipyxact { };
