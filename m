From: "Allison Bentley" <allison@bentley.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] python3Packages.pyxem: init at 0.20.0
Date: Fri, 30 May 2025 21:30:17 +0000
Message-ID: <412482.patch.97ae8a31b881@nixpkgs.nixlore.dev>
In-Reply-To: <412482@nixpkgs.nixlore.dev>
References: <412482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412482/commits/97ae8a31b881eb8b7adabbfe7cb18665e5676762
X-GitHub-Login: hcenge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyxem/default.nix          | 81 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyxem/default.nix

diff --git a/pkgs/development/python-modules/pyxem/default.nix b/pkgs/development/python-modules/pyxem/default.nix
new file mode 100644
index 000000000000..90d96e0bf8bf
--- /dev/null
+++ b/pkgs/development/python-modules/pyxem/default.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  dask,
+  diffsims,
+  hyperspy,
+  h5py,
+  lmfit,
+  matplotlib,
+  numba,
+  numpy,
+  orix,
+  pooch,
+  psutil,
+  scikit-image,
+  scikit-learn,
+  shapely,
+  scipy,
+  tqdm,
+  traits,
+  transforms3d,
+  zarr,
+}:
+
+buildPythonPackage rec {
+  pname = "pyxem";
+  version = "0.20.0";
+
+  src = fetchFromGitHub {
+    owner = pname;
+    repo = pname;
+    rev = "v${version}";
+    hash = "sha256-QslpK528yH+loqtkuxF9jk5e0E3WnMKjLKNjMBMoXwU=";
+  };
+
+  disabled = pythonOlder "3.7";
+
+  dependencies = [
+    dask
+    diffsims
+    hyperspy
+    h5py
+    lmfit
+    matplotlib
+    numba
+    numpy
+    orix
+    pooch
+    psutil
+    scikit-image
+    scikit-learn
+    shapely
+    scipy
+    tqdm
+    traits
+    (transforms3d.overrideAttrs (oldAttrs: {
+      doCheck = false;
+      doInstallCheck = false;
+    })) # Issue with transforms3d package tests, will evaluate if this override is still needed with updates
+    zarr
+  ];
+
+  preInstallCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  pythonImportsCheck = [ "pyxem" ];
+
+  meta = with lib; {
+    description = "Python library for multi-dimensional diffraction microscopy";
+    homepage = "https://pyxem.readthedocs.io";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [
+      classic-ally
+      hcenge
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f49827b44a45..2e844bdeff86 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14704,6 +14704,8 @@ self: super: with self; {
 
   pyxdg = callPackage ../development/python-modules/pyxdg { };
 
+  pyxem = callPackage ../development/python-modules/pyxem { };
+
   pyxeoma = callPackage ../development/python-modules/pyxeoma { };
 
   pyxiaomigateway = callPackage ../development/python-modules/pyxiaomigateway { };
