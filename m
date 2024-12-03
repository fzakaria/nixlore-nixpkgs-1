From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python312Packages.dask-awkward: 2024.9.0 -> 2024.12.2
Date: Tue, 03 Dec 2024 23:49:48 +0000
Message-ID: <361602.patch.1040b139eef8@nixpkgs.nixlore.dev>
In-Reply-To: <361602@nixpkgs.nixlore.dev>
References: <361602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361602/commits/1040b139eef8b696a2db1e804416c2e39dae4b8f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/dask-contrib/dask-awkward/compare/refs/tags/2024.9.0...2024.12.2

Changelog:
https://github.com/dask-contrib/dask-awkward/releases/tag/2024.12.2
---
 .../python-modules/dask-awkward/default.nix        | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/dask-awkward/default.nix b/pkgs/development/python-modules/dask-awkward/default.nix
index 18bf0952ca2b..a0d8b63fe06a 100644
--- a/pkgs/development/python-modules/dask-awkward/default.nix
+++ b/pkgs/development/python-modules/dask-awkward/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage rec {
   pname = "dask-awkward";
-  version = "2024.9.0";
+  version = "2024.12.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dask-contrib";
     repo = "dask-awkward";
-    rev = "refs/tags/${version}";
-    hash = "sha256-4CwixPj0bJHVjnwZ7fPkRdiDHs8/IzvNlwSPynXvcAo=";
+    tag = version;
+    hash = "sha256-pL1LDW/q78V/c3Bha38k40018MFO+i8X6htYNdcsy7s=";
   };
 
   build-system = [
@@ -75,12 +75,18 @@ buildPythonPackage rec {
     "test_distance_behavior"
   ];
 
+  disabledTestPaths = [
+    # TypeError: Blockwise.__init__() got an unexpected keyword argument 'dsk'
+    # https://github.com/dask-contrib/dask-awkward/issues/557
+    "tests/test_str.py"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
   meta = {
     description = "Native Dask collection for awkward arrays, and the library to use it";
     homepage = "https://github.com/dask-contrib/dask-awkward";
-    changelog = "https://github.com/dask-contrib/dask-awkward/releases/tag/${version}";
+    changelog = "https://github.com/dask-contrib/dask-awkward/releases/tag/${src.tag}";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ veprbl ];
   };
