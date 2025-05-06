From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python312Packages.fenics-basix: init at 0.9.0
Date: Tue, 06 May 2025 11:08:31 +0000
Message-ID: <404613.patch.e4778f3cd49d@nixpkgs.nixlore.dev>
In-Reply-To: <404613@nixpkgs.nixlore.dev>
References: <404613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404613/commits/e4778f3cd49df8333b2572d9e2c54a33dcb6ca7b
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fenics-basix/default.nix   | 81 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/development/python-modules/fenics-basix/default.nix

diff --git a/pkgs/development/python-modules/fenics-basix/default.nix b/pkgs/development/python-modules/fenics-basix/default.nix
new file mode 100644
index 000000000000..d48c7082805d
--- /dev/null
+++ b/pkgs/development/python-modules/fenics-basix/default.nix
@@ -0,0 +1,81 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  scikit-build-core,
+  nanobind,
+  cmake,
+  ninja,
+  pkg-config,
+  blas,
+  lapack,
+  numpy,
+  sympy,
+  scipy,
+  matplotlib,
+  fenics-ufl,
+  pytest-xdist,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "fenics-basix";
+  version = "0.9.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "fenics";
+    repo = "basix";
+    tag = "v${version}";
+    hash = "sha256-jLQMDt6zdl+oixd5Qevn4bvxBsXpTNcbH2Os6TC9sRQ=";
+  };
+
+  dontUseCmakeConfigure = true;
+
+  build-system = [
+    scikit-build-core
+    nanobind
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  buildInputs = [
+    blas
+    lapack
+  ];
+
+  # Prefer finding BLAS and LAPACK via pkg-config.
+  # Avoid using the Accelerate.framework from the Darwin SDK.
+  # Also, avoid mistaking BLAS for LAPACK.
+  env.CMAKE_ARGS = lib.cmakeBool "BLA_PREFER_PKGCONFIG" true;
+
+  pythonImportsCheck = [
+    "basix"
+  ];
+
+  nativeCheckInputs = [
+    sympy
+    scipy
+    matplotlib
+    fenics-ufl
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  meta = {
+    homepage = "https://fenicsproject.org";
+    downloadPage = "https://github.com/fenics/basix";
+    description = "Finite element definition and tabulation runtime library";
+    changelog = "https://github.com/fenics/basix/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cb008fa244ec..17f2ac93399d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4859,6 +4859,8 @@ self: super: with self; {
 
   fenics = callPackage ../development/python-modules/fenics { hdf5 = pkgs.hdf5_1_10; };
 
+  fenics-basix = callPackage ../development/python-modules/fenics-basix { };
+
   fenics-ufl = callPackage ../development/python-modules/fenics-ufl { };
 
   ffcv = callPackage ../development/python-modules/ffcv { };
