From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.jsonargparse: 4.35.0 -> 4.36.0
Date: Sat, 18 Jan 2025 08:21:39 +0000
Message-ID: <374746.patch.858a310831a4@nixpkgs.nixlore.dev>
In-Reply-To: <374746@nixpkgs.nixlore.dev>
References: <374746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374746/commits/858a310831a4fc26f83ef0d3a13d3ebfa2372af0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: omni-us/jsonargparse@refs/tags/v4.35.0...v4.36.0

Changelog: https://github.com/omni-us/jsonargparse/blob/v4.36.0/CHANGELOG.rst
---
 .../python-modules/jsonargparse/default.nix            | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/jsonargparse/default.nix b/pkgs/development/python-modules/jsonargparse/default.nix
index cfb405845743..b02ad887e890 100644
--- a/pkgs/development/python-modules/jsonargparse/default.nix
+++ b/pkgs/development/python-modules/jsonargparse/default.nix
@@ -16,6 +16,7 @@
   requests,
   ruyaml,
   setuptools,
+  toml,
   types-pyyaml,
   types-requests,
   typeshed-client,
@@ -23,7 +24,7 @@
 
 buildPythonPackage rec {
   pname = "jsonargparse";
-  version = "4.35.0";
+  version = "4.36.0";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -32,7 +33,7 @@ buildPythonPackage rec {
     owner = "omni-us";
     repo = "jsonargparse";
     tag = "v${version}";
-    hash = "sha256-+gxwajChbdcsIa8Jp0iva3ik5vZeMRa38KuoQwIGNoU=";
+    hash = "sha256-wtYE6DQ6EgTFJjzx3IdavnV6TUIGmvPM3PR/+9oeJAk=";
   };
 
   build-system = [ setuptools ];
@@ -65,6 +66,7 @@ buildPythonPackage rec {
       docstring-parser
       typeshed-client
     ];
+    toml = [ toml ];
     urls = [ requests ];
   };
 
@@ -78,9 +80,9 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "jsonargparse" ];
 
   meta = with lib; {
-    description = "Module to mplement minimal boilerplate CLIs derived from various sources";
+    description = "Module to implement minimal boilerplate CLIs derived from various sources";
     homepage = "https://github.com/omni-us/jsonargparse";
-    changelog = "https://github.com/omni-us/jsonargparse/blob/${version}/CHANGELOG.rst";
+    changelog = "https://github.com/omni-us/jsonargparse/blob/v${version}/CHANGELOG.rst";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
   };
