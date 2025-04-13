From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.ydata-profiling: 4.12.1 -> 4.16.1
Date: Sun, 13 Apr 2025 02:56:33 +0000
Message-ID: <398267.patch.c8231006dabb@nixpkgs.nixlore.dev>
In-Reply-To: <398267@nixpkgs.nixlore.dev>
References: <398267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398267/commits/c8231006dabb49aad25c41d3854c9854f911e0d8
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ydata-profiling/default.nix               | 21 ++++++++++++-------
 1 file changed, 14 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/ydata-profiling/default.nix b/pkgs/development/python-modules/ydata-profiling/default.nix
index 782d0d6a6959..17ae6e388cf9 100644
--- a/pkgs/development/python-modules/ydata-profiling/default.nix
+++ b/pkgs/development/python-modules/ydata-profiling/default.nix
@@ -20,6 +20,7 @@
   requests,
   scipy,
   setuptools,
+  setuptools-scm,
   seaborn,
   statsmodels,
   tqdm,
@@ -30,7 +31,7 @@
 
 buildPythonPackage rec {
   pname = "ydata-profiling";
-  version = "4.12.1";
+  version = "4.16.1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -39,18 +40,23 @@ buildPythonPackage rec {
     owner = "ydataai";
     repo = "ydata-profiling";
     tag = "v${version}";
-    hash = "sha256-K2axhkshKnJO8sKqSWW4AbdQXsVlR6xwuhRP3Q5J08E=";
+    hash = "sha256-gmMEW1aAwBar/xR22Wm98hbjP20ty3idvxfqCJ1uRGM=";
   };
 
   preBuild = ''
     echo ${version} > VERSION
   '';
 
-  build-system = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
   pythonRelaxDeps = [
     "imagehash"
-    "scipy"
+    "matplotlib"
+    "multimethod"
+    "numpy"
   ];
 
   dependencies = [
@@ -69,6 +75,7 @@ buildPythonPackage rec {
     requests
     scipy
     seaborn
+    setuptools
     statsmodels
     tqdm
     typeguard
@@ -101,12 +108,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "ydata_profiling" ];
 
-  meta = with lib; {
+  meta = {
     description = "Create HTML profiling reports from Pandas DataFrames";
     homepage = "https://ydata-profiling.ydata.ai";
     changelog = "https://github.com/ydataai/ydata-profiling/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ bcdarwin ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
     mainProgram = "ydata_profiling";
   };
 }
