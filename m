From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python312Packages.scikits-odes-sundials: init at 3.1.0
Date: Wed, 01 Jan 2025 03:45:13 +0000
Message-ID: <369846.patch.2f6cfef5fbe2@nixpkgs.nixlore.dev>
In-Reply-To: <369846@nixpkgs.nixlore.dev>
References: <369846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369846/commits/2f6cfef5fbe298ac699025421db0d61253d2b821
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scikits-odes-sundials/default.nix         | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/scikits-odes-sundials/default.nix

diff --git a/pkgs/development/python-modules/scikits-odes-sundials/default.nix b/pkgs/development/python-modules/scikits-odes-sundials/default.nix
new file mode 100644
index 000000000000..42deba278c19
--- /dev/null
+++ b/pkgs/development/python-modules/scikits-odes-sundials/default.nix
@@ -0,0 +1,41 @@
+{
+  buildPythonPackage,
+  sundials,
+  cython,
+  numpy,
+  pkgconfig,
+  setuptools,
+  scikits-odes-core,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  inherit (scikits-odes-core) version src;
+  pname = "scikits-odes-sundials";
+  pyproject = true;
+
+  sourceRoot = "${src.name}/packages/scikits-odes-sundials";
+
+  build-system = [
+    cython
+    numpy
+    pkgconfig
+    setuptools
+  ];
+
+  buildInputs = [ sundials ];
+
+  dependencies = [
+    numpy
+    scikits-odes-core
+  ];
+
+  pythonImportsCheck = [ "scikits_odes_sundials" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  meta = scikits-odes-core.meta // {
+    description = "Sundials wrapper module for scikits-odes";
+    homepage = "https://github.com/bmcage/odes/blob/master/packages/scikits-odes-sundials";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7e0697449bad..69550a444fd5 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14460,6 +14460,8 @@ self: super: with self; {
 
   scikits-odes-daepack = callPackage ../development/python-modules/scikits-odes-daepack { };
 
+  scikits-odes-sundials = callPackage ../development/python-modules/scikits-odes-sundials { };
+
   scikit-tda = callPackage ../development/python-modules/scikit-tda { };
 
   scipy = callPackage ../development/python-modules/scipy { };
