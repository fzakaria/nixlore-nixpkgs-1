From: "Simon Babovic" <simon@babovic.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.scikit-network: init at 0.33.0
Date: Tue, 20 Aug 2024 19:03:28 +0000
Message-ID: <336136.patch.df2e781e36e8@nixpkgs.nixlore.dev>
In-Reply-To: <336136@nixpkgs.nixlore.dev>
References: <336136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336136/commits/df2e781e36e8c168903dec27abc8f9f54410aec3
X-GitHub-Login: SimShady
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/scikit-network/default.nix | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/scikit-network/default.nix

diff --git a/pkgs/development/python-modules/scikit-network/default.nix b/pkgs/development/python-modules/scikit-network/default.nix
new file mode 100644
index 000000000000..e72bd829cd3c
--- /dev/null
+++ b/pkgs/development/python-modules/scikit-network/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  cython,
+  setuptools,
+  numpy,
+  scipy,
+  pytestCheckHook,
+}:
+buildPythonPackage rec {
+  pname = "scikit-network";
+  version = "0.33.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
+
+  src = fetchPypi {
+    inherit version;
+    pname = "scikit-network";
+    hash = "sha256-9/fMAutCZ7Fqk4P2RiYVLlm6Q11td7GjVmW2/BvPVy0=";
+  };
+
+  # can be removed if https://github.com/sknetwork-team/scikit-network/pull/581 is merged
+  # pytest-runner actually is not a setup requirement
+  postPatch = ''
+    substituteInPlace setup.py \
+      --replace-fail "__builtins__.__NUMPY_SETUP__ = False" "__builtins__['__NUMPY_SETUP__'] = False" \
+      --replace-fail "setup_requirements = ['pytest-runner']" "setup_requirements = []"
+  '';
+
+  build-system = [
+    cython
+    setuptools
+    numpy
+    scipy
+  ];
+
+  dependencies = [
+    numpy
+    scipy
+  ];
+
+  # See https://github.com/NixOS/nixpkgs/issues/255262
+  preCheck = ''
+    cd $out
+  '';
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "sknetwork" ];
+
+  meta = {
+    description = "Free software library in Python for machine learning on graphs";
+    changelog = "https://github.com/sknetwork-team/scikit-network/blob/v${version}/HISTORY.rst";
+    homepage = "https://scikit-network.readthedocs.io";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ simonbabovic ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ce3728ea525a..acd1f35cdc38 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14156,6 +14156,8 @@ self: super: with self; {
 
   scikit-misc = callPackage ../development/python-modules/scikit-misc { };
 
+  scikit-network = callPackage ../development/python-modules/scikit-network { };
+
   scikit-optimize = callPackage ../development/python-modules/scikit-optimize { };
 
   scikit-posthocs = callPackage ../development/python-modules/scikit-posthocs { };
