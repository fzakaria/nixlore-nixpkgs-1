From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python312Packages.dbt-adapters: 1.11.0 -> 1.14.0
Date: Mon, 24 Feb 2025 03:26:54 +0000
Message-ID: <384667.patch.03b90fef7cec@nixpkgs.nixlore.dev>
In-Reply-To: <384667@nixpkgs.nixlore.dev>
References: <384667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384667/commits/03b90fef7cec3ec76fc4bb422d40c2ead9603562
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/dbt-labs/dbt-adapters/blob/main/dbt-adapters/CHANGELOG.md
---
 .../python-modules/dbt-adapters/default.nix   | 31 +++++++++++--------
 1 file changed, 18 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/dbt-adapters/default.nix b/pkgs/development/python-modules/dbt-adapters/default.nix
index 6f6b07586cbb..9dd2125d0d37 100644
--- a/pkgs/development/python-modules/dbt-adapters/default.nix
+++ b/pkgs/development/python-modules/dbt-adapters/default.nix
@@ -3,33 +3,38 @@
   agate,
   buildPythonPackage,
   dbt-common,
-  fetchFromGitHub,
+  fetchPypi,
   hatchling,
   mashumaro,
   protobuf,
   pytestCheckHook,
-  pythonOlder,
   pytz,
   typing-extensions,
 }:
 
 buildPythonPackage rec {
   pname = "dbt-adapters";
-  version = "1.11.0";
+  version = "1.14.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
-  src = fetchFromGitHub {
-    owner = "dbt-labs";
-    repo = "dbt-adapters";
-    tag = "v${version}";
-    hash = "sha256-l2OwGbYFqUF6NOpIxmgyd7B3sCsZTCgu4noaSfwRFps=";
+  # missing tags on GitHub
+  src = fetchPypi {
+    pname = "dbt_adapters";
+    inherit version;
+    hash = "sha256-byBmlP3Gf8/olHl34L2SyMb4ZnKK5Gi1fZ3li2Acd+g=";
   };
 
+  postPatch = ''
+    mkdir src
+    mv dbt src
+  '';
+
   build-system = [ hatchling ];
 
-  pythonRelaxDeps = [ "protobuf" ];
+  pythonRelaxDeps = [
+    "mashumaro"
+    "protobuf"
+  ];
 
   dependencies = [
     agate
@@ -48,9 +53,9 @@ buildPythonPackage rec {
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = {
-    description = "The set of adapter protocols and base functionality that supports integration with dbt-core";
+    description = "Set of adapter protocols and base functionality that supports integration with dbt-core";
     homepage = "https://github.com/dbt-labs/dbt-adapters";
-    changelog = "https://github.com/dbt-labs/dbt-adapters/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/dbt-labs/dbt-adapters/blob/main/dbt-adapters/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = [ ];
   };
