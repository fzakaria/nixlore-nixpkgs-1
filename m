From: "Dustin Smith" <omg.qkqsb@aleeas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] elmerfem: init at 9.0 Elmer is a finite element software for multiphysical problems http://www.elmerfem.org/
Date: Sat, 04 May 2024 18:27:23 +0000
Message-ID: <309088.patch.a7170708fb60@nixpkgs.nixlore.dev>
In-Reply-To: <309088@nixpkgs.nixlore.dev>
References: <309088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309088/commits/a7170708fb60828e3acc0d5a6bc6b0167844cf78
X-GitHub-Login: qkqsb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/elmerfem/package.nix | 33 ++++++++++++++++++++++++++++
 1 file changed, 33 insertions(+)
 create mode 100644 pkgs/by-name/el/elmerfem/package.nix

diff --git a/pkgs/by-name/el/elmerfem/package.nix b/pkgs/by-name/el/elmerfem/package.nix
new file mode 100644
index 000000000000..608c399042ae
--- /dev/null
+++ b/pkgs/by-name/el/elmerfem/package.nix
@@ -0,0 +1,33 @@
+{ lib, stdenv, fetchFromGitHub, blas, arpack, lapack, blis, gfortran, mpi, vtk, cmake }:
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
+  ];
+  nativeBuildInputs = [ gfortran cmake ];
+
+  buildInputs = [ arpack blas lapack mpi vtk ];
+  meta = with lib; {
+    homepage = "https://www.elmerfem.org";
+    description = "Elmer is a finite element software for multiphysical problems";
+    mainProgram = "ElmerSolver";
+    license = licenses.gpl2;
+    maintainers = with maintainers; [ qkqsb ];
+    platforms = platforms.unix;
+  };
+}
