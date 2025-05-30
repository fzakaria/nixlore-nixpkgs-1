From: "Allison Bentley" <allison@bentley.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/19] python3Packages.py4dstem: init at 0.14.18
Date: Fri, 30 May 2025 21:30:24 +0000
Message-ID: <412482.patch.91c73f2193d1@nixpkgs.nixlore.dev>
In-Reply-To: <412482@nixpkgs.nixlore.dev>
References: <412482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412482/commits/91c73f2193d122e7b8d0e8729382b59f788c1990
X-GitHub-Login: hcenge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/py4dstem/default.nix       | 69 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 71 insertions(+)
 create mode 100644 pkgs/development/python-modules/py4dstem/default.nix

diff --git a/pkgs/development/python-modules/py4dstem/default.nix b/pkgs/development/python-modules/py4dstem/default.nix
new file mode 100644
index 000000000000..5691d195ecdf
--- /dev/null
+++ b/pkgs/development/python-modules/py4dstem/default.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  numpy,
+  scipy,
+  h5py,
+  hdf5plugin,
+  ncempy,
+  matplotlib,
+  scikit-image,
+  scikit-learn,
+  scikit-optimize,
+  tqdm,
+  dill,
+  gdown,
+  dask,
+  distributed,
+  emdfile,
+  mpire,
+  threadpoolctl,
+  pylops,
+  colorspacious,
+}:
+
+buildPythonPackage rec {
+  pname = "py4dstem";
+  version = "0.14.18";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-m+3uWZRYKzqUg+kxNY+iZypQvU+UC4As79g3gNX4+d8=";
+  };
+
+  dependencies = [
+    numpy
+    scipy
+    h5py
+    hdf5plugin
+    ncempy
+    matplotlib
+    scikit-image
+    scikit-learn
+    scikit-optimize
+    tqdm
+    dill
+    gdown
+    dask
+    distributed
+    emdfile
+    mpire
+    threadpoolctl
+    pylops
+    colorspacious
+  ];
+
+  pythonImportsCheck = [ "py4DSTEM" ];
+
+  meta = with lib; {
+    description = "Set of Python tools for processing and analysis of four-dimensional scanning transmission electron microscopy (4D-STEM) data";
+    homepage = "https://github.com/py4dstem/py4DSTEM";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [
+      classic-ally
+      hcenge
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bcb89dc6038d..5e1aa4a3eac3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11946,6 +11946,8 @@ self: super: with self; {
 
   py3status = callPackage ../development/python-modules/py3status { };
 
+  py4dstem = callPackage ../development/python-modules/py4dstem { };
+
   py4j = callPackage ../development/python-modules/py4j { };
 
   py65 = callPackage ../development/python-modules/py65 { };
