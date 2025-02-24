From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python312Packages.dbt-snowflake: 1.9.0 -> 1.9.1
Date: Mon, 24 Feb 2025 03:26:52 +0000
Message-ID: <384667.patch.e601eba827aa@nixpkgs.nixlore.dev>
In-Reply-To: <384667@nixpkgs.nixlore.dev>
References: <384667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384667/commits/e601eba827aaa1dc65f407d350781fa8568b16b4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dbt-labs/dbt-snowflake/compare/refs/tags/v1.9.0...v1.9.1

Changelog: https://github.com/dbt-labs/dbt-snowflake/blob/v1.9.1/CHANGELOG.md
---
 .../python-modules/dbt-snowflake/default.nix        | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-snowflake/default.nix b/pkgs/development/python-modules/dbt-snowflake/default.nix
index e7e397648ca2..dca1e20eb930 100644
--- a/pkgs/development/python-modules/dbt-snowflake/default.nix
+++ b/pkgs/development/python-modules/dbt-snowflake/default.nix
@@ -4,23 +4,20 @@
   dbt-core,
   fetchFromGitHub,
   pytestCheckHook,
-  pythonOlder,
   setuptools,
   snowflake-connector-python,
 }:
 
 buildPythonPackage rec {
   pname = "dbt-snowflake";
-  version = "1.9.0";
+  version = "1.9.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "dbt-labs";
     repo = "dbt-snowflake";
     tag = "v${version}";
-    hash = "sha256-Oyh+f8IQrxWbMOwcZzoqkytVH2E5FVbCjEqXUtMxfsw=";
+    hash = "sha256-oPzSdAQgb2fKES3YcSGYjILFqixxxjdLCNVytVPecTg=";
   };
 
   build-system = [ setuptools ];
@@ -36,11 +33,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "dbt.adapters.snowflake" ];
 
-  meta = with lib; {
+  meta = {
     description = "Plugin enabling dbt to work with Snowflake";
     homepage = "https://github.com/dbt-labs/dbt-snowflake";
     changelog = "https://github.com/dbt-labs/dbt-snowflake/blob/${src.tag}/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ tjni ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ tjni ];
   };
 }
