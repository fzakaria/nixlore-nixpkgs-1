From: "Eric Berquist" <eric.berquist@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.numpy-groupies: init at 0.11.2
Date: Sun, 04 Aug 2024 03:45:30 +0000
Message-ID: <332158.patch.e320b6a3e010@nixpkgs.nixlore.dev>
In-Reply-To: <332158@nixpkgs.nixlore.dev>
References: <332158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332158/commits/e320b6a3e01030c2f8920e33166487d85075999b
X-GitHub-Login: berquist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numpy-groupies/default.nix | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/numpy-groupies/default.nix

diff --git a/pkgs/development/python-modules/numpy-groupies/default.nix b/pkgs/development/python-modules/numpy-groupies/default.nix
new file mode 100644
index 000000000000..e09ce3abb7ba
--- /dev/null
+++ b/pkgs/development/python-modules/numpy-groupies/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pytestCheckHook,
+  setuptools,
+  setuptools-scm,
+  numpy,
+  numba,
+  pandas,
+  gitUpdater,
+}:
+
+buildPythonPackage rec {
+  pname = "numpy-groupies";
+  version = "0.11.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ml31415";
+    repo = "numpy-groupies";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-Eu+5SR28jIasKe1p7rvbq2yo3PGZRQWWdG3A5vGhnyM=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [ numpy ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    numba
+    pandas
+  ];
+
+  pythonImportsCheck = [ "numpy_groupies" ];
+
+  passthru.updateScript = gitUpdater { tagPrefix = "v"; };
+
+  meta = with lib; {
+    homepage = "https://github.com/ml31415/numpy-groupies";
+    changelog = "https://github.com/ml31415/numpy-groupies/releases/tag/v${version}";
+    description = "Optimised tools for group-indexing operations: aggregated sum and more";
+    license = licenses.bsd2;
+    maintainers = [ maintainers.berquist ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c6c3c64b0942..4a9438455c8b 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9228,6 +9228,8 @@ self: super: with self; {
   numpy_2 = callPackage ../development/python-modules/numpy/2.nix { };
   numpy = if self.pythonOlder "3.13" then numpy_1 else numpy_2;
 
+  numpy-groupies = callPackage ../development/python-modules/numpy-groupies { };
+
   numpy-stl = callPackage ../development/python-modules/numpy-stl { };
 
   numpyro = callPackage ../development/python-modules/numpyro { };
