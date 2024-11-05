From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.flaxlib: init at 0.0.1-a1
Date: Tue, 05 Nov 2024 15:42:01 +0000
Message-ID: <353862.patch.4d530aebe309@nixpkgs.nixlore.dev>
In-Reply-To: <353862@nixpkgs.nixlore.dev>
References: <353862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353862/commits/4d530aebe309e78e49b874aa360db7bd330691f9
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flaxlib/default.nix        | 61 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 63 insertions(+)
 create mode 100644 pkgs/development/python-modules/flaxlib/default.nix

diff --git a/pkgs/development/python-modules/flaxlib/default.nix b/pkgs/development/python-modules/flaxlib/default.nix
new file mode 100644
index 000000000000..2346c6c2cb44
--- /dev/null
+++ b/pkgs/development/python-modules/flaxlib/default.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  buildPythonPackage,
+  flax,
+  tomlq,
+  rustPlatform,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "flaxlib";
+  version = "0.0.1-a1";
+  pyproject = true;
+
+  inherit (flax) src;
+
+  sourceRoot = "${src.name}/flaxlib";
+
+  postPatch = ''
+    expected_version="$version"
+    actual_version=$(${lib.getExe tomlq} --file Cargo.toml "package.version")
+
+    if [ "$actual_version" != "$expected_version" ]; then
+      echo -e "\n\tERROR:"
+      echo -e "\tThe version of the flaxlib python package ($expected_version) does not match the one in its Cargo.toml file ($actual_version)"
+      echo -e "\tPlease update the version attribute of the nix python3Packages.flaxlib package."
+      exit 1
+    fi
+  '';
+
+  cargoDeps = rustPlatform.fetchCargoTarball {
+    inherit
+      pname
+      version
+      src
+      sourceRoot
+      ;
+    hash = "sha256-RPbMHnRdJaWKLU9Rkz39lmfibO20dnfZmLZqehHM3w4=";
+  };
+
+  nativeBuildInputs = [
+    rustPlatform.maturinBuildHook
+    rustPlatform.cargoSetupHook
+  ];
+
+  pythonImportsCheck = [ "flaxlib" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  # This package does not have tests (yet ?)
+  doCheck = false;
+
+  meta = {
+    description = "Rust library used internally by flax";
+    homepage = "https://github.com/google/flax/tree/main/flaxlib";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 154e746005fd..271beb930ae7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4663,6 +4663,8 @@ self: super: with self; {
 
   flax = callPackage ../development/python-modules/flax { };
 
+  flaxlib = callPackage ../development/python-modules/flaxlib { };
+
   fleep = callPackage ../development/python-modules/fleep { };
 
   flet = callPackage ../development/python-modules/flet { };
