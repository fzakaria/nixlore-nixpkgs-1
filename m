From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.cdcs: 0.2.3 -> 0.2.5
Date: Mon, 24 Mar 2025 12:06:47 +0000
Message-ID: <392694.patch.71291bedb976@nixpkgs.nixlore.dev>
In-Reply-To: <392694@nixpkgs.nixlore.dev>
References: <392694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/392694/commits/71291bedb9764cb2f67745d3bc4b9c6a6b39f1b6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/usnistgov/pycdcs/compare/refs/tags/v0.2.3...v0.2.5

Changelog: https://github.com/usnistgov/pycdcs/releases/tag/v0.2.5
---
 .../python-modules/cdcs/default.nix            | 18 +++++-------------
 1 file changed, 5 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/cdcs/default.nix b/pkgs/development/python-modules/cdcs/default.nix
index e2e420553e02..d5cada9d7e29 100644
--- a/pkgs/development/python-modules/cdcs/default.nix
+++ b/pkgs/development/python-modules/cdcs/default.nix
@@ -6,7 +6,6 @@
   numpy,
   pandas,
   pytestCheckHook,
-  pythonOlder,
   requests,
   responses,
   setuptools,
@@ -15,16 +14,14 @@
 
 buildPythonPackage rec {
   pname = "cdcs";
-  version = "0.2.3";
+  version = "0.2.5";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "usnistgov";
     repo = "pycdcs";
     tag = "v${version}";
-    hash = "sha256-HhAzULVWkKOWDJ6IZyBy0MYc/YGAFkSTLIgpdyvw1eI=";
+    hash = "sha256-u3txoe8ZfofMqhDB1ZhNF0mq9fYgwotRguVUezhDvwk=";
   };
 
   build-system = [ setuptools ];
@@ -44,16 +41,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "cdcs" ];
 
-  disabledTests = [
-    # Test is out-dated
-    "test_head"
-  ];
-
-  meta = with lib; {
+  meta = {
     description = "Python client for performing REST calls to configurable data curation system (CDCS) databases";
     homepage = "https://github.com/usnistgov/pycdcs";
     changelog = "https://github.com/usnistgov/pycdcs/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
