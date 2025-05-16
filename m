From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pyyaml-env-tag: 0.1 -> 1.1
Date: Fri, 16 May 2025 19:15:17 +0000
Message-ID: <407711.patch.e6dbd46c3306@nixpkgs.nixlore.dev>
In-Reply-To: <407711@nixpkgs.nixlore.dev>
References: <407711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407711/commits/e6dbd46c330650f748ac96cabe22cc7a850e38db
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyyaml-env-tag/default.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/pyyaml-env-tag/default.nix b/pkgs/development/python-modules/pyyaml-env-tag/default.nix
index 8167c85c6534..8b2d70284a86 100644
--- a/pkgs/development/python-modules/pyyaml-env-tag/default.nix
+++ b/pkgs/development/python-modules/pyyaml-env-tag/default.nix
@@ -1,25 +1,26 @@
 {
   lib,
-  buildPythonPackage,
-  fetchPypi,
-  pythonOlder,
+  setuptools,
   pyyaml,
   pytestCheckHook,
+  fetchPypi,
+  buildPythonPackage,
 }:
 
 buildPythonPackage rec {
   pname = "pyyaml-env-tag";
-  version = "0.1";
-  format = "setuptools";
-  disabled = pythonOlder "3.6";
+  version = "1.1";
+  pyproject = true;
 
   src = fetchPypi {
     pname = "pyyaml_env_tag";
     inherit version;
-    sha256 = "1nsva88jsmwn0cb9jnrfiz4dvs9xakkpgfii7g1xwkx1pmsjc2bh";
+    hash = "sha256-LrOLdaLSHuBHXW2X7BnGMoen4UAjHkIUlp0OrJI81/8=";
   };
 
-  propagatedBuildInputs = [ pyyaml ];
+  build-system = [ setuptools ];
+
+  dependencies = [ pyyaml ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
@@ -28,7 +29,7 @@ buildPythonPackage rec {
   meta = with lib; {
     description = "Custom YAML tag for referencing environment variables";
     homepage = "https://github.com/waylan/pyyaml-env-tag";
-    license = with licenses; [ mit ];
+    license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
 }
