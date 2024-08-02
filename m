From: =?utf-8?b?S3Jpc3RvZmZlciBLLiBGw7hsbGVzZGFs?= <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] databrics-sql-cli: Relax dependencies
Date: Fri, 02 Aug 2024 10:39:11 +0000
Message-ID: <331732.patch.d9fd652e81a8@nixpkgs.nixlore.dev>
In-Reply-To: <331732@nixpkgs.nixlore.dev>
References: <331732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331732/commits/d9fd652e81a8140eecd165f9a0dcce2a6c3d5178
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../applications/misc/databricks-sql-cli/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/misc/databricks-sql-cli/default.nix b/pkgs/applications/misc/databricks-sql-cli/default.nix
index ae118501f47d..ab51f7f1d1af 100644
--- a/pkgs/applications/misc/databricks-sql-cli/default.nix
+++ b/pkgs/applications/misc/databricks-sql-cli/default.nix
@@ -2,6 +2,7 @@
 , fetchFromGitHub
 , fetchpatch
 , python3
+, pythonRelaxDepsHook
 }:
 
 python3.pkgs.buildPythonApplication rec {
@@ -24,15 +25,20 @@ python3.pkgs.buildPythonApplication rec {
     })
   ];
 
+  pythonRelaxDeps = [
+    "pandas"
+    "databricks-sql-connector"
+    "sqlparse"
+  ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace 'python = ">=3.7.1,<4.0"' 'python = ">=3.8,<4.0"' \
-      --replace 'pandas = "1.3.4"' 'pandas = "~1.5"'
   '';
 
-  nativeBuildInputs = with python3.pkgs; [
+  nativeBuildInputs = (with python3.pkgs; [
     poetry-core
-  ];
+  ]) ++ [ pythonRelaxDepsHook ];
 
   propagatedBuildInputs = with python3.pkgs; [
     cli-helpers
