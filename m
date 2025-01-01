From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.scikits-odes-daepack: init at 3.1.0
Date: Wed, 01 Jan 2025 03:45:12 +0000
Message-ID: <369846.patch.ade6b8dae638@nixpkgs.nixlore.dev>
In-Reply-To: <369846@nixpkgs.nixlore.dev>
References: <369846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369846/commits/ade6b8dae63804e823bebdbc961cb657392f145a
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../scikits-odes-daepack/default.nix          | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/scikits-odes-daepack/default.nix

diff --git a/pkgs/development/python-modules/scikits-odes-daepack/default.nix b/pkgs/development/python-modules/scikits-odes-daepack/default.nix
new file mode 100644
index 000000000000..228f1c007e7e
--- /dev/null
+++ b/pkgs/development/python-modules/scikits-odes-daepack/default.nix
@@ -0,0 +1,37 @@
+{
+  buildPythonPackage,
+  gfortran,
+  meson-python,
+  numpy,
+  scikits-odes-core,
+}:
+
+buildPythonPackage rec {
+  inherit (scikits-odes-core) version src;
+  pname = "scikits-odes-daepack";
+  pyproject = true;
+
+  sourceRoot = "${src.name}/packages/scikits-odes-daepack";
+
+  build-system = [
+    meson-python
+    numpy
+  ];
+
+  nativeBuildInputs = [ gfortran ];
+
+  dependencies = [
+    numpy
+    scikits-odes-core
+  ];
+
+  pythonImportsCheck = [ "scikits_odes_daepack" ];
+
+  # no tests
+  doCheck = false;
+
+  meta = scikits-odes-core.meta // {
+    description = "Wrapper around daepack";
+    homepage = "https://github.com/bmcage/odes/blob/master/packages/scikits-odes-daepack";
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a227ec80a193..7e0697449bad 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14458,6 +14458,8 @@ self: super: with self; {
 
   scikits-odes-core = callPackage ../development/python-modules/scikits-odes-core { };
 
+  scikits-odes-daepack = callPackage ../development/python-modules/scikits-odes-daepack { };
+
   scikit-tda = callPackage ../development/python-modules/scikit-tda { };
 
   scipy = callPackage ../development/python-modules/scipy { };
