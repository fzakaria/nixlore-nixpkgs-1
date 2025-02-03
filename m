From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] multiqc: use `addBinToPathHook`
Date: Mon, 03 Feb 2025 21:23:02 +0000
Message-ID: <379187.patch.2964352875f7@nixpkgs.nixlore.dev>
In-Reply-To: <379187@nixpkgs.nixlore.dev>
References: <379187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379187/commits/2964352875f76ece5ec973b89812e0d549797177
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/multiqc/package.nix | 25 +++++++++++++++----------
 1 file changed, 15 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/mu/multiqc/package.nix b/pkgs/by-name/mu/multiqc/package.nix
index be3f8ad6ea86..6d49ccda1d43 100644
--- a/pkgs/by-name/mu/multiqc/package.nix
+++ b/pkgs/by-name/mu/multiqc/package.nix
@@ -5,6 +5,7 @@
   procps,
   stdenv,
   versionCheckHook,
+  addBinToPathHook,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -77,19 +78,23 @@ python3Packages.buildPythonApplication rec {
   preCheck = ''
     chmod -R u+w ../test-data
     ln -s ../test-data .
-    export PATH=$out/bin:$PATH
   '';
 
   # Some tests run subprocess.run() with "ps"
-  nativeCheckInputs = with python3Packages; [
-    procps
-    pytest-cov
-    pytest-xdist
-    pytestCheckHook
-    syrupy
-    pygithub
-    versionCheckHook
-  ];
+  nativeCheckInputs =
+    with python3Packages;
+    [
+      procps
+      pytest-cov
+      pytest-xdist
+      pytestCheckHook
+      syrupy
+      pygithub
+      versionCheckHook
+    ]
+    ++ [
+      addBinToPathHook
+    ];
 
   versionCheckProgramArg = [ "--version" ];
 
