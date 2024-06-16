From: "Jason Odoom" <jasonodoom@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.dmt-core: init at 2.1.0
Date: Sun, 16 Jun 2024 04:49:47 +0000
Message-ID: <320189.patch.9293d7bc3683@nixpkgs.nixlore.dev>
In-Reply-To: <320189@nixpkgs.nixlore.dev>
References: <320189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320189/commits/9293d7bc36837d960822aa3d07c459f37f5a0193
X-GitHub-Login: jasonodoom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/dmt-core/default.nix       | 78 +++++++++++++++++++
 1 file changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/dmt-core/default.nix

diff --git a/pkgs/development/python-modules/dmt-core/default.nix b/pkgs/development/python-modules/dmt-core/default.nix
new file mode 100644
index 000000000000..990f2517548c
--- /dev/null
+++ b/pkgs/development/python-modules/dmt-core/default.nix
@@ -0,0 +1,78 @@
+{
+  lib,
+  stdenv,
+  fetchPypi,
+  buildPythonPackage,
+  colormath,
+  cycler,
+  h5py,
+  joblib,
+  more-itertools,
+  pandas,
+  pint,
+  pyarrow,
+  pyyaml,
+  requests,
+  setuptools,
+  scikit-rf,
+  scipy,
+  numpy,
+  semver,
+  reprint,
+  verilogae,
+  pytestCheckHook,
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
+  build-system = [ setuptools ];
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
+    pyyaml
+    requests
+    scikit-rf
+    scipy
+    setuptools
+    numpy
+    semver
+    reprint
+    verilogae
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "DMT.core" ];
+
+  LD_LIBRARY_PATH = "${stdenv.cc.cc.lib}/lib/";
+
+  checkPhase = ''
+    export XDG_CONFIG_HOME=$PWD/config
+    mkdir -p $XDG_CONFIG_HOME/DMT
+    touch $XDG_CONFIG_HOME/DMT/DMT_config.yaml
+  '';
+
+  meta = {
+    changelog = "https://gitlab.com/dmt-development/dmt-core/-/blob/Version_${version}/CHANGELOG?ref_type=tags";
+    description = "Tool to help modeling engineers extract model parameters, run circuit and TCAD simulations and automate infrastructure";
+    homepage = "https://gitlab.com/dmt-development/dmt-core";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ jasonodoom ];
+  };
+}
