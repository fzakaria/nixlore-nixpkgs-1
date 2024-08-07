From: =?utf-8?b?S3Jpc3RvZmZlciBLLiBGw7hsbGVzZGFs?= <kristoffer.follesdal@eviny.no>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.databricks-sql-connector: Now builds for python312
Date: Wed, 07 Aug 2024 14:11:55 +0000
Message-ID: <333007.patch.c5f8b109e088@nixpkgs.nixlore.dev>
In-Reply-To: <333007@nixpkgs.nixlore.dev>
References: <333007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333007/commits/c5f8b109e08815920dc0ae03b455b20488e5c18f
X-GitHub-Login: kfollesdal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 3a30db4a28808ae1f3564857ee35c467211b84f4 fixed python312 for dependency thrift.
---
 .../python-modules/databricks-sql-connector/default.nix      | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/databricks-sql-connector/default.nix b/pkgs/development/python-modules/databricks-sql-connector/default.nix
index 9bce12ae9e2b..b48284aae321 100644
--- a/pkgs/development/python-modules/databricks-sql-connector/default.nix
+++ b/pkgs/development/python-modules/databricks-sql-connector/default.nix
@@ -12,7 +12,6 @@
   pyarrow,
   pytestCheckHook,
   pythonOlder,
-  pythonAtLeast,
   sqlalchemy,
   thrift,
   requests,
@@ -25,9 +24,7 @@ buildPythonPackage rec {
   version = "3.3.0";
   format = "pyproject";
 
-  # Depends on thrift that at the moment do not work in Python 3.12
-  # see PR 328415 fix this.
-  disabled = pythonOlder "3.7" || pythonAtLeast "3.12";
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "databricks";
