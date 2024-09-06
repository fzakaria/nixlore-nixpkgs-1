From: "Tom Westerhout" <14264576+twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] primme: init at 3.3-pre
Date: Fri, 06 Sep 2024 11:37:48 +0000
Message-ID: <340062.patch.4510d9920b6f@nixpkgs.nixlore.dev>
In-Reply-To: <340062@nixpkgs.nixlore.dev>
References: <340062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340062/commits/4510d9920b6f36a2fe97f7ad72046c92cd0a4562
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/science/math/primme/default.nix | 37 +++++++++++++
 .../python-modules/primme/default.nix         | 52 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 93 insertions(+)
 create mode 100644 pkgs/development/libraries/science/math/primme/default.nix
 create mode 100644 pkgs/development/python-modules/primme/default.nix

diff --git a/pkgs/development/libraries/science/math/primme/default.nix b/pkgs/development/libraries/science/math/primme/default.nix
new file mode 100644
index 000000000000..f363824e6ba5
--- /dev/null
+++ b/pkgs/development/libraries/science/math/primme/default.nix
@@ -0,0 +1,37 @@
+{ blas
+, gnumake
+, fetchFromGitHub
+, gfortran
+, lapack
+, lib
+, stdenv
+}:
+
+stdenv.mkDerivation {
+  pname = "primme";
+  version = "3.3-pre";
+
+  src = fetchFromGitHub {
+    owner = "primme";
+    repo = "primme";
+    rev = "5dd94e36cfaaccf524d02d495f72b992609e59fb";
+    hash = "sha256-4LJr6TmrA0ZYKzHQigNd0mF5ZucPDF0KjEt9HUkwxmc=";
+  };
+
+  strictDeps = true;
+
+  makeFlags = lib.optionals blas.isILP64 [ "CFLAGS='$CFLAGS -DPRIMME_BLASINT_SIZE=64'" ];
+
+  nativeBuildInputs = [ gnumake gfortran ];
+  buildInputs = [ blas lapack ];
+
+  enableParallelBuilding = true;
+  doCheck = stdenv.hostPlatform == stdenv.buildPlatform;
+
+  meta = with lib; {
+    description = "PReconditioned Iterative MultiMethod Eigensolver for solving symmetric/Hermitian eigenvalue problems and singular value problems";
+    homepage = "https://www.cs.wm.edu/~andreas/software/";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ twesterhout ];
+  };
+}
diff --git a/pkgs/development/python-modules/primme/default.nix b/pkgs/development/python-modules/primme/default.nix
new file mode 100644
index 000000000000..3b7bd696b8b2
--- /dev/null
+++ b/pkgs/development/python-modules/primme/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, fetchFromGitHub
+, buildPythonPackage
+, blas
+, lapack
+, numpy
+, scipy
+, setuptools
+, cython
+, doCheck ? true
+}:
+
+assert (!blas.isILP64) && (!lapack.isILP64);
+assert numpy.blas == blas.provider;
+
+buildPythonPackage {
+  pname = "primme";
+  version = "3.2.2";
+  pyproject = true;
+
+  # The commit is ahead of 3.2.2 such that we benefit from a few important bug fixes.
+  src = fetchFromGitHub {
+    owner = "primme";
+    repo = "primme";
+    rev = "5dd94e36cfaaccf524d02d495f72b992609e59fb";
+    hash = "sha256-4LJr6TmrA0ZYKzHQigNd0mF5ZucPDF0KjEt9HUkwxmc=";
+  };
+
+  # setup.py requires a bunch of files to be present in the Python directory.
+  # These are not present in the git repo, but are generated (copied) by the
+  # `make update` command, so it's essential the we run it before invoking `pip`.
+  preConfigure = ''
+    cd Python/
+    make update
+  '';
+
+  strictDeps = true;
+
+  buildInputs = [ blas lapack ];
+  nativeBuildInputs = [ cython setuptools ];
+  propagatedBuildInputs = [ numpy scipy ];
+
+  enableParallelBuilding = true;
+  inherit doCheck;
+
+  meta = with lib; {
+    description = "PReconditioned Iterative MultiMethod Eigensolver for solving symmetric/Hermitian eigenvalue problems and singular value problems";
+    homepage = "https://www.cs.wm.edu/~andreas/software/";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ twesterhout ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fadf45056b6a..ee6211a7dbae 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38635,6 +38635,8 @@ with pkgs;
 
   pt = callPackage ../applications/misc/pt { };
 
+  primme = callPackage ../development/libraries/science/math/primme { };
+
   protocol = callPackage ../applications/networking/protocol { };
 
   pykms = callPackage ../tools/networking/pykms { };
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9d0c8f1966ac..0a708a639d40 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10838,6 +10838,8 @@ self: super: with self; {
 
   primer3 = callPackage ../development/python-modules/primer3 { };
 
+  primme = callPackage ../development/python-modules/primme { };
+
   priority = callPackage ../development/python-modules/priority { };
 
   prisma = callPackage ../development/python-modules/prisma { };
