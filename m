From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pylance: 0.26.1 -> 0.27.2
Date: Sun, 18 May 2025 09:17:02 +0000
Message-ID: <408302.patch.0c47bd2af110@nixpkgs.nixlore.dev>
In-Reply-To: <408302@nixpkgs.nixlore.dev>
References: <408302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/408302/commits/0c47bd2af11001fdeca59228651075d8b3f93969
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/lancedb/lance/compare/refs/tags/v0.26.1...refs/tags/v0.27.2

Changelog: https://github.com/lancedb/lance/releases/tag/v0.27.2
---
 .../python-modules/pylance/default.nix            | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pylance/default.nix b/pkgs/development/python-modules/pylance/default.nix
index 856fcd3748ce..3ddeb5624036 100644
--- a/pkgs/development/python-modules/pylance/default.nix
+++ b/pkgs/development/python-modules/pylance/default.nix
@@ -20,6 +20,7 @@
   torch,
 
   # tests
+  datafusion,
   duckdb,
   ml-dtypes,
   pandas,
@@ -31,14 +32,14 @@
 
 buildPythonPackage rec {
   pname = "pylance";
-  version = "0.26.1";
+  version = "0.27.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lancedb";
     repo = "lance";
     tag = "v${version}";
-    hash = "sha256-peTfrSDByfqg3jiSK8FZr7m+/Mu/mCqeZhR/902Qp4s=";
+    hash = "sha256-fk32CnWH9wVKfTgT2Es6+tnvB+rPzkA8in0J726JHx0=";
   };
 
   sourceRoot = "${src.name}/python";
@@ -50,7 +51,7 @@ buildPythonPackage rec {
       src
       sourceRoot
       ;
-    hash = "sha256-UZ2a7bhK+rJ2jMw9hqyfHjfGRrmG/eB7thjkfguU11o=";
+    hash = "sha256-N7ODbv+q9xX8lb4vvUzMGTul/whNw+dVrBp/YcEaREI=";
   };
 
   nativeBuildInputs = [
@@ -83,6 +84,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "lance" ];
 
   nativeCheckInputs = [
+    datafusion
     duckdb
     ml-dtypes
     pandas
@@ -101,6 +103,13 @@ buildPythonPackage rec {
       # Writes to read-only build directory
       "test_add_data_storage_version"
       "test_fix_data_storage_version"
+
+      # AttributeError: 'SessionContext' object has no attribute 'register_table_provider'
+      "test_table_loading"
+
+      # subprocess.CalledProcessError: Command ... returned non-zero exit status 1.
+      # ModuleNotFoundError: No module named 'lance'
+      "test_tracing"
     ]
     ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
       # OSError: LanceError(IO): Resources exhausted: Failed to allocate additional 1245184 bytes for ExternalSorter[0]...
