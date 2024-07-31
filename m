From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/14] sleqp: init at 1.0.2
Date: Wed, 31 Jul 2024 17:47:52 +0000
Message-ID: <331343.patch.2064b01da307@nixpkgs.nixlore.dev>
In-Reply-To: <331343@nixpkgs.nixlore.dev>
References: <331343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331343/commits/2064b01da307387d0546511157dd023d3b3c0017
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sl/sleqp/package.nix  | 71 ++++++++++++++++++++++++++++++
 pkgs/top-level/python-packages.nix |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/by-name/sl/sleqp/package.nix

diff --git a/pkgs/by-name/sl/sleqp/package.nix b/pkgs/by-name/sl/sleqp/package.nix
new file mode 100644
index 000000000000..4ca9983ba2a7
--- /dev/null
+++ b/pkgs/by-name/sl/sleqp/package.nix
@@ -0,0 +1,71 @@
+{
+  blas,
+  check,
+  cmake,
+  doxygen,
+  fetchFromGitHub,
+  highs,
+  lapack,
+  lib,
+  pkg-config,
+  pythonSupport ? false,
+  python3Packages,
+  suitesparse,
+  stdenv,
+  trlib,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "sleqp";
+  version = "1.0.2";
+
+  src = fetchFromGitHub {
+    owner = "chrhansk";
+    repo = "sleqp";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-ycO7s13LT/Gi01XFjTeZQCN+TiAVlp2zXjrlI7vfgTk=";
+  };
+
+  postPatch = ''
+    substituteInPlace bindings/python/cmake/python_install.cmake.in \
+      --replace-fail "--no-deps" "--no-deps --no-cache-dir --no-build-isolation --prefix $out"
+  '';
+
+  nativeBuildInputs = [
+    doxygen
+    cmake
+    pkg-config
+  ];
+  buildInputs =
+    [
+      blas
+      check
+      highs
+      lapack
+      suitesparse
+      trlib
+    ]
+    ++ lib.optionals pythonSupport [
+      python3Packages.cython
+      python3Packages.numpy
+      python3Packages.pip
+      python3Packages.pytest
+      python3Packages.setuptools
+      python3Packages.scipy
+      python3Packages.tox
+      python3Packages.wheel
+    ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "SLEQP_ENABLE_PYTHON" pythonSupport)
+    "-DSLEQP_LPS=HiGHS"
+  ];
+
+  meta = {
+    description = "An active set-based NLP solver";
+    homepage = "https://github.com/chrhansk/sleqp";
+    changelog = "https://github.com/chrhansk/sleqp/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.lgpl3Only;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index adbe8fa74186..0c4088511f76 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14436,6 +14436,8 @@ self: super: with self; {
 
   sleepyq = callPackage ../development/python-modules/sleepyq { };
 
+  sleqp = toPythonModule (pkgs.sleqp.override { pythonSupport = true; python3Packages = self; });
+
   slicedimage = callPackage ../development/python-modules/slicedimage { };
 
   slicer = callPackage ../development/python-modules/slicer { };
