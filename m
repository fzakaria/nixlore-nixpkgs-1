From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] zxpy: use `addBinToPathHook`
Date: Mon, 03 Feb 2025 21:23:07 +0000
Message-ID: <379187.patch.2a5c17865a9c@nixpkgs.nixlore.dev>
In-Reply-To: <379187@nixpkgs.nixlore.dev>
References: <379187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379187/commits/2a5c17865a9c6481ccddb7d673d483e1793ce3ee
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zx/zxpy/package.nix | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/zx/zxpy/package.nix b/pkgs/by-name/zx/zxpy/package.nix
index 070c0d22ca25..f107171d1185 100644
--- a/pkgs/by-name/zx/zxpy/package.nix
+++ b/pkgs/by-name/zx/zxpy/package.nix
@@ -1,10 +1,12 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchFromGitHub,
   deterministic-uname,
+  addBinToPathHook,
 }:
-python3.pkgs.buildPythonApplication rec {
+
+python3Packages.buildPythonApplication rec {
   pname = "zxpy";
   version = "1.6.4";
   pyproject = true;
@@ -16,18 +18,19 @@ python3.pkgs.buildPythonApplication rec {
     hash = "sha256-/VITHN517lPUmhLYgJHBYYvvlJdGg2Hhnwk47Mp9uc0=";
   };
 
-  build-system = [
-    python3.pkgs.setuptools
-  ];
-
-  nativeCheckInputs = [
-    deterministic-uname
-    python3.pkgs.pytestCheckHook
+  build-system = with python3Packages; [
+    setuptools
   ];
 
-  preCheck = ''
-    export PATH=$out/bin:$PATH
-  '';
+  nativeCheckInputs =
+    with python3Packages;
+    [
+      deterministic-uname
+      pytestCheckHook
+    ]
+    ++ [
+      addBinToPathHook
+    ];
 
   pythonImportsCheck = [ "zx" ];
 
