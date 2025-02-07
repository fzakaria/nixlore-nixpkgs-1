From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/19] python312Packages.narwhals: 1.22.0 -> 1.25.2
Date: Fri, 07 Feb 2025 10:58:58 +0000
Message-ID: <380052.patch.b6cc264c8a30@nixpkgs.nixlore.dev>
In-Reply-To: <380052@nixpkgs.nixlore.dev>
References: <380052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380052/commits/b6cc264c8a30a2d9171732946301d58a7674ac13
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/narwhals-dev/narwhals/compare/refs/tags/v1.22.0...v1.25.2

Changelog: https://github.com/narwhals-dev/narwhals/releases/tag/v1.25.2
---
 .../python-modules/narwhals/default.nix       | 25 ++++++++++---------
 1 file changed, 13 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/narwhals/default.nix b/pkgs/development/python-modules/narwhals/default.nix
index 5aa36f62364c..f96998a32908 100644
--- a/pkgs/development/python-modules/narwhals/default.nix
+++ b/pkgs/development/python-modules/narwhals/default.nix
@@ -1,34 +1,36 @@
 {
   lib,
   buildPythonPackage,
-  # cudf,
-  dask,
-  dask-expr,
-  duckdb,
   fetchFromGitHub,
+
+  # build-system
   hatchling,
-  hypothesis,
+
+  # optional-dependencies
+  # cudf,
+  dask,
   # modin,
   pandas,
   polars,
   pyarrow,
+
+  # tests
+  duckdb,
+  hypothesis,
   pytest-env,
   pytestCheckHook,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
   pname = "narwhals";
-  version = "1.22.0";
+  version = "1.25.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "narwhals-dev";
     repo = "narwhals";
     tag = "v${version}";
-    hash = "sha256-I6nJJiiW1v04YH70OPxXKeO80N52nnCPKRzJLILEWmw=";
+    hash = "sha256-cp/Ang5RXLpgTdpOHRKz9fGN9D+SgFC5KhF3ukf8G+w=";
   };
 
   build-system = [
@@ -39,7 +41,6 @@ buildPythonPackage rec {
     # cudf = [ cudf ];
     dask = [
       dask
-      dask-expr
     ];
     # modin = [ modin ];
     pandas = [ pandas ];
@@ -64,7 +65,7 @@ buildPythonPackage rec {
   meta = {
     description = "Lightweight and extensible compatibility layer between dataframe libraries";
     homepage = "https://github.com/narwhals-dev/narwhals";
-    changelog = "https://github.com/narwhals-dev/narwhals/releases/tag/${src.tag}";
+    changelog = "https://github.com/narwhals-dev/narwhals/releases/tag/v${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ fab ];
   };
