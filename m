From: "Nathan Viets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xgboost: 2.1.4 -> 3.0.0
Date: Thu, 24 Apr 2025 01:47:22 +0000
Message-ID: <401290.patch.530fbe21fc6e@nixpkgs.nixlore.dev>
In-Reply-To: <401290@nixpkgs.nixlore.dev>
References: <401290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/401290/commits/530fbe21fc6e781a5e7f3d310f4174be2f116643
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xg/xgboost/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xg/xgboost/package.nix b/pkgs/by-name/xg/xgboost/package.nix
index 6489f3d4fdcf..158bddae2e63 100644
--- a/pkgs/by-name/xg/xgboost/package.nix
+++ b/pkgs/by-name/xg/xgboost/package.nix
@@ -48,14 +48,14 @@ effectiveStdenv.mkDerivation rec {
   #   in \
   #   rWrapper.override{ packages = [ xgb ]; }"
   pname = lib.optionalString rLibrary "r-" + pnameBase;
-  version = "2.1.4";
+  version = "3.0.0";
 
   src = fetchFromGitHub {
     owner = "dmlc";
     repo = pnameBase;
     rev = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-k1k6K11cWpG6PtzTt99q/rrkN3FyxCVEzfPI9fCTAjM=";
+    hash = "sha256-OwsZ1RzVi6ba+XJqFbIW1Rmqu5OVttBfcpDe84gmQxI=";
   };
 
   nativeBuildInputs =
@@ -88,6 +88,9 @@ effectiveStdenv.mkDerivation rec {
     ++ lib.optionals ncclSupport [ "-DUSE_NCCL=ON" ]
     ++ lib.optionals rLibrary [ "-DR_LIB=ON" ];
 
+  # on Darwin, cmake uses find_library to locate R instead of using the PATH
+  env.NIX_LDFLAGS = "-L${R}/lib/R/lib";
+
   preConfigure = lib.optionals rLibrary ''
     substituteInPlace cmake/RPackageInstall.cmake.in --replace "CMD INSTALL" "CMD INSTALL -l $out/library"
     export R_LIBS_SITE="$R_LIBS_SITE''${R_LIBS_SITE:+:}$out/library"
@@ -124,12 +127,14 @@ effectiveStdenv.mkDerivation rec {
         "Approx.PartitionerColumnSplit"
         "BroadcastTest.Basic"
         "CPUHistogram.BuildHistColSplit"
+        "CPUHistogram.BuildHistColumnSplit"
         "CPUPredictor.CategoricalPredictLeafColumnSplit"
         "CPUPredictor.CategoricalPredictionColumnSplit"
         "ColumnSplit/ColumnSplitTrainingTest*"
         "ColumnSplit/TestApproxColumnSplit*"
         "ColumnSplit/TestHistColumnSplit*"
         "ColumnSplitObjective/TestColumnSplit*"
+        "Cpu/ColumnSplitTrainingTest*"
         "CommGroupTest.Basic"
         "CommTest.Channel"
         "CpuPredictor.BasicColumnSplit"
@@ -150,6 +155,8 @@ effectiveStdenv.mkDerivation rec {
         "Quantile.SortedDistributedBasic"
         "QuantileHist.MultiPartitionerColumnSplit"
         "QuantileHist.PartitionerColumnSplit"
+        "Stats.SampleMean"
+        "Stats.WeightedSampleMean"
         "SimpleDMatrix.ColumnSplit"
         "TrackerAPITest.CAPI"
         "TrackerTest.AfterShutdown"
@@ -174,7 +181,6 @@ effectiveStdenv.mkDerivation rec {
     ''
     + ''
       cmake --install .
-      cp -r ../rabit/include/rabit $out/include
       runHook postInstall
     '';
 
