From: "nviets" <nathan.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xgboost: 2.0.3 -> 2.1.4
Date: Sun, 02 Mar 2025 17:46:01 +0000
Message-ID: <386437.patch.1a4e997b6652@nixpkgs.nixlore.dev>
In-Reply-To: <386437@nixpkgs.nixlore.dev>
References: <386437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386437/commits/1a4e997b6652e9e1d7e5ec290da9c77e5d384d7c
X-GitHub-Login: karb94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xg/xgboost/package.nix           | 68 +++++++++++++++----
 .../python-modules/xgboost/default.nix        | 35 +++++++---
 2 files changed, 81 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/xg/xgboost/package.nix b/pkgs/by-name/xg/xgboost/package.nix
index ef167e4f6770..6489f3d4fdcf 100644
--- a/pkgs/by-name/xg/xgboost/package.nix
+++ b/pkgs/by-name/xg/xgboost/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
   gtest,
   doCheck ? true,
@@ -49,25 +48,16 @@ effectiveStdenv.mkDerivation rec {
   #   in \
   #   rWrapper.override{ packages = [ xgb ]; }"
   pname = lib.optionalString rLibrary "r-" + pnameBase;
-  version = "2.0.3";
+  version = "2.1.4";
 
   src = fetchFromGitHub {
     owner = "dmlc";
     repo = pnameBase;
     rev = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-LWco3A6zwdnAf8blU4qjW7PFEeZaTcJlVTwVrs7nwWM=";
+    hash = "sha256-k1k6K11cWpG6PtzTt99q/rrkN3FyxCVEzfPI9fCTAjM=";
   };
 
-  patches = lib.optionals (cudaSupport && cudaPackages.cudaMajorMinorVersion == "12.4") [
-    (fetchpatch {
-      # https://github.com/dmlc/xgboost/pull/10123
-      name = "Fix compilation with the ctk 12.4.";
-      url = "https://github.com/dmlc/xgboost/commit/c760f85db0bc7bd6379901fbfb67ceccc2b37700.patch";
-      hash = "sha256-iP9mll9pg8T2ztCR7dBPnLP17/x3ImJFrr5G3e2dqHo=";
-    })
-  ];
-
   nativeBuildInputs =
     [ cmake ]
     ++ lib.optionals effectiveStdenv.hostPlatform.isDarwin [ llvmPackages.openmp ]
@@ -77,6 +67,7 @@ effectiveStdenv.mkDerivation rec {
   buildInputs =
     [ gtest ]
     ++ lib.optional cudaSupport cudaPackages.cudatoolkit
+    ++ lib.optional cudaSupport cudaPackages.cuda_cudart
     ++ lib.optional ncclSupport cudaPackages.nccl;
 
   propagatedBuildInputs = lib.optionals rLibrary [
@@ -115,12 +106,61 @@ effectiveStdenv.mkDerivation rec {
   GTEST_FILTER =
     let
       # Upstream Issue: https://github.com/xtensor-stack/xsimd/issues/456
-      filteredTests = lib.optionals effectiveStdenv.hostPlatform.isDarwin [
+      xsimdTests = lib.optionals effectiveStdenv.hostPlatform.isDarwin [
         "ThreadGroup.TimerThread"
         "ThreadGroup.TimerThreadSimple"
       ];
+      networkingTest = [
+        "AllgatherTest.Basic"
+        "AllgatherTest.VAlgo"
+        "AllgatherTest.VBasic"
+        "AllgatherTest.VRing"
+        "AllreduceGlobal.Basic"
+        "AllreduceGlobal.Small"
+        "AllreduceTest.Basic"
+        "AllreduceTest.BitOr"
+        "AllreduceTest.Restricted"
+        "AllreduceTest.Sum"
+        "Approx.PartitionerColumnSplit"
+        "BroadcastTest.Basic"
+        "CPUHistogram.BuildHistColSplit"
+        "CPUPredictor.CategoricalPredictLeafColumnSplit"
+        "CPUPredictor.CategoricalPredictionColumnSplit"
+        "ColumnSplit/ColumnSplitTrainingTest*"
+        "ColumnSplit/TestApproxColumnSplit*"
+        "ColumnSplit/TestHistColumnSplit*"
+        "ColumnSplitObjective/TestColumnSplit*"
+        "CommGroupTest.Basic"
+        "CommTest.Channel"
+        "CpuPredictor.BasicColumnSplit"
+        "CpuPredictor.IterationRangeColmnSplit"
+        "CpuPredictor.LesserFeaturesColumnSplit"
+        "CpuPredictor.SparseColumnSplit"
+        "DistributedMetric/TestDistributedMetric.BinaryAUCRowSplit/Dist_*"
+        "InitEstimation.FitStumpColumnSplit"
+        "MetaInfo.GetSetFeatureColumnSplit"
+        "Quantile.ColumnSplit"
+        "Quantile.ColumnSplitBasic"
+        "Quantile.ColumnSplitSorted"
+        "Quantile.ColumnSplitSortedBasic"
+        "Quantile.Distributed"
+        "Quantile.DistributedBasic"
+        "Quantile.SameOnAllWorkers"
+        "Quantile.SortedDistributed"
+        "Quantile.SortedDistributedBasic"
+        "QuantileHist.MultiPartitionerColumnSplit"
+        "QuantileHist.PartitionerColumnSplit"
+        "SimpleDMatrix.ColumnSplit"
+        "TrackerAPITest.CAPI"
+        "TrackerTest.AfterShutdown"
+        "TrackerTest.Bootstrap"
+        "TrackerTest.GetHostAddress"
+        "TrackerTest.Print"
+        "VectorAllgatherV.Basic"
+      ];
+      excludedTests = xsimdTests ++ networkingTest;
     in
-    "-${builtins.concatStringsSep ":" filteredTests}";
+    "-${builtins.concatStringsSep ":" excludedTests}";
 
   installPhase =
     ''
diff --git a/pkgs/development/python-modules/xgboost/default.nix b/pkgs/development/python-modules/xgboost/default.nix
index bf2c8908d286..a73d59fc1bc4 100644
--- a/pkgs/development/python-modules/xgboost/default.nix
+++ b/pkgs/development/python-modules/xgboost/default.nix
@@ -5,10 +5,16 @@
   numpy,
   scipy,
   hatchling,
+  python,
   stdenv,
   xgboost,
 }:
 
+let
+  libExtension = stdenv.hostPlatform.extensions.sharedLibrary;
+  libName = "libxgboost${libExtension}";
+  libPath = "${xgboost}/lib/${libName}";
+in
 buildPythonPackage {
   pname = "xgboost";
   format = "pyproject";
@@ -26,14 +32,16 @@ buildPythonPackage {
     scipy
   ];
 
-  # Override existing logic for locating libxgboost.so which is not appropriate for Nix
-  prePatch =
-    let
-      libPath = "${xgboost}/lib/libxgboost${stdenv.hostPlatform.extensions.sharedLibrary}";
-    in
-    ''
-      echo 'find_lib_path = lambda: ["${libPath}"]' > python-package/xgboost/libpath.py
-    '';
+  pythonRemoveDeps = [
+    "nvidia-nccl-cu12"
+  ];
+
+  # Place libxgboost.so where the build will look for it
+  # to avoid triggering the compilation of the library
+  prePatch = ''
+    mkdir -p lib
+    ln -s ${libPath} lib/
+  '';
 
   dontUseCmakeConfigure = true;
 
@@ -46,6 +54,17 @@ buildPythonPackage {
   # and are extremely cpu intensive anyway
   doCheck = false;
 
+  # During the build libxgboost.so is copied to its current location
+  # Replacing it with a symlink to the original
+  postInstall =
+    let
+      libOutPath = "$out/${python.sitePackages}/xgboost/lib/${libName}";
+    in
+    ''
+      rm "${libOutPath}"
+      ln -s "${libPath}" "${libOutPath}"
+    '';
+
   pythonImportsCheck = [ "xgboost" ];
 
   __darwinAllowLocalNetworking = true;
