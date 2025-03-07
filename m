From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.yamlloader: refactor
Date: Fri, 07 Mar 2025 19:24:29 +0000
Message-ID: <387994.patch.9fac8ebc9990@nixpkgs.nixlore.dev>
In-Reply-To: <387994@nixpkgs.nixlore.dev>
References: <387994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/387994/commits/9fac8ebc9990286fccd4ab13707a6f7a05fa617a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/yamlloader/default.nix         | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/yamlloader/default.nix b/pkgs/development/python-modules/yamlloader/default.nix
index 43a79881bd66..388e88284bc7 100644
--- a/pkgs/development/python-modules/yamlloader/default.nix
+++ b/pkgs/development/python-modules/yamlloader/default.nix
@@ -2,7 +2,9 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  pytest,
+  hatch-vcs,
+  hatchling,
+  pytestCheckHook,
   pyyaml,
   hypothesis,
   pythonOlder,
@@ -11,7 +13,7 @@
 buildPythonPackage rec {
   pname = "yamlloader";
   version = "1.5.1";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -20,11 +22,16 @@ buildPythonPackage rec {
     hash = "sha256-jezhmwUKyxxqjKFKoweTOI+b4VT3NLgmVB+aGCjUHOw=";
   };
 
-  propagatedBuildInputs = [ pyyaml ];
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [ pyyaml ];
 
   nativeCheckInputs = [
     hypothesis
-    pytest
+    pytestCheckHook
   ];
 
   pythonImportsCheck = [
