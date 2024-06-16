From: "Zitrone" <nix@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CoinMP: rename to coinmp
Date: Sun, 16 Jun 2024 13:53:17 +0000
Message-ID: <320260.patch.895f3506f319@nixpkgs.nixlore.dev>
In-Reply-To: <320260@nixpkgs.nixlore.dev>
References: <320260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320260/commits/895f3506f3196aca9c898fc86478acfa55413fc7
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../office/libreoffice/default.nix            |  4 +-
 ...terpret_cast-from-NULL-to-C-cast-see.patch | 95 +++++++++++++++++++
 ...tatic_cast-for-static-cast-fixes-319.patch | 25 +++++
 ...et_cast-of-NULL-to-C-style-case-fixe.patch | 26 +++++
 pkgs/by-name/co/coinmp/package.nix            | 42 ++++++++
 pkgs/by-name/sy/symphony/package.nix          |  4 +-
 ...terpret_cast-from-NULL-to-C-cast-see.patch | 95 -------------------
 ...tatic_cast-for-static-cast-fixes-319.patch | 25 -----
 ...et_cast-of-NULL-to-C-style-case-fixe.patch | 26 -----
 pkgs/development/libraries/CoinMP/default.nix | 42 --------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 -
 12 files changed, 193 insertions(+), 194 deletions(-)
 create mode 100644 pkgs/by-name/co/coinmp/0001-change-more-reinterpret_cast-from-NULL-to-C-cast-see.patch
 create mode 100644 pkgs/by-name/co/coinmp/0001-use-static_cast-for-static-cast-fixes-319.patch
 create mode 100644 pkgs/by-name/co/coinmp/0002-change-reinterpret_cast-of-NULL-to-C-style-case-fixe.patch
 create mode 100644 pkgs/by-name/co/coinmp/package.nix
 delete mode 100644 pkgs/development/libraries/CoinMP/0001-change-more-reinterpret_cast-from-NULL-to-C-cast-see.patch
 delete mode 100644 pkgs/development/libraries/CoinMP/0001-use-static_cast-for-static-cast-fixes-319.patch
 delete mode 100644 pkgs/development/libraries/CoinMP/0002-change-reinterpret_cast-of-NULL-to-C-style-case-fixe.patch
 delete mode 100644 pkgs/development/libraries/CoinMP/default.nix

diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 28ffe6d11bbe..d679b168e24f 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -47,7 +47,7 @@
 , libGLU
 , libGL
 , bsh
-, CoinMP
+, coinmp
 , libwps
 , libabw
 , libargon2
@@ -288,7 +288,7 @@ in stdenv.mkDerivation (finalAttrs: {
     # See: https://www.mail-archive.com/libreoffice@lists.freedesktop.org/msg334080.html
     (libpng.override { apngSupport = false; })
     perlPackages.ArchiveZip
-    CoinMP
+    coinmp
     perlPackages.IOCompress
     abseil-cpp
     ant
diff --git a/pkgs/by-name/co/coinmp/0001-change-more-reinterpret_cast-from-NULL-to-C-cast-see.patch b/pkgs/by-name/co/coinmp/0001-change-more-reinterpret_cast-from-NULL-to-C-cast-see.patch
new file mode 100644
index 000000000000..fccba169df49
--- /dev/null
+++ b/pkgs/by-name/co/coinmp/0001-change-more-reinterpret_cast-from-NULL-to-C-cast-see.patch
@@ -0,0 +1,95 @@
+From 0259f2b936ee0d9288ff39c509c69a66f5b13b80 Mon Sep 17 00:00:00 2001
+From: Stefan Vigerske <svigerske@gams.com>
+Date: Mon, 11 Mar 2019 16:34:25 +0000
+Subject: [PATCH 1/2] change more reinterpret_cast from NULL to C-cast, see
+ also #93
+
+---
+ Clp/src/AbcSimplex.cpp | 48 +++++++++++++++++++++---------------------
+ Clp/src/ClpModel.cpp   |  2 +-
+ 2 files changed, 25 insertions(+), 25 deletions(-)
+
+diff --git a/Clp/src/AbcSimplex.cpp b/Clp/src/AbcSimplex.cpp
+index 0eacd91e..1715e6d8 100644
+--- a/Clp/src/AbcSimplex.cpp
++++ b/Clp/src/AbcSimplex.cpp
+@@ -368,19 +368,19 @@ AbcSimplex::gutsOfInitialize(int numberRows,int numberColumns,bool doMore)
+     // say Steepest pricing
+     abcDualRowPivot_ = new AbcDualRowSteepest();
+     abcPrimalColumnPivot_ = new AbcPrimalColumnSteepest();
+-    internalStatus_ = newArray(reinterpret_cast<unsigned char *>(NULL),
++    internalStatus_ = newArray((unsigned char *)NULL,
+ 			       sizeArray+maximumNumberTotal_);
+-    abcLower_ = newArray(reinterpret_cast<double *>(NULL),sizeArray);
+-    abcUpper_ = newArray(reinterpret_cast<double *>(NULL),sizeArray);
+-    abcCost_ = newArray(reinterpret_cast<double *>(NULL),sizeArray+maximumNumberTotal_);
+-    abcDj_ = newArray(reinterpret_cast<double *>(NULL),sizeArray);
+-    abcSolution_ = newArray(reinterpret_cast<double *>(NULL),sizeArray+maximumNumberTotal_);
+-    //fromExternal_ = newArray(reinterpret_cast<int *>(NULL),sizeArray);
+-    //toExternal_ = newArray(reinterpret_cast<int *>(NULL),sizeArray);
+-    scaleFromExternal_ = newArray(reinterpret_cast<double *>(NULL),sizeArray);
+-    offset_ = newArray(reinterpret_cast<double *>(NULL),sizeArray);
+-    abcPerturbation_ = newArray(reinterpret_cast<double *>(NULL),sizeArray);
+-    abcPivotVariable_ = newArray(reinterpret_cast<int *>(NULL),maximumAbcNumberRows_);
++    abcLower_ = newArray((double *)NULL,sizeArray);
++    abcUpper_ = newArray((double *)NULL,sizeArray);
++    abcCost_ = newArray((double *)NULL,sizeArray+maximumNumberTotal_);
++    abcDj_ = newArray((double *)NULL,sizeArray);
++    abcSolution_ = newArray((double *)NULL,sizeArray+maximumNumberTotal_);
++    //fromExternal_ = newArray((int *)NULL,sizeArray);
++    //toExternal_ = newArray((int *)NULL,sizeArray);
++    scaleFromExternal_ = newArray((double *)NULL,sizeArray);
++    offset_ = newArray((double *)NULL,sizeArray);
++    abcPerturbation_ = newArray((double *)NULL,sizeArray);
++    abcPivotVariable_ = newArray((int *)NULL,maximumAbcNumberRows_);
+     // Fill perturbation array
+     setupPointers(maximumAbcNumberRows_,maximumAbcNumberColumns_);
+     fillPerturbation(0,maximumNumberTotal_);
+@@ -554,19 +554,19 @@ AbcSimplex::createSubProblem(int numberColumns,const int * whichColumn)
+   subProblem->maximumNumberTotal_= maximumAbcNumberRows_+numberColumns;
+   subProblem->numberTotalWithoutFixed_= subProblem->numberTotal_;
+   int sizeArray=2*subProblem->maximumNumberTotal_+maximumAbcNumberRows_;
+-  subProblem->internalStatus_ = newArray(reinterpret_cast<unsigned char *>(NULL),
++  subProblem->internalStatus_ = newArray((unsigned char *)NULL,
+ 					 sizeArray+subProblem->maximumNumberTotal_);
+-  subProblem->abcLower_ = newArray(reinterpret_cast<double *>(NULL),sizeArray);
+-  subProblem->abcUpper_ = newArray(reinterpret_cast<double *>(NULL),sizeArray);
+-  subProblem->abcCost_ = newArray(reinterpret_cast<double *>(NULL),sizeArray+subProblem->maximumNumberTotal_);
+-  subProblem->abcDj_ = newArray(reinterpret_cast<double *>(NULL),sizeArray);
+-  subProblem->abcSolution_ = newArray(reinterpret_cast<double *>(NULL),sizeArray+subProblem->maximumNumberTotal_);
+-  //fromExternal_ = newArray(reinterpret_cast<int *>(NULL),sizeArray);
+-  //toExternal_ = newArray(reinterpret_cast<int *>(NULL),sizeArray);
+-  subProblem->scaleFromExternal_ = newArray(reinterpret_cast<double *>(NULL),sizeArray);
+-  subProblem->offset_ = newArray(reinterpret_cast<double *>(NULL),sizeArray);
+-  subProblem->abcPerturbation_ = newArray(reinterpret_cast<double *>(NULL),sizeArray);
+-  subProblem->abcPivotVariable_ = newArray(reinterpret_cast<int *>(NULL),maximumAbcNumberRows_);
++  subProblem->abcLower_ = newArray((double *)NULL,sizeArray);
++  subProblem->abcUpper_ = newArray((double *)NULL,sizeArray);
++  subProblem->abcCost_ = newArray((double *)NULL,sizeArray+subProblem->maximumNumberTotal_);
++  subProblem->abcDj_ = newArray((double *)NULL,sizeArray);
++  subProblem->abcSolution_ = newArray((double *)NULL,sizeArray+subProblem->maximumNumberTotal_);
++  //fromExternal_ = newArray((int *)NULL,sizeArray);
++  //toExternal_ = newArray((int *)NULL,sizeArray);
++  subProblem->scaleFromExternal_ = newArray((double *)NULL,sizeArray);
++  subProblem->offset_ = newArray((double *)NULL,sizeArray);
++  subProblem->abcPerturbation_ = newArray((double *)NULL,sizeArray);
++  subProblem->abcPivotVariable_ = newArray((int *)NULL,maximumAbcNumberRows_);
+   subProblem->setupPointers(maximumAbcNumberRows_,numberColumns);
+   // could use arrays - but for now be safe
+   int * backward = new int [numberFullColumns+numberRows_];
+diff --git a/Clp/src/ClpModel.cpp b/Clp/src/ClpModel.cpp
+index 1fc905c4..83aa3b63 100644
+--- a/Clp/src/ClpModel.cpp
++++ b/Clp/src/ClpModel.cpp
+@@ -3845,7 +3845,7 @@ ClpModel::writeMps(const char *filename,
+      writer.setMpsData(*(matrix_->getPackedMatrix()), COIN_DBL_MAX,
+                        getColLower(), getColUpper(),
+                        objective,
+-                       reinterpret_cast<const char*> (NULL) /*integrality*/,
++                       (const char*)NULL /*integrality*/,
+                        getRowLower(), getRowUpper(),
+                        columnNames, rowNames);
+      // Pass in array saying if each variable integer
+-- 
+2.37.3
+
diff --git a/pkgs/by-name/co/coinmp/0001-use-static_cast-for-static-cast-fixes-319.patch b/pkgs/by-name/co/coinmp/0001-use-static_cast-for-static-cast-fixes-319.patch
new file mode 100644
index 000000000000..3f1790bd50c3
--- /dev/null
+++ b/pkgs/by-name/co/coinmp/0001-use-static_cast-for-static-cast-fixes-319.patch
@@ -0,0 +1,25 @@
+From b36a5bd502fbf6b8ad31b6bc35c7bab4aff24313 Mon Sep 17 00:00:00 2001
+From: Stefan Vigerske <svigerske@gams.com>
+Date: Mon, 20 Jul 2020 18:39:20 +0200
+Subject: [PATCH] use static_cast for static cast, fixes #319
+
+---
+ Cbc/src/CbcModel.cpp | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/Cbc/src/CbcModel.cpp b/Cbc/src/CbcModel.cpp
+index 8603942b..239bf0b4 100644
+--- a/Cbc/src/CbcModel.cpp
++++ b/Cbc/src/CbcModel.cpp
+@@ -5357,7 +5357,7 @@ void CbcModel::branchAndBound(int doStatistics)
+         OsiClpSolverInterface * clpSolver
+         = dynamic_cast<OsiClpSolverInterface *> (solver_);
+         if (clpSolver)
+-            clpSolver->setFakeObjective(reinterpret_cast<double *> (NULL));
++            clpSolver->setFakeObjective(static_cast<double *> (NULL));
+     }
+ #endif
+     moreSpecialOptions_ = saveMoreSpecialOptions;
+-- 
+2.37.3
+
diff --git a/pkgs/by-name/co/coinmp/0002-change-reinterpret_cast-of-NULL-to-C-style-case-fixe.patch b/pkgs/by-name/co/coinmp/0002-change-reinterpret_cast-of-NULL-to-C-style-case-fixe.patch
new file mode 100644
index 000000000000..b1ca1806b5a9
--- /dev/null
+++ b/pkgs/by-name/co/coinmp/0002-change-reinterpret_cast-of-NULL-to-C-style-case-fixe.patch
@@ -0,0 +1,26 @@
+From 4571de031e528bc145590d6a1be5ceb87bd8cdb5 Mon Sep 17 00:00:00 2001
+From: Stefan Vigerske <svigerske@gams.com>
+Date: Mon, 11 Mar 2019 16:29:20 +0000
+Subject: [PATCH 2/2] change reinterpret_cast of NULL to C-style case, fixes
+ #93
+
+---
+ Clp/src/OsiClp/OsiClpSolverInterface.cpp | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/Clp/src/OsiClp/OsiClpSolverInterface.cpp b/Clp/src/OsiClp/OsiClpSolverInterface.cpp
+index 55dd4dcd..a0217d42 100644
+--- a/Clp/src/OsiClp/OsiClpSolverInterface.cpp
++++ b/Clp/src/OsiClp/OsiClpSolverInterface.cpp
+@@ -1448,7 +1448,7 @@ OsiClpSolverInterface::setupForRepeatedUse(int senseOfAdventure, int printOut)
+   if (stopPrinting) {
+     CoinMessages * messagesPointer = modelPtr_->messagesPointer();
+     // won't even build messages 
+-    messagesPointer->setDetailMessages(100,10000,reinterpret_cast<int *> (NULL));
++    messagesPointer->setDetailMessages(100,10000,(int*)NULL);
+   }
+ #endif
+ }
+-- 
+2.37.3
+
diff --git a/pkgs/by-name/co/coinmp/package.nix b/pkgs/by-name/co/coinmp/package.nix
new file mode 100644
index 000000000000..8c15c5ca62c3
--- /dev/null
+++ b/pkgs/by-name/co/coinmp/package.nix
@@ -0,0 +1,42 @@
+{ lib, stdenv, fetchurl, fetchpatch }:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "coinmp";
+  version = "1.8.4";
+
+  src = fetchurl {
+    url = "https://www.coin-or.org/download/source/CoinMP/CoinMP-${finalAttrs.version}.tgz";
+    sha256 = "13d3j1sdcjzpijp4qks3n0zibk649ac3hhv88hkk8ffxrc6gnn9l";
+  };
+
+  patches = [
+    # backport build fixes for pkgsMusl.CoinMP
+    (fetchpatch {
+      url = "https://github.com/coin-or/Cgl/commit/57d8c71cd50dc27a89eaeb4672499bca55f1fd72.patch";
+      extraPrefix = "Cgl/";
+      stripLen = 1;
+      hash = "sha256-NdwXpIL1w6kHVfhBFscTlpriQOfUXx860/4x7pK+698=";
+    })
+    # https://github.com/coin-or/Clp/commit/b637e1d633425ae21ec041bf7f9e06f56b741de0
+    ./0001-change-more-reinterpret_cast-from-NULL-to-C-cast-see.patch
+    # https://github.com/coin-or/Clp/commit/e749fe6b11a90006d744af2ca2691220862e3a59
+    ./0002-change-reinterpret_cast-of-NULL-to-C-style-case-fixe.patch
+    # https://github.com/coin-or/Cbc/commit/584fd12fba6a562d49864f44bedd13ee32d06999
+    ./0001-use-static_cast-for-static-cast-fixes-319.patch
+  ];
+
+  enableParallelBuilding = true;
+
+  env = lib.optionalAttrs stdenv.cc.isClang {
+    CXXFLAGS = "-std=c++14";
+  };
+
+  hardeningDisable = [ "format" ];
+
+  meta = with lib; {
+    homepage = "https://projects.coin-or.org/CoinMP/";
+    description = "COIN-OR lightweight API for COIN-OR libraries CLP, CBC, and CGL";
+    platforms = platforms.unix;
+    license = licenses.epl10;
+  };
+})
diff --git a/pkgs/by-name/sy/symphony/package.nix b/pkgs/by-name/sy/symphony/package.nix
index 51d3316c7d17..cb75fae961b1 100644
--- a/pkgs/by-name/sy/symphony/package.nix
+++ b/pkgs/by-name/sy/symphony/package.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 , cmake
 , coin-utils
-, CoinMP
+, coinmp
 , gfortran
 , libtool
 , glpk
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-OdTUMG3iVhjhw5uKtUnsLCZ4DfMjYHm8+/ozfmw7J6c=";
   };
 
-  nativeBuildInputs = [ libtool pkg-config glpk gfortran CoinMP osi coin-utils ];
+  nativeBuildInputs = [ libtool pkg-config glpk gfortran coinmp osi coin-utils ];
 
   meta = {
     description = "SYMPHONY is an open-source solver, callable library, and development framework for mixed-integer linear programs (MILPs) written in C with a number of unique features";
diff --git a/pkgs/development/libraries/CoinMP/0001-change-more-reinterpret_cast-from-NULL-to-C-cast-see.patch b/pkgs/development/libraries/CoinMP/0001-change-more-reinterpret_cast-from-NULL-to-C-cast-see.patch
deleted file mode 100644
index fccba169df49..000000000000
--- a/pkgs/development/libraries/CoinMP/0001-change-more-reinterpret_cast-from-NULL-to-C-cast-see.patch
+++ /dev/null
@@ -1,95 +0,0 @@
-From 0259f2b936ee0d9288ff39c509c69a66f5b13b80 Mon Sep 17 00:00:00 2001
-From: Stefan Vigerske <svigerske@gams.com>
-Date: Mon, 11 Mar 2019 16:34:25 +0000
-Subject: [PATCH 1/2] change more reinterpret_cast from NULL to C-cast, see
- also #93
-
----
- Clp/src/AbcSimplex.cpp | 48 +++++++++++++++++++++---------------------
- Clp/src/ClpModel.cpp   |  2 +-
- 2 files changed, 25 insertions(+), 25 deletions(-)
-
-diff --git a/Clp/src/AbcSimplex.cpp b/Clp/src/AbcSimplex.cpp
-index 0eacd91e..1715e6d8 100644
---- a/Clp/src/AbcSimplex.cpp
-+++ b/Clp/src/AbcSimplex.cpp
-@@ -368,19 +368,19 @@ AbcSimplex::gutsOfInitialize(int numberRows,int numberColumns,bool doMore)
-     // say Steepest pricing
-     abcDualRowPivot_ = new AbcDualRowSteepest();
-     abcPrimalColumnPivot_ = new AbcPrimalColumnSteepest();
--    internalStatus_ = newArray(reinterpret_cast<unsigned char *>(NULL),
-+    internalStatus_ = newArray((unsigned char *)NULL,
- 			       sizeArray+maximumNumberTotal_);
--    abcLower_ = newArray(reinterpret_cast<double *>(NULL),sizeArray);
--    abcUpper_ = newArray(reinterpret_cast<double *>(NULL),sizeArray);
--    abcCost_ = newArray(reinterpret_cast<double *>(NULL),sizeArray+maximumNumberTotal_);
--    abcDj_ = newArray(reinterpret_cast<double *>(NULL),sizeArray);
--    abcSolution_ = newArray(reinterpret_cast<double *>(NULL),sizeArray+maximumNumberTotal_);
--    //fromExternal_ = newArray(reinterpret_cast<int *>(NULL),sizeArray);
--    //toExternal_ = newArray(reinterpret_cast<int *>(NULL),sizeArray);
--    scaleFromExternal_ = newArray(reinterpret_cast<double *>(NULL),sizeArray);
--    offset_ = newArray(reinterpret_cast<double *>(NULL),sizeArray);
--    abcPerturbation_ = newArray(reinterpret_cast<double *>(NULL),sizeArray);
--    abcPivotVariable_ = newArray(reinterpret_cast<int *>(NULL),maximumAbcNumberRows_);
-+    abcLower_ = newArray((double *)NULL,sizeArray);
-+    abcUpper_ = newArray((double *)NULL,sizeArray);
-+    abcCost_ = newArray((double *)NULL,sizeArray+maximumNumberTotal_);
-+    abcDj_ = newArray((double *)NULL,sizeArray);
-+    abcSolution_ = newArray((double *)NULL,sizeArray+maximumNumberTotal_);
-+    //fromExternal_ = newArray((int *)NULL,sizeArray);
-+    //toExternal_ = newArray((int *)NULL,sizeArray);
-+    scaleFromExternal_ = newArray((double *)NULL,sizeArray);
-+    offset_ = newArray((double *)NULL,sizeArray);
-+    abcPerturbation_ = newArray((double *)NULL,sizeArray);
-+    abcPivotVariable_ = newArray((int *)NULL,maximumAbcNumberRows_);
-     // Fill perturbation array
-     setupPointers(maximumAbcNumberRows_,maximumAbcNumberColumns_);
-     fillPerturbation(0,maximumNumberTotal_);
-@@ -554,19 +554,19 @@ AbcSimplex::createSubProblem(int numberColumns,const int * whichColumn)
-   subProblem->maximumNumberTotal_= maximumAbcNumberRows_+numberColumns;
-   subProblem->numberTotalWithoutFixed_= subProblem->numberTotal_;
-   int sizeArray=2*subProblem->maximumNumberTotal_+maximumAbcNumberRows_;
--  subProblem->internalStatus_ = newArray(reinterpret_cast<unsigned char *>(NULL),
-+  subProblem->internalStatus_ = newArray((unsigned char *)NULL,
- 					 sizeArray+subProblem->maximumNumberTotal_);
--  subProblem->abcLower_ = newArray(reinterpret_cast<double *>(NULL),sizeArray);
--  subProblem->abcUpper_ = newArray(reinterpret_cast<double *>(NULL),sizeArray);
--  subProblem->abcCost_ = newArray(reinterpret_cast<double *>(NULL),sizeArray+subProblem->maximumNumberTotal_);
--  subProblem->abcDj_ = newArray(reinterpret_cast<double *>(NULL),sizeArray);
--  subProblem->abcSolution_ = newArray(reinterpret_cast<double *>(NULL),sizeArray+subProblem->maximumNumberTotal_);
--  //fromExternal_ = newArray(reinterpret_cast<int *>(NULL),sizeArray);
--  //toExternal_ = newArray(reinterpret_cast<int *>(NULL),sizeArray);
--  subProblem->scaleFromExternal_ = newArray(reinterpret_cast<double *>(NULL),sizeArray);
--  subProblem->offset_ = newArray(reinterpret_cast<double *>(NULL),sizeArray);
--  subProblem->abcPerturbation_ = newArray(reinterpret_cast<double *>(NULL),sizeArray);
--  subProblem->abcPivotVariable_ = newArray(reinterpret_cast<int *>(NULL),maximumAbcNumberRows_);
-+  subProblem->abcLower_ = newArray((double *)NULL,sizeArray);
-+  subProblem->abcUpper_ = newArray((double *)NULL,sizeArray);
-+  subProblem->abcCost_ = newArray((double *)NULL,sizeArray+subProblem->maximumNumberTotal_);
-+  subProblem->abcDj_ = newArray((double *)NULL,sizeArray);
-+  subProblem->abcSolution_ = newArray((double *)NULL,sizeArray+subProblem->maximumNumberTotal_);
-+  //fromExternal_ = newArray((int *)NULL,sizeArray);
-+  //toExternal_ = newArray((int *)NULL,sizeArray);
-+  subProblem->scaleFromExternal_ = newArray((double *)NULL,sizeArray);
-+  subProblem->offset_ = newArray((double *)NULL,sizeArray);
-+  subProblem->abcPerturbation_ = newArray((double *)NULL,sizeArray);
-+  subProblem->abcPivotVariable_ = newArray((int *)NULL,maximumAbcNumberRows_);
-   subProblem->setupPointers(maximumAbcNumberRows_,numberColumns);
-   // could use arrays - but for now be safe
-   int * backward = new int [numberFullColumns+numberRows_];
-diff --git a/Clp/src/ClpModel.cpp b/Clp/src/ClpModel.cpp
-index 1fc905c4..83aa3b63 100644
---- a/Clp/src/ClpModel.cpp
-+++ b/Clp/src/ClpModel.cpp
-@@ -3845,7 +3845,7 @@ ClpModel::writeMps(const char *filename,
-      writer.setMpsData(*(matrix_->getPackedMatrix()), COIN_DBL_MAX,
-                        getColLower(), getColUpper(),
-                        objective,
--                       reinterpret_cast<const char*> (NULL) /*integrality*/,
-+                       (const char*)NULL /*integrality*/,
-                        getRowLower(), getRowUpper(),
-                        columnNames, rowNames);
-      // Pass in array saying if each variable integer
--- 
-2.37.3
-
diff --git a/pkgs/development/libraries/CoinMP/0001-use-static_cast-for-static-cast-fixes-319.patch b/pkgs/development/libraries/CoinMP/0001-use-static_cast-for-static-cast-fixes-319.patch
deleted file mode 100644
index 3f1790bd50c3..000000000000
--- a/pkgs/development/libraries/CoinMP/0001-use-static_cast-for-static-cast-fixes-319.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From b36a5bd502fbf6b8ad31b6bc35c7bab4aff24313 Mon Sep 17 00:00:00 2001
-From: Stefan Vigerske <svigerske@gams.com>
-Date: Mon, 20 Jul 2020 18:39:20 +0200
-Subject: [PATCH] use static_cast for static cast, fixes #319
-
----
- Cbc/src/CbcModel.cpp | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/Cbc/src/CbcModel.cpp b/Cbc/src/CbcModel.cpp
-index 8603942b..239bf0b4 100644
---- a/Cbc/src/CbcModel.cpp
-+++ b/Cbc/src/CbcModel.cpp
-@@ -5357,7 +5357,7 @@ void CbcModel::branchAndBound(int doStatistics)
-         OsiClpSolverInterface * clpSolver
-         = dynamic_cast<OsiClpSolverInterface *> (solver_);
-         if (clpSolver)
--            clpSolver->setFakeObjective(reinterpret_cast<double *> (NULL));
-+            clpSolver->setFakeObjective(static_cast<double *> (NULL));
-     }
- #endif
-     moreSpecialOptions_ = saveMoreSpecialOptions;
--- 
-2.37.3
-
diff --git a/pkgs/development/libraries/CoinMP/0002-change-reinterpret_cast-of-NULL-to-C-style-case-fixe.patch b/pkgs/development/libraries/CoinMP/0002-change-reinterpret_cast-of-NULL-to-C-style-case-fixe.patch
deleted file mode 100644
index b1ca1806b5a9..000000000000
--- a/pkgs/development/libraries/CoinMP/0002-change-reinterpret_cast-of-NULL-to-C-style-case-fixe.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-From 4571de031e528bc145590d6a1be5ceb87bd8cdb5 Mon Sep 17 00:00:00 2001
-From: Stefan Vigerske <svigerske@gams.com>
-Date: Mon, 11 Mar 2019 16:29:20 +0000
-Subject: [PATCH 2/2] change reinterpret_cast of NULL to C-style case, fixes
- #93
-
----
- Clp/src/OsiClp/OsiClpSolverInterface.cpp | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/Clp/src/OsiClp/OsiClpSolverInterface.cpp b/Clp/src/OsiClp/OsiClpSolverInterface.cpp
-index 55dd4dcd..a0217d42 100644
---- a/Clp/src/OsiClp/OsiClpSolverInterface.cpp
-+++ b/Clp/src/OsiClp/OsiClpSolverInterface.cpp
-@@ -1448,7 +1448,7 @@ OsiClpSolverInterface::setupForRepeatedUse(int senseOfAdventure, int printOut)
-   if (stopPrinting) {
-     CoinMessages * messagesPointer = modelPtr_->messagesPointer();
-     // won't even build messages 
--    messagesPointer->setDetailMessages(100,10000,reinterpret_cast<int *> (NULL));
-+    messagesPointer->setDetailMessages(100,10000,(int*)NULL);
-   }
- #endif
- }
--- 
-2.37.3
-
diff --git a/pkgs/development/libraries/CoinMP/default.nix b/pkgs/development/libraries/CoinMP/default.nix
deleted file mode 100644
index 7b829305b031..000000000000
--- a/pkgs/development/libraries/CoinMP/default.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{ lib, stdenv, fetchurl, fetchpatch }:
-
-stdenv.mkDerivation rec {
-  pname = "CoinMP";
-  version = "1.8.4";
-
-  src = fetchurl {
-    url = "https://www.coin-or.org/download/source/CoinMP/${pname}-${version}.tgz";
-    sha256 = "13d3j1sdcjzpijp4qks3n0zibk649ac3hhv88hkk8ffxrc6gnn9l";
-  };
-
-  patches = [
-    # backport build fixes for pkgsMusl.CoinMP
-    (fetchpatch {
-      url = "https://github.com/coin-or/Cgl/commit/57d8c71cd50dc27a89eaeb4672499bca55f1fd72.patch";
-      extraPrefix = "Cgl/";
-      stripLen = 1;
-      hash = "sha256-NdwXpIL1w6kHVfhBFscTlpriQOfUXx860/4x7pK+698=";
-    })
-    # https://github.com/coin-or/Clp/commit/b637e1d633425ae21ec041bf7f9e06f56b741de0
-    ./0001-change-more-reinterpret_cast-from-NULL-to-C-cast-see.patch
-    # https://github.com/coin-or/Clp/commit/e749fe6b11a90006d744af2ca2691220862e3a59
-    ./0002-change-reinterpret_cast-of-NULL-to-C-style-case-fixe.patch
-    # https://github.com/coin-or/Cbc/commit/584fd12fba6a562d49864f44bedd13ee32d06999
-    ./0001-use-static_cast-for-static-cast-fixes-319.patch
-  ];
-
-  enableParallelBuilding = true;
-
-  env = lib.optionalAttrs stdenv.cc.isClang {
-    CXXFLAGS = "-std=c++14";
-  };
-
-  hardeningDisable = [ "format" ];
-
-  meta = with lib; {
-    homepage = "https://projects.coin-or.org/CoinMP/";
-    description = "COIN-OR lightweight API for COIN-OR libraries CLP, CBC, and CGL";
-    platforms = platforms.unix;
-    license = licenses.epl10;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index d7cf6ef30692..34f01f6b1393 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -186,6 +186,7 @@ mapAliases ({
   inherit (libsForQt5.mauiPackages) clip; # added 2022-05-17
   clpm = throw "'clpm' has been removed from nixpkgs"; # Added 2024-04-01
   clwrapperFunction = throw "Lisp packages have been redesigned. See 'lisp-modules' in the nixpkgs manual."; # Added 2024-05-07
+  CoinMP = coinmp; # Added 2024-06-12
   collada-dom = opencollada; # added 2024-02-21
   composable_kernel = throw "'composable_kernel' has been replaced with 'rocmPackages.composable_kernel'"; # Added 2023-10-08
   cope = throw "'cope' has been removed, as it is broken in nixpkgs since it was added, and fixing it is not trivial"; # Added 2024-04-12
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d12ff3f330ba..376094260fde 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -20333,8 +20333,6 @@ with pkgs;
 
   soxt = callPackage ../development/libraries/soxt { };
 
-  CoinMP = callPackage ../development/libraries/CoinMP { };
-
   coinlive = callPackage ../tools/misc/coinlive {
     inherit (darwin.apple_sdk.frameworks) Security;
   };
