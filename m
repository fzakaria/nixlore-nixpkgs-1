From: "Peter3579" <170885528+Peter3579@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.slycot: init at 0.7.0
Date: Wed, 02 Jul 2025 11:53:23 +0000
Message-ID: <421765.patch.a0c2cdbdd920@nixpkgs.nixlore.dev>
In-Reply-To: <421765@nixpkgs.nixlore.dev>
References: <421765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421765/commits/a0c2cdbdd92085c4a818963a5c5ef53effb88f63
X-GitHub-Login: Peter3579
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/control/default.nix        |  4 +-
 .../python-modules/slycot/default.nix         | 80 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 84 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/slycot/default.nix

diff --git a/pkgs/development/python-modules/control/default.nix b/pkgs/development/python-modules/control/default.nix
index 599d6f68c0ce..880ce50c1a4e 100644
--- a/pkgs/development/python-modules/control/default.nix
+++ b/pkgs/development/python-modules/control/default.nix
@@ -12,6 +12,7 @@
   scipy,
   setuptools-scm,
   setuptools,
+  slycot,
 }:
 
 buildPythonPackage rec {
@@ -51,9 +52,8 @@ buildPythonPackage rec {
   ];
 
   optional-dependencies = {
-    # slycot is not in nixpkgs
-    # slycot = [ slycot ];
     cvxopt = [ cvxopt ];
+    slycot = [ slycot ];
   };
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/slycot/default.nix b/pkgs/development/python-modules/slycot/default.nix
new file mode 100644
index 000000000000..671f2d227eb5
--- /dev/null
+++ b/pkgs/development/python-modules/slycot/default.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  blas,
+  buildPythonPackage,
+  cmake,
+  fetchFromGitHub,
+  gfortran,
+  lapack,
+  ninja,
+  numpy,
+  pytestCheckHook,
+  pytest-timeout,
+  python,
+  scikit-build-core,
+  scipy,
+  setuptools-scm,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "slycot";
+  version = "0.7.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "python-control";
+    repo = "slycot";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-NOoxgOCng6fTaRP+oTS4aoQlHES8ZwD8iKYJ3CS1waQ=";
+    fetchSubmodules = true;
+  };
+
+  build-system = [
+    scikit-build-core
+    setuptools-scm
+  ];
+  dontUseCmakeConfigure = true;
+
+  nativeBuildInputs = [
+    cmake
+    gfortran
+    ninja
+  ];
+
+  buildInputs = [
+    blas
+    lapack
+  ];
+
+  dependencies = [ numpy ];
+
+  nativeCheckInputs = [
+    pytest-timeout
+    pytestCheckHook
+    scipy
+  ];
+
+  preCheck = ''
+    rm -rf slycot
+  '';
+
+  pytestFlags = [
+    "--pyargs"
+    "slycot"
+  ];
+
+  pythonImportsCheck = [ "slycot" ];
+
+  meta = {
+    description = "Python wrapper for included SLICOT Fortran library";
+    changelog = "https://github.com/python-control/slycot/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/python-control/slycot";
+    license = with lib.licenses; [
+      gpl2Only # slycot wrapper
+      bsd3 # Fortran SLICOT library
+      gpl3Plus # GPL-3.0 for the GCC-exception runtime parts
+      bsd2 # BSD-2-Clause for specific build utilities
+    ];
+    maintainers = with lib.maintainers; [ Peter3579 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9492e8b4550b..bf74ee16c6de 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -19296,6 +19296,8 @@ self: super: with self; {
 
   sly = callPackage ../development/python-modules/sly { };
 
+  slycot = callPackage ../development/python-modules/slycot { };
+
   smart-meter-texas = callPackage ../development/python-modules/smart-meter-texas { };
 
   smart-open = callPackage ../development/python-modules/smart-open { };
