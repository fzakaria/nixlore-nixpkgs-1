From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.python-mimeparse: 1.6.0 -> 2.0.0
Date: Wed, 08 Jan 2025 10:24:04 +0000
Message-ID: <372091.patch.c6706b564471@nixpkgs.nixlore.dev>
In-Reply-To: <372091@nixpkgs.nixlore.dev>
References: <372091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/372091/commits/c6706b564471e3a589f7ddfc3da5205e605e3454
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/falconry/python-mimeparse/compare/refs/tags/1.6.0...2.0.0

Changelog: https://github.com/falconry/python-mimeparse/releases/tag/2.0.0
---
 .../python-mimeparse/default.nix              | 23 +++++++++++--------
 1 file changed, 14 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/python-mimeparse/default.nix b/pkgs/development/python-modules/python-mimeparse/default.nix
index 979bb67ce7c7..9a8ca2837a94 100644
--- a/pkgs/development/python-modules/python-mimeparse/default.nix
+++ b/pkgs/development/python-modules/python-mimeparse/default.nix
@@ -1,29 +1,34 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  legacy-cgi,
+  fetchFromGitHub,
   pytestCheckHook,
-  pythonAtLeast,
+  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "python-mimeparse";
-  version = "1.6.0";
-  format = "setuptools";
+  version = "2.0.0";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    sha256 = "76e4b03d700a641fd7761d3cd4fdbbdcd787eade1ebfac43f877016328334f78";
+  disabled = pythonOlder "3.8";
+
+  src = fetchFromGitHub {
+    owner = "falconry";
+    repo = "python-mimeparse";
+    tag = version;
+    hash = "sha256-4LdfxVOioiyjeZjxCrvOELG+mJ4YOX4CUn+CXYWCtOo=";
   };
 
-  dependencies = lib.optionals (pythonAtLeast "3.13") [ legacy-cgi ];
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
   meta = with lib; {
     description = "Module provides basic functions for parsing mime-type names and matching them against a list of media-ranges";
     homepage = "https://github.com/dbtsai/python-mimeparse";
+    changelog = "https://github.com/falconry/python-mimeparse/releases/tag/${version}";
     license = licenses.mit;
     maintainers = [ ];
   };
