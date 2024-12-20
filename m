From: "Bruno Bzeznik" <Bruno.Bzeznik@univ-grenoble-alpes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.xdas: init at 0.2.1
Date: Fri, 20 Dec 2024 11:54:05 +0000
Message-ID: <366785.patch.9e9c619a575a@nixpkgs.nixlore.dev>
In-Reply-To: <366785@nixpkgs.nixlore.dev>
References: <366785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366785/commits/9e9c619a575a48cf1c88a75f3b207b82cfd4d3f1
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/xdas/default.nix           | 104 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 106 insertions(+)
 create mode 100644 pkgs/development/python-modules/xdas/default.nix

diff --git a/pkgs/development/python-modules/xdas/default.nix b/pkgs/development/python-modules/xdas/default.nix
new file mode 100644
index 000000000000..6b7e16a9718d
--- /dev/null
+++ b/pkgs/development/python-modules/xdas/default.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  dask,
+  h5netcdf,
+  h5py,
+  hdf5plugin,
+  msgpack,
+  numba,
+  numpy,
+  obspy,
+  pandas,
+  plotly,
+  pyzmq,
+  scipy,
+  tqdm,
+  watchdog,
+  xarray,
+  xinterp,
+  black,
+  isort,
+  twine,
+  ipykernel,
+  matplotlib,
+  myst-nb,
+  pydata-sphinx-theme,
+  sphinx,
+  sphinx-copybutton,
+  sphinx-design,
+  pytest,
+  pytest-cov,
+  seisbench,
+  torch,
+}:
+
+buildPythonPackage rec {
+  pname = "xdas";
+  version = "0.2.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-LQK2w2hn2rTq3UNjkgjAQzlPb4omZrM/x/uIWomKZcM=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    dask
+    h5netcdf
+    h5py
+    hdf5plugin
+    msgpack
+    numba
+    numpy
+    obspy
+    pandas
+    plotly
+    pyzmq
+    scipy
+    tqdm
+    watchdog
+    xarray
+    xinterp
+  ];
+
+  optional-dependencies = {
+    dev = [
+      black
+      isort
+      twine
+    ];
+    docs = [
+      ipykernel
+      matplotlib
+      myst-nb
+      pydata-sphinx-theme
+      sphinx
+      sphinx-copybutton
+      sphinx-design
+    ];
+    tests = [
+      pytest
+      pytest-cov
+      seisbench
+      torch
+    ];
+  };
+
+  pythonImportsCheck = [
+    "xdas"
+  ];
+
+  meta = {
+    description = "Managing, processing and visualizing Distributed Acoustic Sensing (DAS) data";
+    homepage = "https://pypi.org/project/xdas";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ bzizou ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c48b28a7148a..3f60e66757a9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18161,6 +18161,8 @@ self: super: with self; {
 
   xcffib = callPackage ../development/python-modules/xcffib { };
 
+  xdas = callPackage ../development/python-modules/xdas { };
+
   xdg = callPackage ../development/python-modules/xdg { };
 
   xdg-base-dirs = callPackage ../development/python-modules/xdg-base-dirs { };
