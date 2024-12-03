From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.triangle: init at 20230923
Date: Tue, 03 Dec 2024 16:35:24 +0000
Message-ID: <361486.patch.7a653a91eecf@nixpkgs.nixlore.dev>
In-Reply-To: <361486@nixpkgs.nixlore.dev>
References: <361486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361486/commits/7a653a91eecf8b9e159ab25c6650336e430b2706
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/triangle/default.nix       | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/triangle/default.nix

diff --git a/pkgs/development/python-modules/triangle/default.nix b/pkgs/development/python-modules/triangle/default.nix
new file mode 100644
index 000000000000..ecd08860c56f
--- /dev/null
+++ b/pkgs/development/python-modules/triangle/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  #pytestCheckHook,
+  cython,
+  setuptools,
+  numpy,
+}:
+
+buildPythonPackage rec {
+  pname = "triangle";
+  version = "20230923";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "drufat";
+    repo = "triangle";
+    rev = "v${version}";
+    hash = "sha256-S324XlaDHcXRFK0Gcm1UuS0phb2hOpuYGcw3YFs7i6I=";
+    fetchSubmodules = true;
+  };
+
+  build-system = [
+    cython
+    setuptools
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  nativeCheckInputs = [
+    # TODO: tests work outside of the package
+    # but importing the binary module fails while in pytestCheckHook
+    #pytestCheckHook
+  ];
+  pythonImportsCheck = [
+    "triangle"
+    "triangle.core" # binary submodule
+    "triangle.version" # python submodule
+  ];
+
+  meta = {
+    description = "Python bindings to the triangle library";
+    homepage = "https://github.com/drufat/triangle";
+    license = lib.licenses.lgpl3;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d18facd85026..76df60f27c01 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16254,6 +16254,8 @@ self: super: with self; {
 
   trezor = callPackage ../development/python-modules/trezor { };
 
+  triangle = callPackage ../development/python-modules/triangle { };
+
   trimesh = callPackage ../development/python-modules/trimesh { };
 
   trino-python-client = callPackage ../development/python-modules/trino-python-client { };
