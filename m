From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.pytado: 0.17.7 -> 0.18.5
Date: Wed, 25 Dec 2024 11:25:23 +0000
Message-ID: <368097.patch.6599b8df3ed5@nixpkgs.nixlore.dev>
In-Reply-To: <368097@nixpkgs.nixlore.dev>
References: <368097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368097/commits/6599b8df3ed5d849dd12036c5a675f00dbd51355
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/wmalgadey/PyTado/releases/tag/0.18.5
---
 .../python-modules/python-tado/default.nix    | 21 ++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/python-tado/default.nix b/pkgs/development/python-modules/python-tado/default.nix
index f9f4eb6e6684..f456149dc308 100644
--- a/pkgs/development/python-modules/python-tado/default.nix
+++ b/pkgs/development/python-modules/python-tado/default.nix
@@ -5,12 +5,13 @@
   pytestCheckHook,
   pythonOlder,
   requests,
+  responses,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "python-tado";
-  version = "0.17.7";
+  version = "0.18.5";
   pyproject = true;
 
   disabled = pythonOlder "3.5";
@@ -19,14 +20,28 @@ buildPythonPackage rec {
     owner = "wmalgadey";
     repo = "PyTado";
     rev = "refs/tags/${version}";
-    hash = "sha256-WpGznYNVpis1pM9PRXHnQVev3JW6baUT5J9iPxwd0Uk=";
+    hash = "sha256-NW3Au4meVf9QFVqmsx6f2TQus6QxanILx5U5GlVc3TE=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [ requests ];
 
-  nativeCheckInputs = [ pytestCheckHook ];
+  nativeCheckInputs = [
+    responses
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Tests require network access
+    "test_interface_with_tado_api"
+  ];
+
+  disabledTestPaths = [
+    # Tests require network access
+    "tests/test_my_tado.py"
+    "tests/test_my_zone.py"
+  ];
 
   pythonImportsCheck = [ "PyTado" ];
 
