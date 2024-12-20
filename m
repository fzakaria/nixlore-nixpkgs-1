From: "Bruno Bzeznik" <Bruno.Bzeznik@univ-grenoble-alpes.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.seisbench: init at 0.8.2
Date: Fri, 20 Dec 2024 11:54:04 +0000
Message-ID: <366785.patch.b408b3f71185@nixpkgs.nixlore.dev>
In-Reply-To: <366785@nixpkgs.nixlore.dev>
References: <366785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366785/commits/b408b3f71185cec10702ec29f20f62d67b3bab08
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/seisbench/default.nix      | 81 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/development/python-modules/seisbench/default.nix

diff --git a/pkgs/development/python-modules/seisbench/default.nix b/pkgs/development/python-modules/seisbench/default.nix
new file mode 100644
index 000000000000..a7b448b9d1a9
--- /dev/null
+++ b/pkgs/development/python-modules/seisbench/default.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  setuptools-scm,
+  wheel,
+  bottleneck,
+  h5py,
+  nest-asyncio,
+  numpy,
+  obspy,
+  pandas,
+  scipy,
+  torch,
+  tqdm,
+  black,
+  flake8,
+  isort,
+  pre-commit,
+  pytest,
+  pytest-asyncio,
+}:
+
+buildPythonPackage rec {
+  pname = "seisbench";
+  version = "0.8.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-Q22w1eshAz9FtUE3OWuXQUWIcqLVSyyIFa998Ib1UWM=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+    wheel
+  ];
+
+  dependencies = [
+    bottleneck
+    h5py
+    nest-asyncio
+    numpy
+    obspy
+    pandas
+    scipy
+    torch
+    tqdm
+  ];
+
+  optional-dependencies = {
+    development = [
+      black
+      flake8
+      isort
+      pre-commit
+    ];
+    tests = [
+      pytest
+      pytest-asyncio
+    ];
+  };
+
+  # Disabled because it tries to create a directory '/homeless-shelter/.seisbench'
+  #pythonImportsCheck = [
+  #  "seisbench"
+  #];
+
+  # Disable deps checking as we get a weird error with obspy:
+  #    obspy>=1.3.1 not satisfied by version 0.0.0+archive
+  dontCheckRuntimeDeps = true;
+
+  meta = {
+    description = "The seismological machine learning benchmark collection";
+    homepage = "https://pypi.org/project/seisbench/";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ bzizou ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b01d02c31370..c48b28a7148a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14565,6 +14565,8 @@ self: super: with self; {
     inherit (pkgs) cmake ninja;
   };
 
+  seisbench = callPackage ../development/python-modules/seisbench { };
+
   selenium = callPackage ../development/python-modules/selenium { };
 
   selenium-wire = callPackage ../development/python-modules/selenium-wire { };
