From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.canmatrix: 1.0 -> 1.2
Date: Tue, 27 May 2025 14:18:03 +0000
Message-ID: <411418.patch.fc898084500a@nixpkgs.nixlore.dev>
In-Reply-To: <411418@nixpkgs.nixlore.dev>
References: <411418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/411418/commits/fc898084500abe0d3f6a990e1e488eacceacedfb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ebroecker/canmatrix/releases/tag/1.2
---
 .../python-modules/canmatrix/default.nix      | 26 +++++++------------
 1 file changed, 9 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/canmatrix/default.nix b/pkgs/development/python-modules/canmatrix/default.nix
index 372a8ed685fb..511afe5f353a 100644
--- a/pkgs/development/python-modules/canmatrix/default.nix
+++ b/pkgs/development/python-modules/canmatrix/default.nix
@@ -4,50 +4,39 @@
   buildPythonPackage,
   click,
   fetchFromGitHub,
-  future,
-  importlib-metadata,
   ldfparser,
   lxml,
   openpyxl,
+  pytest-cov-stub,
+  pytest-timeout,
   pytestCheckHook,
   pythonOlder,
   pyyaml,
   setuptools,
-  six,
-  versioneer,
   xlrd,
   xlwt,
 }:
 
 buildPythonPackage rec {
   pname = "canmatrix";
-  version = "1.0";
+  version = "1.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.9";
 
   src = fetchFromGitHub {
     owner = "ebroecker";
     repo = "canmatrix";
     tag = version;
-    hash = "sha256-UUJnLVt+uOj8Eav162btprkUeTemItGrSnBBB9UhJJI=";
+    hash = "sha256-PfegsFha7ernSqnMeaDoLf1jLx1CiOoiYi34dESEgBY=";
   };
 
-  postPatch = ''
-    # Remove vendorized versioneer.py
-    rm versioneer.py
-  '';
-
   build-system = [ setuptools ];
 
-  nativeBuildInputs = [ versioneer ];
-
   dependencies = [
     attrs
     click
-    future
-    six
-  ] ++ lib.optionals (pythonOlder "3.8") [ importlib-metadata ];
+  ];
 
   optional-dependencies = {
     arxml = [ lxml ];
@@ -64,12 +53,15 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
+    pytest-cov-stub
+    pytest-timeout
     pytestCheckHook
   ] ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   pytestFlagsArray = [
     # long_envvar_name_imports requires stable key value pair ordering
     "-s src/canmatrix"
+    "tests/"
   ];
 
   disabledTests = [ "long_envvar_name_imports" ];
