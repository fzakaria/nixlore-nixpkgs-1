From: "aucub" <78630225+aucub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] calculix: rename to calculix-ccx
Date: Wed, 18 Dec 2024 16:38:11 +0000
Message-ID: <366221.patch.47f5decc4caa@nixpkgs.nixlore.dev>
In-Reply-To: <366221@nixpkgs.nixlore.dev>
References: <366221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366221/commits/47f5decc4caa8e1a8fd8a2bf9c43e08ce9bb2dfc
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ca/calculix-ccx/calculix-ccx.patch        | 23 ++++++++
 pkgs/by-name/ca/calculix-ccx/package.nix      | 57 +++++++++++++++++++
 pkgs/by-name/ca/calculix/calculix.patch       | 23 --------
 pkgs/by-name/ca/calculix/package.nix          | 57 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 5 files changed, 81 insertions(+), 80 deletions(-)
 create mode 100644 pkgs/by-name/ca/calculix-ccx/calculix-ccx.patch
 create mode 100644 pkgs/by-name/ca/calculix-ccx/package.nix
 delete mode 100644 pkgs/by-name/ca/calculix/calculix.patch
 delete mode 100644 pkgs/by-name/ca/calculix/package.nix

diff --git a/pkgs/by-name/ca/calculix-ccx/calculix-ccx.patch b/pkgs/by-name/ca/calculix-ccx/calculix-ccx.patch
new file mode 100644
index 000000000000..36048546948c
--- /dev/null
+++ b/pkgs/by-name/ca/calculix-ccx/calculix-ccx.patch
@@ -0,0 +1,23 @@
+diff --git a/ccx_2.19/src/Makefile b/ccx_2.19/src/Makefile
+index c503513..8a69a0c 100755
+--- a/ccx_2.19/src/Makefile
++++ b/ccx_2.19/src/Makefile
+@@ -18,15 +18,10 @@ OCCXF = $(SCCXF:.f=.o)
+ OCCXC = $(SCCXC:.c=.o)
+ OCCXMAIN = $(SCCXMAIN:.c=.o)
+ 
+-DIR=../../../SPOOLES.2.2
++LIBS = -lpthread -lm -lc -lspooles -larpack -lblas -llapack
+ 
+-LIBS = \
+-       $(DIR)/spooles.a \
+-	../../../ARPACK/libarpack_INTEL.a \
+-       -lpthread -lm -lc
+-
+-ccx_2.19: $(OCCXMAIN) ccx_2.19.a  $(LIBS)
+-	./date.pl; $(CC) $(CFLAGS) -c ccx_2.19.c; $(FC)  -Wall -O2 -o $@ $(OCCXMAIN) ccx_2.19.a $(LIBS) -fopenmp
++ccx_2.19: $(OCCXMAIN) ccx_2.19.a
++	$(CC) $(CFLAGS) -c ccx_2.19.c; $(FC)  -Wall -O2 -o $@ $(OCCXMAIN) ccx_2.19.a $(LIBS) -fopenmp
+ 
+ ccx_2.19.a: $(OCCXF) $(OCCXC)
+ 	ar vr $@ $?
diff --git a/pkgs/by-name/ca/calculix-ccx/package.nix b/pkgs/by-name/ca/calculix-ccx/package.nix
new file mode 100644
index 000000000000..49c58b86407a
--- /dev/null
+++ b/pkgs/by-name/ca/calculix-ccx/package.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  gfortran,
+  arpack,
+  spooles,
+  blas,
+  lapack,
+}:
+
+assert (blas.isILP64 == lapack.isILP64 && blas.isILP64 == arpack.isILP64 && !blas.isILP64);
+
+stdenv.mkDerivation rec {
+  pname = "calculix-ccx";
+  version = "2.19";
+
+  src = fetchurl {
+    url = "http://www.dhondt.de/ccx_${version}.src.tar.bz2";
+    sha256 = "01vdy9sns58hkm39z6d0r5y7gzqf5z493d18jin9krqib1l6jnn7";
+  };
+
+  nativeBuildInputs = [ gfortran ];
+
+  buildInputs = [
+    arpack
+    spooles
+    blas
+    lapack
+  ];
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-I${spooles}/include/spooles"
+    "-std=legacy"
+  ];
+
+  patches = [
+    ./calculix-ccx.patch
+  ];
+
+  postPatch = ''
+    cd ccx*/src
+  '';
+
+  installPhase = ''
+    install -Dm0755 ccx_${version} $out/bin/ccx
+  '';
+
+  meta = with lib; {
+    homepage = "http://www.calculix.de/";
+    description = "Three-dimensional structural finite element program";
+    mainProgram = "ccx";
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ gebner ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/by-name/ca/calculix/calculix.patch b/pkgs/by-name/ca/calculix/calculix.patch
deleted file mode 100644
index 36048546948c..000000000000
--- a/pkgs/by-name/ca/calculix/calculix.patch
+++ /dev/null
@@ -1,23 +0,0 @@
-diff --git a/ccx_2.19/src/Makefile b/ccx_2.19/src/Makefile
-index c503513..8a69a0c 100755
---- a/ccx_2.19/src/Makefile
-+++ b/ccx_2.19/src/Makefile
-@@ -18,15 +18,10 @@ OCCXF = $(SCCXF:.f=.o)
- OCCXC = $(SCCXC:.c=.o)
- OCCXMAIN = $(SCCXMAIN:.c=.o)
- 
--DIR=../../../SPOOLES.2.2
-+LIBS = -lpthread -lm -lc -lspooles -larpack -lblas -llapack
- 
--LIBS = \
--       $(DIR)/spooles.a \
--	../../../ARPACK/libarpack_INTEL.a \
--       -lpthread -lm -lc
--
--ccx_2.19: $(OCCXMAIN) ccx_2.19.a  $(LIBS)
--	./date.pl; $(CC) $(CFLAGS) -c ccx_2.19.c; $(FC)  -Wall -O2 -o $@ $(OCCXMAIN) ccx_2.19.a $(LIBS) -fopenmp
-+ccx_2.19: $(OCCXMAIN) ccx_2.19.a
-+	$(CC) $(CFLAGS) -c ccx_2.19.c; $(FC)  -Wall -O2 -o $@ $(OCCXMAIN) ccx_2.19.a $(LIBS) -fopenmp
- 
- ccx_2.19.a: $(OCCXF) $(OCCXC)
- 	ar vr $@ $?
diff --git a/pkgs/by-name/ca/calculix/package.nix b/pkgs/by-name/ca/calculix/package.nix
deleted file mode 100644
index aae214513391..000000000000
--- a/pkgs/by-name/ca/calculix/package.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  gfortran,
-  arpack,
-  spooles,
-  blas,
-  lapack,
-}:
-
-assert (blas.isILP64 == lapack.isILP64 && blas.isILP64 == arpack.isILP64 && !blas.isILP64);
-
-stdenv.mkDerivation rec {
-  pname = "calculix";
-  version = "2.19";
-
-  src = fetchurl {
-    url = "http://www.dhondt.de/ccx_${version}.src.tar.bz2";
-    sha256 = "01vdy9sns58hkm39z6d0r5y7gzqf5z493d18jin9krqib1l6jnn7";
-  };
-
-  nativeBuildInputs = [ gfortran ];
-
-  buildInputs = [
-    arpack
-    spooles
-    blas
-    lapack
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-I${spooles}/include/spooles"
-    "-std=legacy"
-  ];
-
-  patches = [
-    ./calculix.patch
-  ];
-
-  postPatch = ''
-    cd ccx*/src
-  '';
-
-  installPhase = ''
-    install -Dm0755 ccx_${version} $out/bin/ccx
-  '';
-
-  meta = with lib; {
-    homepage = "http://www.calculix.de/";
-    description = "Three-dimensional structural finite element program";
-    mainProgram = "ccx";
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ gebner ];
-    platforms = platforms.unix;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 74e47c2d0be7..c8173d5f5c65 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -186,6 +186,7 @@ mapAliases {
   ### C ###
 
   caffeWithCuda = throw "caffeWithCuda has been removed, as it was broken and required CUDA 10"; # Added 2024-11-20
+  calculix = calculix-ccx; # Added 2024-12-18
   calligra = kdePackages.calligra; # Added 2024-09-27
   callPackage_i686 = pkgsi686Linux.callPackage;
   cask = emacs.pkgs.cask; # Added 2022-11-12
