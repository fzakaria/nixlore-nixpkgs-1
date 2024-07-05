From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 006/100] flye: refactor
Date: Fri, 05 Jul 2024 04:05:50 +0000
Message-ID: <324719.patch.791055c12625@nixpkgs.nixlore.dev>
In-Reply-To: <324719@nixpkgs.nixlore.dev>
References: <324719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324719/commits/791055c126250db135d6a95c12d50b1e44cb63a5
X-GitHub-Login: w3irdrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flye/aarch64-fix.patch | 15 ------------
 pkgs/by-name/fl/flye/package.nix       | 33 ++++++++++++++++----------
 2 files changed, 21 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/by-name/fl/flye/aarch64-fix.patch

diff --git a/pkgs/by-name/fl/flye/aarch64-fix.patch b/pkgs/by-name/fl/flye/aarch64-fix.patch
deleted file mode 100644
index 02588fc63e21..000000000000
--- a/pkgs/by-name/fl/flye/aarch64-fix.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-diff --git a/Makefile b/Makefile
-index 75f62aed..91b9571b 100644
---- a/Makefile
-+++ b/Makefile
-@@ -16,6 +16,10 @@ ifeq ($(shell uname -m),arm64)
- 	export aarch64=1
- endif
- 
-+ifeq ($(shell uname -m),aarch64)
-+	export aarch64=1
-+endif
-+
- .PHONY: clean all profile debug minimap2 samtools
- 
- .DEFAULT_GOAL := all
diff --git a/pkgs/by-name/fl/flye/package.nix b/pkgs/by-name/fl/flye/package.nix
index 0efcde87220e..41e098609597 100644
--- a/pkgs/by-name/fl/flye/package.nix
+++ b/pkgs/by-name/fl/flye/package.nix
@@ -12,6 +12,7 @@
 python3Packages.buildPythonApplication rec {
   pname = "flye";
   version = "2.9.4";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "fenderglass";
@@ -20,18 +21,13 @@ python3Packages.buildPythonApplication rec {
     hash = "sha256-lwiY0VTEsLMMXt1VowsS3jj44v30Z766xNRwQtQKr10=";
   };
 
-  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
-
-  propagatedBuildInputs = [ coreutils ];
-
-  buildInputs = [
-    zlib
-    curl
-    libdeflate
-  ];
-
   patches = [
-    ./aarch64-fix.patch
+    (fetchpatch {
+      # https://github.com/mikolmogorov/Flye/pull/691
+      name = "aarch64-fix.patch";
+      url = "https://github.com/mikolmogorov/Flye/commit/e4dcc3fdf0fa1430a974fcd7da31b03ea642df9b.patch";
+      hash = "sha256-Ny2daPt8eYOKnwZ6bdBoCcFWhe9eiIHF4vJU/occwU0=";
+    })
     (fetchpatch {
       # https://github.com/mikolmogorov/Flye/pull/711
       name = "remove-distutils.patch";
@@ -51,6 +47,20 @@ python3Packages.buildPythonApplication rec {
       --replace-fail "/bin/bash" "${lib.getExe bash}"
   '';
 
+  build-system = [ python3Packages.setuptools ];
+
+  propagatedBuildInputs = [ coreutils ];
+
+  buildInputs = [
+    zlib
+    curl
+    libdeflate
+  ];
+
+  pythonImportsCheck = [ "flye" ];
+
+  nativeCheckInputs = [ python3Packages.pytestCheckHook ];
+
   preCheck = ''
     export PATH=$out/bin:$PATH
   '';
@@ -59,7 +69,6 @@ python3Packages.buildPythonApplication rec {
     description = "De novo assembler for single molecule sequencing reads using repeat graphs";
     homepage = "https://github.com/fenderglass/Flye";
     license = licenses.bsd3;
-    platforms = platforms.unix;
     mainProgram = "flye";
     maintainers = with maintainers; [ assistant ];
   };
