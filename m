From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ngsolve: init at 6.2.2405
Date: Tue, 12 Nov 2024 14:43:58 +0000
Message-ID: <355449.patch.4cf164d2965e@nixpkgs.nixlore.dev>
In-Reply-To: <355449@nixpkgs.nixlore.dev>
References: <355449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355449/commits/4cf164d2965ec4b76234d92d76f5d6feb9872aec
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ng/ngsolve/fix-find-mumps.patch  |  25 +++
 pkgs/by-name/ng/ngsolve/package.nix           | 170 ++++++++++++++++++
 .../ngsolve/tcl-script-add-python-path.patch  |  14 ++
 pkgs/top-level/python-packages.nix            |   2 +
 4 files changed, 211 insertions(+)
 create mode 100644 pkgs/by-name/ng/ngsolve/fix-find-mumps.patch
 create mode 100644 pkgs/by-name/ng/ngsolve/package.nix
 create mode 100644 pkgs/by-name/ng/ngsolve/tcl-script-add-python-path.patch

diff --git a/pkgs/by-name/ng/ngsolve/fix-find-mumps.patch b/pkgs/by-name/ng/ngsolve/fix-find-mumps.patch
new file mode 100644
index 000000000000..b5e0e072502e
--- /dev/null
+++ b/pkgs/by-name/ng/ngsolve/fix-find-mumps.patch
@@ -0,0 +1,25 @@
+diff --git a/cmake/cmake_modules/FindMUMPS.cmake b/cmake/cmake_modules/FindMUMPS.cmake
+index b3f880b46..b70481cd0 100644
+--- a/cmake/cmake_modules/FindMUMPS.cmake
++++ b/cmake/cmake_modules/FindMUMPS.cmake
+@@ -8,14 +8,14 @@ if(EXISTS ${MUMPS_DIR}/include/zmumps_c.h)
+     find_library(LIB_MUMPS_D dmumps PATHS ${MUMPS_DIR}/lib)
+     find_library(LIB_MUMPS_Z zmumps PATHS ${MUMPS_DIR}/lib)
+     find_library(LIB_PORD pord PATHS ${MUMPS_DIR}/lib)
+-    find_library(LIB_PARMETIS parmetis HINTS ${PARMETIS_DIR}/lib REQUIRED)
+-    find_library(LIB_METIS metis HINTS ${PARMETIS_DIR}/lib REQUIRED)
++    # find_library(LIB_PARMETIS parmetis HINTS ${PARMETIS_DIR}/lib REQUIRED)
++    # find_library(LIB_METIS metis HINTS ${PARMETIS_DIR}/lib REQUIRED)
+     
+-    if (NOT USE_MKL)
+-        find_library(LIB_SCALAPACK scalapack HINTS ${SCALAPACK_DIR}/lib REQUIRED)
+-    endif()
++    # if (NOT USE_MKL)
++    #     find_library(LIB_SCALAPACK scalapack HINTS ${SCALAPACK_DIR}/lib REQUIRED)
++    # endif()
+     
+-    set(MUMPS_LIBRARIES ${LIB_MUMPS_D} ${LIB_MUMPS_Z} ${LIB_MUMPS_COMMON} ${LIB_PARMETIS} ${LIB_METIS} ${LIB_SCALAPACK})
++    set(MUMPS_LIBRARIES ${LIB_MUMPS_D} ${LIB_MUMPS_Z} ${LIB_MUMPS_COMMON})
+ 
+     if (LIB_PORD)
+        list(APPEND MUMPS_LIBRARIES ${LIB_PORD})
diff --git a/pkgs/by-name/ng/ngsolve/package.nix b/pkgs/by-name/ng/ngsolve/package.nix
new file mode 100644
index 000000000000..a5c57dd66eab
--- /dev/null
+++ b/pkgs/by-name/ng/ngsolve/package.nix
@@ -0,0 +1,170 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  replaceVars,
+  makeWrapper,
+  gfortran,
+  mpi,
+  cmake,
+  python3Packages,
+  blas,
+  lapack,
+  mumps_par,
+  hypre,
+  suitesparse,
+  catch2,
+  mpiCheckPhaseHook,
+  avxSupport ? python3Packages.netgen-mesher.avxSupport,
+  avx2Support ? python3Packages.netgen-mesher.avx2Support,
+  avx512Support ? python3Packages.netgen-mesher.avx512Support,
+  advSimdSupport ? false,
+}:
+assert advSimdSupport -> stdenv.hostPlatform.isAarch64;
+let
+  ngscxxInclude = toString [
+    "-I${python3Packages.pybind11}/include"
+    "-I${python3Packages.netgen-mesher}/include"
+    "-I${python3Packages.netgen-mesher}/include/include"
+  ];
+  ngsldFlags = toString [
+    "-L${python3Packages.netgen-mesher}/lib"
+    "-L${mumps_par}/lib"
+    "-L${suitesparse}/lib"
+  ];
+  archFlags = toString (
+    lib.optional avxSupport "-mavx"
+    ++ lib.optional avx2Support "-mavx2"
+    ++ lib.optional avx512Support "-mavx512"
+    ++ lib.optional advSimdSupport "-march=armv8.3-a+simd"
+  );
+  wrapPythonPath = "$out/${python3Packages.python.sitePackages}:${
+    python3Packages.makePythonPath (
+      with python3Packages;
+      [
+        scipy
+        netgen-mesher
+      ]
+    )
+  }";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ngsolve";
+  version = "6.2.2501";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "ngsolve";
+    repo = "ngsolve";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-COba5y18i8PRcm3nmQDEB+H+2cbdA32wqMtxzCPOdO8=";
+  };
+
+  patches = [
+    # Add neccessary python path for standalone gui app netgen.
+    (replaceVars ./tcl-script-add-python-path.patch {
+      WRAP_PYTHONPATH = wrapPythonPath;
+    })
+    # looks for a shared mumps library
+    ./fix-find-mumps.patch
+  ];
+
+  postPatch = ''
+    sed -i "2i #include <paralleldofs.hpp>" comp/hypre_precond.hpp
+
+    substituteInPlace cmake/generate_version_file.cmake \
+      --replace-fail "Git REQUIRED" "Git"
+    echo "v${finalAttrs.version}-0" > version.txt
+
+    echo -e "add_custom_target(project_catch)" > cmake/external_projects/catch.cmake
+
+    echo -e "\nfrom mpi4py import MPI" >> tests/pytest/conftest.py
+
+    substituteInPlace py_tutorials/mixed.py tests/pytest/test_periodic.py \
+      --replace-fail "fes.FreeDofs()" "fes.FreeDofs(),inverse='umfpack'"
+
+    substituteInPlace python/CMakeLists.txt \
+      --replace-fail ''\'''${CMAKE_INSTALL_PREFIX}/''${NGSOLVE_INSTALL_DIR_PYTHON}' \
+                     ''\'''${CMAKE_INSTALL_PREFIX}/''${NGSOLVE_INSTALL_DIR_PYTHON}:$ENV{PYTHONPATH}'
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    gfortran
+    python3Packages.pybind11-stubgen
+    makeWrapper
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "ngscxx_includes" ngscxxInclude)
+    (lib.cmakeFeature "ngsld_flags" ngsldFlags)
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" archFlags)
+    (lib.cmakeFeature "NETGEN_DIR" "${python3Packages.netgen-mesher}")
+    (lib.cmakeFeature "CATCH_INCLUDE_DIR" "${catch2}/include/catch2")
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "USE_MPI" true)
+    (lib.cmakeBool "USE_HYPRE" true)
+    (lib.cmakeBool "USE_MUMPS" true)
+    (lib.cmakeBool "USE_SUPERBUILD" false)
+    (lib.cmakeBool "BUILD_STUB_FILES" true)
+    (lib.cmakeBool "BUILD_TESTING" finalAttrs.finalPackage.doInstallCheck)
+    (lib.cmakeBool "ENABLE_UNIT_TESTS" finalAttrs.finalPackage.doInstallCheck)
+  ];
+
+  buildInputs = [
+    blas
+    lapack
+    hypre
+    mumps_par
+    suitesparse
+    mpi
+  ];
+
+  propagatedBuildInputs = with python3Packages; [
+    scipy
+    netgen-mesher
+  ];
+
+  propagatedUserEnvPkgs = [ python3Packages.netgen-mesher ];
+
+  # Ngsolve.tcl is a tcl script to be sourced by netgen and share not be binary wrapped.
+  # It should not be placed in bin directory as python-env will wrap every executable in bin.
+  # We move it into $out/libexec and netgen will look for ngsolve.tcl in dir/../libexec for each dir in $PATH.
+  postFixup = ''
+    mkdir $out/libexec
+    mv $out/bin/ngsolve.tcl $out/libexec
+    wrapProgram  $out/bin/ngspy --set PYTHONPATH "${wrapPythonPath}:\$PYTHONPATH"
+  '';
+
+  doInstallCheck = true;
+
+  installCheckTarget = "test";
+
+  # Test on ngscxx/ngsld that they can compile/link without NIX_CFLAGS_COMPILE/NIX_LDFLAGS
+  preInstallCheck = ''
+    unset NIX_CFLAGS_COMPILE
+    unset NIX_LDFLAGS
+    export PYTHONPATH=$out/${python3Packages.python.sitePackages}:$PYTHONPATH
+    export PATH=$out/bin:$PATH
+  '';
+
+  nativeInstallCheckInputs = [
+    catch2
+    python3Packages.pytest
+    python3Packages.pythonImportsCheckHook
+    mpiCheckPhaseHook
+  ];
+
+  pythonImportsCheck = [ "ngsolve" ];
+
+  meta = {
+    homepage = "https://ngsolve.org";
+    description = "Multi-purpose finite element library";
+    license = lib.licenses.lgpl21Only;
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    maintainers = with lib.maintainers; [ qbisi ];
+  };
+})
diff --git a/pkgs/by-name/ng/ngsolve/tcl-script-add-python-path.patch b/pkgs/by-name/ng/ngsolve/tcl-script-add-python-path.patch
new file mode 100644
index 000000000000..7de67d90f560
--- /dev/null
+++ b/pkgs/by-name/ng/ngsolve/tcl-script-add-python-path.patch
@@ -0,0 +1,14 @@
+diff --git a/ngsolve.tcl b/ngsolve.tcl
+index 4b0e10795..4837911b5 100644
+--- a/ngsolve.tcl
++++ b/ngsolve.tcl
+@@ -1,4 +1,9 @@
+ puts "loading ngsolve library"
++if {[info exists env(PYTHONPATH)]} {
++    set env(PYTHONPATH) $env(PYTHONPATH):@WRAP_PYTHONPATH@
++} else {
++	set env(PYTHONPATH) @WRAP_PYTHONPATH@
++}
+ 
+ # netgen_library_dir is set from python in pip packages
+ if { [ info exists netgen_library_dir ] } {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index badafbee14a7..7981bcf4d4c9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9508,6 +9508,8 @@ self: super: with self; {
     inherit (pkgs) nftables;
   };
 
+  ngsolve = toPythonModule (pkgs.ngsolve.override { python3Packages = self; });
+
   nh3 = callPackage ../development/python-modules/nh3 { };
 
   nhc = callPackage ../development/python-modules/nhc { };
