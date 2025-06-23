From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.comet-maths: init at 1.0.7
Date: Mon, 23 Jun 2025 14:21:49 +0000
Message-ID: <419282.patch.44ee8d966586@nixpkgs.nixlore.dev>
In-Reply-To: <419282@nixpkgs.nixlore.dev>
References: <419282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419282/commits/44ee8d96658657a45e5fe6cded773d744b2fc198
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/comet-maths/default.nix    | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/comet-maths/default.nix

diff --git a/pkgs/development/python-modules/comet-maths/default.nix b/pkgs/development/python-modules/comet-maths/default.nix
new file mode 100644
index 000000000000..b6d429e7831e
--- /dev/null
+++ b/pkgs/development/python-modules/comet-maths/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  matplotlib,
+  numdifftools,
+  numpy,
+  scikit-learn,
+  scipy,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "comet-maths";
+  version = "1.0.7";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "comet_maths";
+    inherit (finalAttrs) version;
+    hash = "sha256-emmkDEtmeLXayMnwFN3lg5cbtV7FrwLXm6Mn3GpbuPc=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    matplotlib
+    numdifftools
+    numpy
+    scikit-learn
+    scipy
+  ];
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+  disabledTestPaths = [
+    # Requires punpy, which depends on comet_maths. We _have_ to disable this
+    # test to avoid a circular dependency chain.
+    "comet_maths/interpolation/tests/test_interpolation.py"
+  ];
+
+  meta = {
+    description = "Mathematical algorithms and tools to use within CoMet toolkit";
+    homepage = "https://comet-maths.readthedocs.io/en/latest/";
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dccbfc02f446..2a176bbc4687 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3527,6 +3527,8 @@ self: super: with self; {
 
   columnize = callPackage ../development/python-modules/columnize { };
 
+  comet-maths = callPackage ../development/python-modules/comet-maths { };
+
   comet-ml = callPackage ../development/python-modules/comet-ml { };
 
   cometblue-lite = callPackage ../development/python-modules/cometblue-lite { };
