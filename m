From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python312Packages.pyseries: init at 1.0.26
Date: Thu, 02 Jan 2025 10:50:24 +0000
Message-ID: <370182.patch.6a22aaca7219@nixpkgs.nixlore.dev>
In-Reply-To: <370182@nixpkgs.nixlore.dev>
References: <370182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370182/commits/6a22aaca7219ede672ab5361b30a3b472223d5fd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyseries/default.nix       | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyseries/default.nix

diff --git a/pkgs/development/python-modules/pyseries/default.nix b/pkgs/development/python-modules/pyseries/default.nix
new file mode 100644
index 000000000000..76003eb105af
--- /dev/null
+++ b/pkgs/development/python-modules/pyseries/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  deepdish,
+  matplotlib,
+  numpy,
+  obspy,
+  pandas,
+  pyedflib,
+  scikit-learn,
+  scipy,
+  seaborn,
+  tabulate,
+}:
+
+buildPythonPackage rec {
+  pname = "pyseries";
+  version = "1.0.26";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Cq+DXt0/6Ncae8OO+kaPuTCxouh0cFPHP+T8tGVXxXo=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonRemoveDeps = [
+    # sklearn is the old name of the scikit-learn package
+    "sklearn"
+  ];
+
+  dependencies = [
+    deepdish
+    matplotlib
+    numpy
+    obspy
+    pandas
+    pyedflib
+    scikit-learn
+    scipy
+    seaborn
+    tabulate
+  ];
+
+  pythonImportsCheck = [ "pyseries" ];
+
+  # no tests in the pypi archive
+  doCheck = false;
+
+  meta = {
+    description = "Package for statistical analysis of time-series data";
+    homepage = "https://pypi.org/project/pyseries/";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b5a48837f234..151fcf870f82 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10649,6 +10649,8 @@ self: super: with self; {
 
   pysequoia = callPackage ../development/python-modules/pysequoia { };
 
+  pyseries = callPackage ../development/python-modules/pyseries { };
+
   pyschemes = callPackage ../development/python-modules/pyschemes { };
 
   pyschlage = callPackage ../development/python-modules/pyschlage { };
