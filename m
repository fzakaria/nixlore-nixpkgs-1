From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python312Packages.narwhals: 1.30.0 -> 1.37.0
Date: Mon, 28 Apr 2025 12:54:59 +0000
Message-ID: <402533.patch.423ef5cdb897@nixpkgs.nixlore.dev>
In-Reply-To: <402533@nixpkgs.nixlore.dev>
References: <402533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402533/commits/423ef5cdb89790dc081d3918b1d85c8c51f6e4bf
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/narwhals-dev/narwhals/compare/refs/tags/v1.30.0...refs/tags/v1.37.0

Changelog: https://github.com/narwhals-dev/narwhals/releases/tag/v1.37.0
---
 pkgs/development/python-modules/narwhals/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/narwhals/default.nix b/pkgs/development/python-modules/narwhals/default.nix
index 3633431ddc39..6c9e162220d0 100644
--- a/pkgs/development/python-modules/narwhals/default.nix
+++ b/pkgs/development/python-modules/narwhals/default.nix
@@ -13,6 +13,8 @@
   pandas,
   polars,
   pyarrow,
+  pyspark,
+  sqlframe,
 
   # tests
   duckdb,
@@ -23,14 +25,14 @@
 
 buildPythonPackage rec {
   pname = "narwhals";
-  version = "1.30.0";
+  version = "1.37.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "narwhals-dev";
     repo = "narwhals";
     tag = "v${version}";
-    hash = "sha256-jqrrQRviWllzZQEnlOTZ6oJM3WYQ3YlDvareTTBcNl4=";
+    hash = "sha256-AYgpHJwQVP+F2kr5YJtjnLNYedc81RvRcX1Cfh7c0xw=";
   };
 
   build-system = [
@@ -46,6 +48,8 @@ buildPythonPackage rec {
     pandas = [ pandas ];
     polars = [ polars ];
     pyarrow = [ pyarrow ];
+    pyspark = [ pyspark ];
+    sqlframe = [ sqlframe ];
   };
 
   nativeCheckInputs = [
