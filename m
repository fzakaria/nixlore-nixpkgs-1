From: "Allison Bentley" <allison@bentley.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] python3Packages.atomap: init at 0.4.2
Date: Fri, 30 May 2025 21:30:19 +0000
Message-ID: <412482.patch.09736db6d022@nixpkgs.nixlore.dev>
In-Reply-To: <412482@nixpkgs.nixlore.dev>
References: <412482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/412482/commits/09736db6d0224839227143c9d5ca59887edf4c44
X-GitHub-Login: hcenge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/atomap/default.nix         | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/atomap/default.nix

diff --git a/pkgs/development/python-modules/atomap/default.nix b/pkgs/development/python-modules/atomap/default.nix
new file mode 100644
index 000000000000..0e28989c4907
--- /dev/null
+++ b/pkgs/development/python-modules/atomap/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  setuptools,
+
+  scipy,
+  numpy,
+  h5py,
+  matplotlib,
+  scikit-learn,
+  scikit-image,
+  hyperspy,
+  ase,
+  numba,
+  exspy,
+}:
+
+buildPythonPackage rec {
+  pname = "atomap";
+  version = "0.4.2";
+
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "sha256-1eQoNTXx8tpofuSqX47t+1xeVwhzrE9S5GsQzwvuk3U=";
+  };
+
+  buildInputs = [
+    setuptools
+  ];
+
+  dependencies = [
+    scipy
+    numpy
+    h5py
+    matplotlib
+    scikit-learn
+    scikit-image
+    hyperspy
+    ase
+    numba
+    exspy
+  ];
+
+  preInstallCheck = ''
+    export HOME=$(mktemp -d)
+  '';
+
+  pythonImportsCheck = [ "atomap.api" ];
+
+  meta = with lib; {
+    description = "Library for analysing atomic resolution images";
+    homepage = "https://atomap.org";
+    license = licenses.gpl3Only;
+    maintainers = with maintainers; [
+      classic-ally
+      hcenge
+    ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 44f3a6ea95e7..1c8e5f5b55d5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1054,6 +1054,8 @@ self: super: with self; {
 
   atom = callPackage ../development/python-modules/atom { };
 
+  atomap = callPackage ../development/python-modules/atomap { };
+
   atomiclong = callPackage ../development/python-modules/atomiclong { };
 
   atomicwrites = callPackage ../development/python-modules/atomicwrites { };
