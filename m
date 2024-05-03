From: "Dustin Smith" <omg.qkqsb@aleeas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmerfem: init at 9.0 Elmer is a finite element software for multiphysical problems http://www.elmerfem.org/
Date: Fri, 03 May 2024 02:43:14 +0000
Message-ID: <308687.patch.fadec74becfa@nixpkgs.nixlore.dev>
In-Reply-To: <308687@nixpkgs.nixlore.dev>
References: <308687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/308687/commits/fadec74becfa79e3b9be941b09af4402d87bd0b2
X-GitHub-Login: qkqsb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix               |  7 ++++
 .../science/engineering/elmerfem/default.nix  | 42 +++++++++++++++++++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/applications/science/engineering/elmerfem/default.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 004fd4f49c32..5bcf45218010 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16471,6 +16471,13 @@
     githubId = 137406;
     name = "Joachim Schiele";
   };
+  qkqsb = {
+    email = "omg.qkqsb@aleeas.com";
+    github = "qkqsb";
+    githubId = 90565973;
+    name = "Dustin Smith";
+
+  };
   qoelet = {
     email = "kenny@machinesung.com";
     github = "qoelet";
diff --git a/pkgs/applications/science/engineering/elmerfem/default.nix b/pkgs/applications/science/engineering/elmerfem/default.nix
new file mode 100644
index 000000000000..bdd366a0da0d
--- /dev/null
+++ b/pkgs/applications/science/engineering/elmerfem/default.nix
@@ -0,0 +1,42 @@
+{ lib
+, stdenv
+, fetchFromGitHub
+, blas
+, arpack
+, lapack
+, blis
+, gfortran
+, vtk
+, mpi
+, cmake }:
+
+stdenv.mkDerivation rec {
+  pname = "elmerfem";
+  version = "9.0";
+  src = fetchFromGitHub {
+    owner = "ElmerCSC";
+    repo = "elmerfem";
+    rev = "1ed4eecf14703bd1c3adfafd03196642ca0e47e7";
+    sha256 = "1bx5p6538hhzcfvak5nfrfm7p10vb034r08wn9jm45j8b39v73np";
+  };
+  cmakeFlags = [
+    "-DCMAKE_BUILD_TYPE:STRING=Release"
+    "-DWITH_CONTRIB=ON"
+    "-DWITH_OpenMP:BOOL=TRUE"
+    "-DWITH_MPI:BOOL=TRUE"
+    "-DWITH_ScatteredDataInterpolator=ON"
+    "-DWITH_ElmerIce:BOOL=TRUE"
+    "-DWITH_QT5=TRUE"
+    "-DWITH_VTK=ON"
+];
+nativeBuildInputs = [ gfortran cmake];
+
+buildInputs = [ arpack blas lapack mpi vtk];
+meta = with lib; {
+  homepage = "https://www.elmerfem.org";
+  description = "Elmer is a finite element software for multiphysical problems";
+  license = licenses.gpl2;
+  maintainers = with maintainers; [qkqsb];
+  platforms = platforms.unix;
+};
+}
