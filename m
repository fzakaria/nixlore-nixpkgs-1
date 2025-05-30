From: "Allison Bentley" <allison@bentley.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] python3Packages.abtem: init at 1.0.6
Date: Fri, 30 May 2025 21:30:10 +0000
Message-ID: <412482.patch.6c7a51e850e4@nixpkgs.nixlore.dev>
In-Reply-To: <412482@nixpkgs.nixlore.dev>
References: <412482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412482/commits/6c7a51e850e41ff2a56db2f9525aa30a8a79a079
X-GitHub-Login: hcenge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/abtem/default.nix          | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/abtem/default.nix

diff --git a/pkgs/development/python-modules/abtem/default.nix b/pkgs/development/python-modules/abtem/default.nix
new file mode 100644
index 000000000000..2f4353ece289
--- /dev/null
+++ b/pkgs/development/python-modules/abtem/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  numpy,
+  pandas,
+  matplotlib,
+  pyfftw,
+  scipy,
+  numba,
+  dask,
+  distributed,
+  zarr,
+  ase,
+  threadpoolctl,
+  tabulate,
+  ipywidgets,
+  ipympl,
+  tqdm,
+}:
+
+buildPythonPackage rec {
+  pname = "abtem";
+  version = "1.0.6";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-S+7S9UBaWLdlWH4/hxZMMhQEbq6sL3SAxiMoWbXxmZY=";
+  };
+
+  dependencies = [
+    numpy
+    pandas
+    matplotlib
+    pyfftw
+    scipy
+    numba
+    dask
+    distributed
+    zarr
+    ase
+    threadpoolctl
+    tabulate
+    ipywidgets
+    ipympl
+    tqdm
+  ];
+
+  pythonImportsCheck = [ "abtem" ];
+
+  meta = with lib; {
+    description = "Provides a Python API for running simulations of (scanning) transmission electron microscopy images and diffraction patterns using the multislice or PRISM algorithms";
+    homepage = "https://github.com/abTEM/abTEM";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [
+      classic-ally
+      hcenge
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 88f2ec7df597..0439ba4ca3d5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -41,6 +41,8 @@ self: super: with self; {
 
   absl-py = callPackage ../development/python-modules/absl-py { };
 
+  abtem = callPackage ../development/python-modules/abtem { };
+
   accelerate = callPackage ../development/python-modules/accelerate { };
 
   accessible-pygments = callPackage ../development/python-modules/accessible-pygments { };
