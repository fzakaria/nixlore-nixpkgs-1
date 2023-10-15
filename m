From: "Madoura" <madouura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] ginkgo-hpc: init at 1.6.0
Date: Sun, 15 Oct 2023 05:31:47 +0000
Message-ID: <261155.patch.f81dcaa5b184@nixpkgs.nixlore.dev>
In-Reply-To: <261155@nixpkgs.nixlore.dev>
References: <261155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/261155/commits/f81dcaa5b1841ce60d6c9deac737ba672f9cdcec
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gi/ginkgo-hpc/overlays/benchmark.nix      | 37 ++++++++
 pkgs/by-name/gi/ginkgo-hpc/overlays/cuda.nix  | 24 +++++
 pkgs/by-name/gi/ginkgo-hpc/overlays/doc.nix   | 64 +++++++++++++
 pkgs/by-name/gi/ginkgo-hpc/overlays/dpc.nix   | 21 ++++
 .../gi/ginkgo-hpc/overlays/example.nix        | 40 ++++++++
 pkgs/by-name/gi/ginkgo-hpc/overlays/hip.nix   | 62 ++++++++++++
 pkgs/by-name/gi/ginkgo-hpc/overlays/test.nix  | 22 +++++
 pkgs/by-name/gi/ginkgo-hpc/package.nix        | 95 +++++++++++++++++++
 pkgs/by-name/gi/ginkgo-hpc/test.nix           | 17 ++++
 9 files changed, 382 insertions(+)
 create mode 100644 pkgs/by-name/gi/ginkgo-hpc/overlays/benchmark.nix
 create mode 100644 pkgs/by-name/gi/ginkgo-hpc/overlays/cuda.nix
 create mode 100644 pkgs/by-name/gi/ginkgo-hpc/overlays/doc.nix
 create mode 100644 pkgs/by-name/gi/ginkgo-hpc/overlays/dpc.nix
 create mode 100644 pkgs/by-name/gi/ginkgo-hpc/overlays/example.nix
 create mode 100644 pkgs/by-name/gi/ginkgo-hpc/overlays/hip.nix
 create mode 100644 pkgs/by-name/gi/ginkgo-hpc/overlays/test.nix
 create mode 100644 pkgs/by-name/gi/ginkgo-hpc/package.nix
 create mode 100644 pkgs/by-name/gi/ginkgo-hpc/test.nix

diff --git a/pkgs/by-name/gi/ginkgo-hpc/overlays/benchmark.nix b/pkgs/by-name/gi/ginkgo-hpc/overlays/benchmark.nix
new file mode 100644
index 000000000000..22d7c37718f6
--- /dev/null
+++ b/pkgs/by-name/gi/ginkgo-hpc/overlays/benchmark.nix
@@ -0,0 +1,37 @@
+{ lib
+, gflags
+, rapidjson-unstable
+}:
+
+_: prev: {
+  pname = "${prev.pname}-benchmark";
+
+  buildInputs = prev.buildInputs ++ [
+    gflags
+    rapidjson-unstable
+  ];
+
+  cmakeFlags = prev.cmakeFlags ++ [
+    (lib.cmakeBool "GINKGO_BUILD_BENCHMARKS" true)
+  ];
+
+  postPatch = prev.postPatch + ''
+    # `rapidjson` doesn't have a shared library for this to link to?
+    substituteInPlace benchmark/CMakeLists.txt \
+      --replace " rapidjson)" ")"
+  '';
+
+  postInstall = prev.postInstall + ''
+    mkdir -p $out/bin
+
+    find benchmark -type f -executable \
+      -exec patchelf {} --shrink-rpath --allowed-rpath-prefixes "$NIX_STORE" \; \
+      -exec mv {} $out/bin \;
+  '';
+
+  passthru = {
+    inherit (prev.passthru) mpi openmp;
+  };
+
+  meta.broken = lib.hasSuffix "-hip" prev.pname; # This release likely uses an outdated rocThrust release
+}
diff --git a/pkgs/by-name/gi/ginkgo-hpc/overlays/cuda.nix b/pkgs/by-name/gi/ginkgo-hpc/overlays/cuda.nix
new file mode 100644
index 000000000000..6c7085e48f63
--- /dev/null
+++ b/pkgs/by-name/gi/ginkgo-hpc/overlays/cuda.nix
@@ -0,0 +1,24 @@
+{ lib
+, mpi-cuda
+, cudaPackages
+, cudaGPUTargets ? with cudaPackages.cudaFlags; (map dropDot cudaCapabilities)
+}:
+
+_: prev: {
+  pname = "${prev.pname}-cuda";
+  nativeBuildInputs = with cudaPackages; prev.nativeBuildInputs ++ [ cudatoolkit ];
+
+  cmakeFlags = with cudaPackages; prev.cmakeFlags ++ [
+    (lib.cmakeFeature "CMAKE_CXX_COMPILER" "${cudatoolkit.cc}/bin/c++")
+    (lib.cmakeFeature "CMAKE_C_COMPILER" "${cudatoolkit.cc}/bin/cc")
+    (lib.cmakeBool "GINKGO_BUILD_CUDA" true)
+    (lib.cmakeFeature "GINKGO_CUDA_ARCHITECTURES" (lib.concatStringsSep ";" cudaGPUTargets))
+    (lib.cmakeBool "GINKGO_FORCE_GPU_AWARE_MPI" true)
+    (lib.cmakeBool "GINKGO_WITH_CCACHE" false)
+  ];
+
+  passthru = {
+    inherit (prev.passthru) openmp test example benchmark impureTests;
+    mpi = mpi-cuda;
+  };
+}
diff --git a/pkgs/by-name/gi/ginkgo-hpc/overlays/doc.nix b/pkgs/by-name/gi/ginkgo-hpc/overlays/doc.nix
new file mode 100644
index 000000000000..292f8a7f24ed
--- /dev/null
+++ b/pkgs/by-name/gi/ginkgo-hpc/overlays/doc.nix
@@ -0,0 +1,64 @@
+{ lib
+, doxygen
+, graphviz
+, texlive
+, perl
+, fontconfig
+}:
+
+let
+  latex = texlive.combine {
+    inherit (texlive)
+      scheme-small
+      latexmk
+      tex-gyre
+      fncychap
+      wrapfig
+      capt-of
+      framed
+      needspace
+      tabulary
+      varwidth
+      titlesec
+      newunicodechar;
+  };
+in _: prev: {
+  pname = "${prev.pname}-doc";
+
+  nativeBuildInputs = prev.nativeBuildInputs ++ [
+    doxygen
+    graphviz
+    perl
+    latex
+  ];
+
+  cmakeFlags = prev.cmakeFlags ++ [
+    (lib.cmakeBool "GINKGO_BUILD_REFERENCE" false)
+    (lib.cmakeBool "GINKGO_BUILD_OMP" false)
+    (lib.cmakeBool "GINKGO_BUILD_MPI" false)
+    (lib.cmakeBool "GINKGO_MIXED_PRECISION" false)
+    (lib.cmakeBool "GINKGO_BUILD_DOC" true)
+    (lib.cmakeBool "GINKGO_DOC_GENERATE_PDF" false)
+    (lib.cmakeBool "GINKGO_DOC_GENERATE_DEV" true)
+    (lib.cmakeBool "GINKGO_DOC_GENERATE_EXAMPLES" true)
+  ];
+
+  postPatch = prev.postPatch + ''
+    export HOME=$(mktemp -d)
+    export FONTCONFIG_FILE=${lib.getOutput "out" fontconfig}/etc/fonts/fonts.conf
+    patchShebangs doc
+  '';
+
+  postInstall = prev.postInstall + ''
+    rm -rf $out
+    mkdir -p $out/share/ginkgo
+    mv doc/usr $out/share/ginkgo/usr
+    mv doc/dev $out/share/ginkgo/dev
+    mv doc/examples $out/share/ginkgo/examples
+    rm -rf $out/share/ginkgo/examples/{CMakeFiles,cmake_install.cmake,Makefile}
+  '';
+
+  passthru = {
+    inherit (prev.passthru) mpi openmp;
+  };
+}
diff --git a/pkgs/by-name/gi/ginkgo-hpc/overlays/dpc.nix b/pkgs/by-name/gi/ginkgo-hpc/overlays/dpc.nix
new file mode 100644
index 000000000000..58be4bd31608
--- /dev/null
+++ b/pkgs/by-name/gi/ginkgo-hpc/overlays/dpc.nix
@@ -0,0 +1,21 @@
+{ lib }:
+
+_: prev: {
+  pname = "${prev.pname}-dpc";
+  # nativeBuildInputs = prev.nativeBuildInputs ++ [ oneDPL ];
+  # buildInputs = prev.buildInputs ++ [ oneMKL ];
+
+  cmakeFlags = prev.cmakeFlags ++ [
+    # (lib.cmakeFeature "CMAKE_CXX_COMPILER" "${dpcpp}/bin/c++")
+    # (lib.cmakeFeature "CMAKE_C_COMPILER" "${dpcpp}/bin/cc")
+    (lib.cmakeBool "GINKGO_BUILD_DPCPP" true)
+    (lib.cmakeBool "GINKGO_FORCE_GPU_AWARE_MPI" true)
+  ];
+
+  passthru = {
+    inherit (prev.passthru) mpi openmp test example benchmark impureTests;
+  };
+
+  # Don't have the deps, someone else can work on Intel stuff
+  meta.broken = true;
+}
diff --git a/pkgs/by-name/gi/ginkgo-hpc/overlays/example.nix b/pkgs/by-name/gi/ginkgo-hpc/overlays/example.nix
new file mode 100644
index 000000000000..48b826a85b53
--- /dev/null
+++ b/pkgs/by-name/gi/ginkgo-hpc/overlays/example.nix
@@ -0,0 +1,40 @@
+{ lib
+, opencv
+, kokkos
+}:
+
+_: prev: {
+  pname = "${prev.pname}-example";
+
+  buildInputs = prev.buildInputs ++ [
+    opencv
+    kokkos
+  ];
+
+  cmakeFlags = prev.cmakeFlags ++ [
+    (lib.cmakeBool "GINKGO_BUILD_EXAMPLES" true)
+  ];
+
+  postPatch = prev.postPatch + ''
+    patchShebangs examples
+
+    # Guess a kokkos version mismatch with this release version
+    substituteInPlace examples/kokkos_assembly/kokkos_assembly.cpp \
+      --replace "Kokkos::Experimental::abs" "Kokkos::abs"
+  '';
+
+  postInstall = prev.postInstall + ''
+    mkdir -p $out/bin
+
+    find examples -type f -executable \
+      -exec patchelf {} --shrink-rpath --allowed-rpath-prefixes "$NIX_STORE" \; \
+      -exec mv {} $out/bin \;
+  '';
+
+  passthru = {
+    inherit (prev.passthru) mpi openmp;
+  };
+
+  # `libopencv_gapi.so.4.7.0: undefined reference to `std::condition_variable::wait(std::unique_lock<std::mutex>&)@GLIBCXX_3.4.30'`
+  meta.broken = lib.hasSuffix "-cuda" prev.pname;
+}
diff --git a/pkgs/by-name/gi/ginkgo-hpc/overlays/hip.nix b/pkgs/by-name/gi/ginkgo-hpc/overlays/hip.nix
new file mode 100644
index 000000000000..c7f83929e551
--- /dev/null
+++ b/pkgs/by-name/gi/ginkgo-hpc/overlays/hip.nix
@@ -0,0 +1,62 @@
+{ lib
+, mpi-rocm
+, rocmPackages
+, rocmUnfree
+, hipGPUTargets ? rocmPackages.clr.gpuTargets
+}:
+
+_: prev: {
+  pname = "${prev.pname}-hip";
+
+  nativeBuildInputs = with rocmPackages; prev.nativeBuildInputs ++ [
+    llvm.clang
+    clr
+  ];
+
+  buildInputs = with rocmPackages; prev.buildInputs ++ [
+    rocprim
+    rocthrust
+    hipblas
+    hipsparse
+    hiprand
+    hipfft
+  ] ++ lib.optionals rocmUnfree [
+    roctracer # Unfree due to hsa-amd-aqlprofile
+  ];
+
+  cmakeFlags = with rocmPackages; prev.cmakeFlags ++ [
+    (lib.cmakeFeature "CMAKE_CXX_COMPILER" "${llvm.clang}/bin/c++")
+    (lib.cmakeFeature "CMAKE_C_COMPILER" "${llvm.clang}/bin/cc")
+    (lib.cmakeFeature "CMAKE_MODULE_PATH" "${clr}/lib/cmake/hip")
+    (lib.cmakeBool "GINKGO_BUILD_HIP" true)
+    (lib.cmakeFeature "GINKGO_HIP_AMDGPU" (lib.concatStringsSep ";" hipGPUTargets))
+    (lib.cmakeFeature "HIP_PATH" "${clr}")
+    (lib.cmakeFeature "HIP_ROOT_DIR" "${clr}")
+    (lib.cmakeBool "GINKGO_FORCE_GPU_AWARE_MPI" true)
+  ] ++ lib.optionals rocmUnfree [
+    (lib.cmakeFeature "ROCTRACER_PATH" "${roctracer}/roctracer") # Unfree due to hsa-amd-aqlprofile
+  ];
+
+  postPatch = prev.postPatch + ''
+    # `--amdgpu-target` is deprecated
+    substituteInPlace cmake/hip.cmake \
+      --replace "--amdgpu-target" "--offload-arch"
+
+    # https://github.com/ginkgo-project/ginkgo/issues/1429
+    # Not ideal, but it's what we have until there's a real fix
+    substituteInPlace hip/CMakeLists.txt \
+      --replace "GKO_HIP_JACOBI_MAX_BLOCK_SIZE 64" "GKO_HIP_JACOBI_MAX_BLOCK_SIZE 32"
+
+    # Deprecation spam
+    substituteInPlace hip/{base,matrix,solver,test/{base,matrix}}/*.hip.{cpp,hpp} \
+      --replace "<hipblas.h>" "<hipblas/hipblas.h>" \
+      --replace "<hipsparse.h>" "<hipsparse/hipsparse.h>" \
+      --replace "<hipfft.h>" "<hipfft/hipfft.h>" 2>/dev/null
+  '';
+
+  passthru = {
+    inherit (prev.passthru) test example benchmark impureTests;
+    mpi = mpi-rocm;
+    openmp = rocmPackages.llvm.openmp;
+  };
+}
diff --git a/pkgs/by-name/gi/ginkgo-hpc/overlays/test.nix b/pkgs/by-name/gi/ginkgo-hpc/overlays/test.nix
new file mode 100644
index 000000000000..ffc2e4250e86
--- /dev/null
+++ b/pkgs/by-name/gi/ginkgo-hpc/overlays/test.nix
@@ -0,0 +1,22 @@
+{ lib
+, gtest
+, numactl
+}:
+
+_: prev: {
+  pname = "${prev.pname}-test";
+
+  buildInputs = prev.buildInputs ++ [
+    gtest
+    numactl
+  ];
+
+  cmakeFlags = prev.cmakeFlags ++ [
+    (lib.cmakeBool "GINKGO_BUILD_TESTS" true)
+    (lib.cmakeBool "GINKGO_FAST_TESTS" true)
+  ];
+
+  passthru = {
+    inherit (prev.passthru) mpi openmp impureTests;
+  };
+}
diff --git a/pkgs/by-name/gi/ginkgo-hpc/package.nix b/pkgs/by-name/gi/ginkgo-hpc/package.nix
new file mode 100644
index 000000000000..06bf65ba46ed
--- /dev/null
+++ b/pkgs/by-name/gi/ginkgo-hpc/package.nix
@@ -0,0 +1,95 @@
+{ lib
+, stdenv
+, callPackage
+, fetchFromGitHub
+, fetchpatch
+, gitUpdater
+, cmake
+, mpi
+, llvmPackages
+, papi
+, metis
+, hwloc
+, rocmUnfree ? false
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ginkgo-hpc";
+  version = "1.6.0";
+
+  src = fetchFromGitHub {
+    owner = "ginkgo-project";
+    repo = "ginkgo";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-uKUxlNlUe4HaPawEno9C57D5EFz63RB+Ei4HoIgyYjM=";
+  };
+
+  # https://github.com/ginkgo-project/ginkgo/issues/1428
+  patches = [
+    (fetchpatch {
+      name = "fix-hip-jacobi-transposition-compilation.patch";
+      url = "https://github.com/ginkgo-project/ginkgo/commit/094e58410c5fbdd7c74dbe548017d44f2b111667.patch";
+      hash = "sha256-JzKQW6XhqsBSQ0f53xuYzpkbbY5rrUFd0OvoqH57Oa0=";
+    })
+
+    (fetchpatch {
+      name = "avoid-changing-thread-indexing-scheme.patch";
+      url = "https://github.com/ginkgo-project/ginkgo/commit/a96bb1cb50217b5585abf01dab13d415e0b11b7f.patch";
+      hash = "sha256-abl7MK8j1tlbK1RPiREz82GKAKDGFY6QdjSZyQAY5Tw=";
+    })
+  ];
+
+  nativeBuildInputs = [ cmake ];
+
+  buildInputs = [
+    finalAttrs.passthru.mpi
+    finalAttrs.passthru.openmp
+    papi
+    metis
+    hwloc
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "GINKGO_BUILD_TESTS" false)
+    (lib.cmakeBool "GINKGO_BUILD_EXAMPLES" false)
+    (lib.cmakeBool "GINKGO_BUILD_BENCHMARKS" false)
+    (lib.cmakeBool "GINKGO_BUILD_REFERENCE" true)
+    (lib.cmakeBool "GINKGO_BUILD_OMP" true)
+    (lib.cmakeBool "GINKGO_BUILD_MPI" true)
+    (lib.cmakeBool "GINKGO_MIXED_PRECISION" true)
+  ];
+
+  # For passthru overlays
+  postPatch = "";
+  postInstall = "";
+
+  passthru = {
+    inherit mpi;
+    inherit (llvmPackages) openmp;
+    cuda = finalAttrs.finalPackage.overrideAttrs (callPackage ./overlays/cuda.nix { });
+    hip = finalAttrs.finalPackage.overrideAttrs (callPackage ./overlays/hip.nix { inherit rocmUnfree; });
+    dpc = finalAttrs.finalPackage.overrideAttrs (callPackage ./overlays/dpc.nix { });
+    doc = finalAttrs.finalPackage.overrideAttrs (callPackage ./overlays/doc.nix { });
+    test = finalAttrs.finalPackage.overrideAttrs (callPackage ./overlays/test.nix { });
+    example = finalAttrs.finalPackage.overrideAttrs (callPackage ./overlays/example.nix { });
+    benchmark = finalAttrs.finalPackage.overrideAttrs (callPackage ./overlays/benchmark.nix { });
+    updateScript = gitUpdater { rev-prefix = "v"; };
+
+    impureTests = {
+      runTests = callPackage ./test.nix {
+        ginkgo-hpc =
+          if lib.hasSuffix "-test" finalAttrs.pname then
+            finalAttrs.finalPackage.overrideAttrs { doCheck = true; }
+          else
+            finalAttrs.finalPackage.test.overrideAttrs { doCheck = true; };
+      };
+    };
+  };
+
+  meta = with lib; {
+    description = "Numerical linear algebra software package";
+    homepage = "https://github.com/ginkgo-project/ginkgo";
+    license = with licenses; [ bsd3 ];
+    maintainers = with maintainers; [ Madouura keldu ];
+  };
+})
diff --git a/pkgs/by-name/gi/ginkgo-hpc/test.nix b/pkgs/by-name/gi/ginkgo-hpc/test.nix
new file mode 100644
index 000000000000..500dedf565ee
--- /dev/null
+++ b/pkgs/by-name/gi/ginkgo-hpc/test.nix
@@ -0,0 +1,17 @@
+{ lib
+, makeImpureTest
+, ginkgo-hpc
+}:
+
+makeImpureTest {
+  name = "runTests";
+  testedPackage = "ginkgo-hpc" + lib.concatStringsSep "." (lib.splitString "-" (lib.removePrefix "ginkgo-hpc" ginkgo-hpc.pname));
+  sandboxPaths = [ "/sys" "/dev/dri" "/dev/kfd" ];
+
+  testScript = ''
+    echo "'${ginkgo-hpc.pname}' built successfully at '${ginkgo-hpc}'!"
+    echo "'${ginkgo-hpc.pname}' tests ran successfully!"
+  '';
+
+  meta.maintainers = with lib.maintainers; [ Madouura keldu ];
+}
