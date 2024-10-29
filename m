From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] mfem: init at 4.7
Date: Tue, 29 Oct 2024 14:12:01 +0000
Message-ID: <352118.patch.8b277ad5fa98@nixpkgs.nixlore.dev>
In-Reply-To: <352118@nixpkgs.nixlore.dev>
References: <352118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352118/commits/8b277ad5fa98c40f45848a13505c4f9e00caade3
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Init mfem built with optional dependencies mpi, suitesparse, mumps_par.
---
 pkgs/by-name/mf/mfem/package.nix | 72 ++++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)
 create mode 100644 pkgs/by-name/mf/mfem/package.nix

diff --git a/pkgs/by-name/mf/mfem/package.nix b/pkgs/by-name/mf/mfem/package.nix
new file mode 100644
index 000000000000..fe57628f2372
--- /dev/null
+++ b/pkgs/by-name/mf/mfem/package.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  gfortran,
+  mpi,
+  mpiCheckPhaseHook,
+  blas,
+  hypre,
+  metis,
+  suitesparse,
+  mumps_par,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mfem";
+  version = "4.7";
+
+  src = fetchFromGitHub {
+    owner = "mfem";
+    repo = "mfem";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-NJI8ABsfnnzMETfyscpNX8qK72BFF9FfxsY0J48aRtg=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    gfortran
+  ];
+
+  buildInputs = [
+    mpi
+    blas
+    hypre
+    metis
+    suitesparse
+    mumps_par
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "MFEM_ENABLE_TESTING" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "MFEM_USE_MPI" true)
+    (lib.cmakeBool "MFEM_USE_SUITESPARSE" true)
+    (lib.cmakeBool "MFEM_USE_MUMPS" true)
+    (lib.cmakeFeature "MUMPS_REQUIRED_PACKAGES" (
+      lib.concatStringsSep ";" (
+        [
+          "MPI"
+          "MPI_Fortran"
+          "METIS"
+          "ScaLAPACK"
+          "LAPACK"
+          "BLAS"
+        ]
+        ++ lib.optional mumps_par.withParmetis "ParMETIS"
+      )
+    ))
+  ];
+
+  doCheck = true;
+
+  nativeCheckInputs = [ mpiCheckPhaseHook ];
+
+  meta = {
+    description = "Free, lightweight, scalable C++ library for finite element methods";
+    homepage = "https://mfem.org";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ qbisi ];
+    platforms = lib.platforms.linux;
+  };
+})
