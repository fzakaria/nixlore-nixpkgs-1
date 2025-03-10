From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] parmetis: use cmake configure
Date: Mon, 10 Mar 2025 14:29:27 +0000
Message-ID: <388704.patch.d1448520e221@nixpkgs.nixlore.dev>
In-Reply-To: <388704@nixpkgs.nixlore.dev>
References: <388704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388704/commits/d1448520e2210e7266c2d062a1379befc9cfbe49
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/parmetis/package.nix | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pa/parmetis/package.nix b/pkgs/by-name/pa/parmetis/package.nix
index 8419e81b19f5..96991da7678c 100644
--- a/pkgs/by-name/pa/parmetis/package.nix
+++ b/pkgs/by-name/pa/parmetis/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
+  gklib,
   metis,
   mpi,
 }:
@@ -14,19 +15,25 @@ stdenv.mkDerivation {
   src = fetchFromGitHub {
     owner = "KarypisLab";
     repo = "ParMETIS";
-    rev = "d90a2a6cf08d1d35422e060daa28718376213659";
-    hash = "sha256-22YQxwC0phdMLX660wokRgmAif/9tRbUmQWwNMZ//7M=";
+    # this commit decoupled the build of parmetis from metis/gklib
+    rev = "978c43a1e7351f937705de70dd14535487d006bc";
+    hash = "sha256-4A5TNBlAlmRKYcWZhWOynDxq//0KWl4rI1GeRYSaMjw=";
   };
 
   nativeBuildInputs = [ cmake ];
-  enableParallelBuilding = true;
-  buildInputs = [ mpi ];
 
-  configurePhase = ''
-    tar xf ${metis.src}
-    mv metis-* metis
-    make config metis_path=metis gklib_path=metis/GKlib prefix=$out
-  '';
+  buildInputs = [
+    mpi
+    metis
+    gklib
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "SHARED" (!stdenv.hostPlatform.isStatic))
+    (lib.cmakeBool "CMAKE_SKIP_BUILD_RPATH" true)
+    (lib.cmakeFeature "CMAKE_C_COMPILER" "mpicc")
+    (lib.cmakeFeature "CMAKE_CXX_COMPILER" "mpicxx")
+  ];
 
   meta = with lib; {
     description = "Parallel Graph Partitioning and Fill-reducing Matrix Ordering";
