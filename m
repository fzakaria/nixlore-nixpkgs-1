From: "Daniel Baker" <daniel.n.baker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] python3Packages.pgraph-python: init at 0.6.2
Date: Sun, 23 Jun 2024 05:54:41 +0000
Message-ID: <321912.patch.25ce010675cf@nixpkgs.nixlore.dev>
In-Reply-To: <321912@nixpkgs.nixlore.dev>
References: <321912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/321912/commits/25ce010675cff879c570a1970fa624a154b6187e
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Anthony Camarillo <anthony.camarillo.96@gmail.com>
---
 .../python-modules/pgraph-python/default.nix  | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/pgraph-python/default.nix

diff --git a/pkgs/development/python-modules/pgraph-python/default.nix b/pkgs/development/python-modules/pgraph-python/default.nix
new file mode 100644
index 000000000000..fee65e02d8fd
--- /dev/null
+++ b/pkgs/development/python-modules/pgraph-python/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  pythonOlder,
+  setuptools,
+  ansitable,
+  matplotlib,
+  numpy,
+  spatialmath-python,
+  pytest,
+  pytest-cov,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pgraph-python";
+  version = "0.6.2";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-SrrX3tkGd+TR/IMX3imMcGiUL4sonsmli/PTbWZucM8=";
+  };
+
+  nativeBuildInputs = [ setuptools ];
+
+  propagatedBuildInputs = [
+    ansitable
+    matplotlib
+    numpy
+    spatialmath-python
+  ];
+
+  passthru.optional-dependencies = {
+    dev = [
+      pytest
+      pytest-cov
+    ];
+  };
+
+  pythonImportsCheck = [ "pgraph" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = with lib; {
+    description = "Mathematical graphs for Python";
+    homepage = "https://pypi.org/project/pgraph-python/";
+    license = licenses.mit;
+    maintainers = with maintainers; [
+      djacu
+      a-camarillo
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 667be2eb683a..a82d9ef27025 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9852,6 +9852,8 @@ self: super: with self; {
 
   pypsrp = callPackage ../development/python-modules/pypsrp { };
 
+  pgraph-python = callPackage ../development/python-modules/pgraph-python { };
+
   phpserialize = callPackage ../development/python-modules/phpserialize { };
 
   phunspell = callPackage ../development/python-modules/phunspell { };
