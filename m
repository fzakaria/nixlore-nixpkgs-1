From: "Jason Odoom" <jasonodoom@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.dmt-core: init at 2.1.0
Date: Tue, 20 Aug 2024 06:05:28 +0000
Message-ID: <336002.patch.4403dedba8dc@nixpkgs.nixlore.dev>
In-Reply-To: <336002@nixpkgs.nixlore.dev>
References: <336002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336002/commits/4403dedba8dc4e5fec8216bf471222081acd3d67
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Jack Leightcap <30168080+jleightcap@users.noreply.github.com>
Co-authored-by: Weijia Wang <9713184+wegank@users.noreply.github.com>
---
 .../python-modules/dmt-core/default.nix       | 84 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/development/python-modules/dmt-core/default.nix

diff --git a/pkgs/development/python-modules/dmt-core/default.nix b/pkgs/development/python-modules/dmt-core/default.nix
new file mode 100644
index 000000000000..1a3532ec36bd
--- /dev/null
+++ b/pkgs/development/python-modules/dmt-core/default.nix
@@ -0,0 +1,84 @@
+{
+  buildPythonPackage,
+  colormath,
+  cycler,
+  fetchPypi,
+  h5py,
+  joblib,
+  lib,
+  more-itertools,
+  numpy,
+  pandas,
+  pint,
+  pyarrow,
+  pytest,
+  pyyaml,
+  reprint,
+  requests,
+  scikit-rf,
+  scipy,
+  semver,
+  setuptools,
+  verilogae,
+}:
+
+buildPythonPackage rec {
+  pname = "dmt-core";
+  version = "2.1.0";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit version;
+    pname = "DMT_core";
+    hash = "sha256-489E+uNn4NgyCwxsUMEPH/1ZuM+5uNq4zx8F88rkHMU=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    colormath
+    cycler
+    h5py
+    joblib
+    more-itertools
+    pandas
+    pint
+    pyarrow
+    pytest
+    pyyaml
+    requests
+    scikit-rf
+    scipy
+    setuptools
+    numpy
+    semver
+  ];
+
+  nativeBuildInputs = [
+    reprint
+    verilogae
+  ];
+
+  preConfigure = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  pythonImportsCheck = [
+    "DMT.core"
+    "reprint"
+    "verilogae"
+  ];
+
+  meta = {
+    changelog = "https://gitlab.com/dmt-development/dmt-core/-/blob/Version_${version}/CHANGELOG?ref_type=tags";
+    description = "Tool to help modeling engineers extract model parameters, run circuit and TCAD simulations and automate infrastructure";
+    homepage = "https://gitlab.com/dmt-development/dmt-core";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [
+      jasonodoom
+      jleightcap
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5ccbaf8226a8..b28215ab4981 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3608,6 +3608,8 @@ self: super: with self; {
 
   dmenu-python = callPackage ../development/python-modules/dmenu { };
 
+  dmt-core = callPackage ../development/python-modules/dmt-core { };
+
   dm-control = callPackage ../development/python-modules/dm-control { };
 
   dm-env = callPackage ../development/python-modules/dm-env { };
