From: =?utf-8?q?Th=C3=A9o_Bori?= <theo1.bori@epitech.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.loompy: init at 3.0.7
Date: Mon, 23 Sep 2024 19:44:20 +0000
Message-ID: <344042.patch.857db009bc4a@nixpkgs.nixlore.dev>
In-Reply-To: <344042@nixpkgs.nixlore.dev>
References: <344042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/344042/commits/857db009bc4a0c13e0ece3ff8d515926f42b0e3f
X-GitHub-Login: theobori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/loompy/default.nix         | 56 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 58 insertions(+)
 create mode 100644 pkgs/development/python-modules/loompy/default.nix

diff --git a/pkgs/development/python-modules/loompy/default.nix b/pkgs/development/python-modules/loompy/default.nix
new file mode 100644
index 000000000000..1240a01be03a
--- /dev/null
+++ b/pkgs/development/python-modules/loompy/default.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  fetchPypi,
+  buildPythonPackage,
+  h5py,
+  numpy,
+  scipy,
+  numba,
+  click,
+  numpy-groupies,
+  setuptools,
+  pytestCheckHook,
+}:
+let
+  finalAttrs = {
+    pname = "loompy";
+    version = "3.0.7";
+    pyproject = true;
+
+    src = fetchPypi {
+      inherit (finalAttrs) pname version;
+      hash = "sha256-tc33tUc0xr7ToYHRGUevcK8sbg3K3AL9Docd8jL6qPQ=";
+    };
+
+    build-system = [ setuptools ];
+
+    dependencies = [
+      h5py
+      numpy
+      scipy
+      numba
+      click
+      numpy-groupies
+    ];
+
+    nativeCheckInputs = [ pytestCheckHook ];
+
+    # Deprecated numpy attributes access
+    disabledTests = [
+      "test_scan_with_default_ordering"
+      "test_get"
+    ];
+
+    pythonImportsCheck = [ "loompy" ];
+
+    meta = {
+      changelog = "https://github.com/linnarsson-lab/loompy/releases";
+      description = "Python implementation of the Loom file format";
+      homepage = "https://github.com/linnarsson-lab/loompy";
+      license = lib.licenses.bsd2;
+      maintainers = with lib.maintainers; [ theobori ];
+      mainProgram = "loompy";
+    };
+  };
+in
+buildPythonPackage finalAttrs
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 091be094c5b2..6829c74770f3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7407,6 +7407,8 @@ self: super: with self; {
 
   lomond = callPackage ../development/python-modules/lomond { };
 
+  loompy = callPackage ../development/python-modules/loompy { };
+
   loopy = callPackage ../development/python-modules/loopy { };
 
   looseversion = callPackage ../development/python-modules/looseversion { };
