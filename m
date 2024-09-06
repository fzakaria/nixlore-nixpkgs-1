From: "Tom Westerhout" <14264576+twesterhout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] primme: move the package definition to pkgs/by-name/pr
Date: Fri, 06 Sep 2024 11:37:50 +0000
Message-ID: <340062.patch.f1d0ef66f152@nixpkgs.nixlore.dev>
In-Reply-To: <340062@nixpkgs.nixlore.dev>
References: <340062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340062/commits/f1d0ef66f152abbc45b9d9667dd277b3a226be45
X-GitHub-Login: twesterhout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/primme/package.nix            | 44 +++++++++++++++++++
 .../libraries/science/math/primme/default.nix | 44 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 44 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/pr/primme/package.nix
 delete mode 100644 pkgs/development/libraries/science/math/primme/default.nix

diff --git a/pkgs/by-name/pr/primme/package.nix b/pkgs/by-name/pr/primme/package.nix
new file mode 100644
index 000000000000..da7d0833eefb
--- /dev/null
+++ b/pkgs/by-name/pr/primme/package.nix
@@ -0,0 +1,44 @@
+{
+  blas,
+  gnumake,
+  fetchFromGitHub,
+  gfortran,
+  lapack,
+  lib,
+  stdenv,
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
+  nativeBuildInputs = [
+    gnumake
+    gfortran
+  ];
+  buildInputs = [
+    blas
+    lapack
+  ];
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
diff --git a/pkgs/development/libraries/science/math/primme/default.nix b/pkgs/development/libraries/science/math/primme/default.nix
deleted file mode 100644
index da7d0833eefb..000000000000
--- a/pkgs/development/libraries/science/math/primme/default.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  blas,
-  gnumake,
-  fetchFromGitHub,
-  gfortran,
-  lapack,
-  lib,
-  stdenv,
-}:
-
-stdenv.mkDerivation {
-  pname = "primme";
-  version = "3.3-pre";
-
-  src = fetchFromGitHub {
-    owner = "primme";
-    repo = "primme";
-    rev = "5dd94e36cfaaccf524d02d495f72b992609e59fb";
-    hash = "sha256-4LJr6TmrA0ZYKzHQigNd0mF5ZucPDF0KjEt9HUkwxmc=";
-  };
-
-  strictDeps = true;
-
-  makeFlags = lib.optionals blas.isILP64 [ "CFLAGS='$CFLAGS -DPRIMME_BLASINT_SIZE=64'" ];
-
-  nativeBuildInputs = [
-    gnumake
-    gfortran
-  ];
-  buildInputs = [
-    blas
-    lapack
-  ];
-
-  enableParallelBuilding = true;
-  doCheck = stdenv.hostPlatform == stdenv.buildPlatform;
-
-  meta = with lib; {
-    description = "PReconditioned Iterative MultiMethod Eigensolver for solving symmetric/Hermitian eigenvalue problems and singular value problems";
-    homepage = "https://www.cs.wm.edu/~andreas/software/";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ twesterhout ];
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ee6211a7dbae..fadf45056b6a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -38635,8 +38635,6 @@ with pkgs;
 
   pt = callPackage ../applications/misc/pt { };
 
-  primme = callPackage ../development/libraries/science/math/primme { };
-
   protocol = callPackage ../applications/networking/protocol { };
 
   pykms = callPackage ../tools/networking/pykms { };
