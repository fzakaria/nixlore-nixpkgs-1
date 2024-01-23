From: "Someone Serge" <sergei.kozlukov@aalto.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] mpich: add cpi build as a passthru test
Date: Tue, 23 Jan 2024 03:09:29 +0000
Message-ID: <283071.patch.0a06b6d7084b@nixpkgs.nixlore.dev>
In-Reply-To: <283071@nixpkgs.nixlore.dev>
References: <283071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283071/commits/0a06b6d7084b6e28823e911162208cba321177b5
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 17dd38f46978cf7d0ed6780b298c5fb31f548e49)
---
 pkgs/development/libraries/mpich/default.nix  |  3 +++
 .../libraries/mpich/tests/CMakeLists.txt      | 10 +++++++
 .../libraries/mpich/tests/default.nix         | 27 +++++++++++++++++++
 3 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/libraries/mpich/tests/CMakeLists.txt
 create mode 100644 pkgs/development/libraries/mpich/tests/default.nix

diff --git a/pkgs/development/libraries/mpich/default.nix b/pkgs/development/libraries/mpich/default.nix
index 38a060570e61..e6a66e48855d 100644
--- a/pkgs/development/libraries/mpich/default.nix
+++ b/pkgs/development/libraries/mpich/default.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchurl,
+  callPackage,
   perl,
   gfortran,
   openssh,
@@ -110,6 +111,8 @@ stdenv.mkDerivation  rec {
     sed -i 's:FC="gfortran":FC=${gfortran}/bin/gfortran:' $out/bin/mpifort
   '';
 
+  passthru.tests.samples = callPackage ./tests { };
+
   meta = with lib; {
     broken =
       let
diff --git a/pkgs/development/libraries/mpich/tests/CMakeLists.txt b/pkgs/development/libraries/mpich/tests/CMakeLists.txt
new file mode 100644
index 000000000000..72e0718abf13
--- /dev/null
+++ b/pkgs/development/libraries/mpich/tests/CMakeLists.txt
@@ -0,0 +1,10 @@
+cmake_minimum_required(VERSION 3.17)
+project(mpich-tests LANGUAGES C)
+find_package(MPI REQUIRED)
+
+add_executable(cpi ./cpi.c)
+add_executable(cpi-asan ./cpi.c)
+
+target_link_libraries(cpi PRIVATE MPI::MPI_C)
+target_link_libraries(cpi-asan PRIVATE MPI::MPI_C -fsanitize=address)
+install(TARGETS cpi cpi-asan)
diff --git a/pkgs/development/libraries/mpich/tests/default.nix b/pkgs/development/libraries/mpich/tests/default.nix
new file mode 100644
index 000000000000..c3719a89cdda
--- /dev/null
+++ b/pkgs/development/libraries/mpich/tests/default.nix
@@ -0,0 +1,27 @@
+{
+  stdenv,
+  cmake,
+  mpi,
+  mpich,
+}:
+stdenv.mkDerivation {
+  pname = "${mpich.pname}-samples-${mpi.pname}";
+  inherit (mpich) version src;
+
+  # Interacting with autotools is cumbersome, so we build a small subset of
+  # examples using CMake instead.
+  postPatch = ''
+    cd examples
+    cat ${./CMakeLists.txt} > CMakeLists.txt
+  '';
+
+  nativeBuildInputs = [ cmake ];
+  buildInputs = [ mpi ];
+
+  passthru = {
+    inherit mpi;
+  };
+
+  # A simple MPI program that approximates Pi
+  meta.mainProgram = "cpi";
+}
