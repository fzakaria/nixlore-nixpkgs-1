From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pymatting: 1.1.10 -> 1.1.13
Date: Sun, 05 Jan 2025 00:46:33 +0000
Message-ID: <371017.patch.264199011c0f@nixpkgs.nixlore.dev>
In-Reply-To: <371017@nixpkgs.nixlore.dev>
References: <371017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371017/commits/264199011c0fa45bc2ee9ee9bfb2f1ac90f2c551
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pymatting/pymatting/blob/afd2dec073cb08b8119300feec18c179a9d436f3/CHANGELOG.md#1113
---
 .../python-modules/pymatting/default.nix      | 32 ++++++++++++-------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pymatting/default.nix b/pkgs/development/python-modules/pymatting/default.nix
index a5b22b29744b..5d67894b4929 100644
--- a/pkgs/development/python-modules/pymatting/default.nix
+++ b/pkgs/development/python-modules/pymatting/default.nix
@@ -8,28 +8,38 @@
   pytestCheckHook,
   scipy,
   setuptools,
+  config,
+  cudaSupport ? config.cudaSupport,
+  cupy,
+  pyopencl,
 }:
 
 buildPythonPackage rec {
   pname = "pymatting";
-  version = "1.1.10";
+  version = "1.1.13";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pymatting";
     repo = "pymatting";
-    tag = "v${version}";
-    hash = "sha256-wHCTqcBvVN/pTXH3iW57DPpMEsnehutRQB5NaugS6Zs=";
+    # https://github.com/pymatting/pymatting/issues/92
+    rev = "afd2dec073cb08b8119300feec18c179a9d436f3";
+    hash = "sha256-AzdhRZgcT+gfLPZYKJLQUW7uLyXoRy6SP2raHWd9XUY=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
-    numba
-    numpy
-    pillow
-    scipy
-  ];
+  dependencies =
+    [
+      numba
+      numpy
+      pillow
+      scipy
+    ]
+    ++ lib.optionals cudaSupport [
+      cupy
+      pyopencl
+    ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -47,7 +57,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Python library for alpha matting";
     homepage = "https://github.com/pymatting/pymatting";
-    changelog = "https://github.com/pymatting/pymatting/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/pymatting/pymatting/blob/v${version}/CHANGELOG.md";
     license = licenses.mit;
     maintainers = with maintainers; [ blaggacao ];
   };
