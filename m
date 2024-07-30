From: "Greg Hellings" <greg.hellings@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.tree-sitter0_21: remove Python 3.12 limit
Date: Tue, 30 Jul 2024 22:39:34 +0000
Message-ID: <331173.patch.f97a1c5460c3@nixpkgs.nixlore.dev>
In-Reply-To: <331173@nixpkgs.nixlore.dev>
References: <331173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331173/commits/f97a1c5460c3ac4286f68681054986166edc284c
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

distutils was removed from the standard library in Python 3.12, but it
is required to propagate to tree-sitter0_21's dependent applications.
Removing the limitation on the package and adding distutils to the
dependencies allows this library to be useful in Python 3.12.
---
 .../python-modules/tree-sitter0_21/default.nix            | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tree-sitter0_21/default.nix b/pkgs/development/python-modules/tree-sitter0_21/default.nix
index 665f7d6b56ce..2e0dde0da3a6 100644
--- a/pkgs/development/python-modules/tree-sitter0_21/default.nix
+++ b/pkgs/development/python-modules/tree-sitter0_21/default.nix
@@ -6,6 +6,7 @@
   pythonOlder,
   pythonAtLeast,
   setuptools,
+  distutils,
 }:
 
 buildPythonPackage rec {
@@ -13,8 +14,7 @@ buildPythonPackage rec {
   version = "0.21.3";
   pyproject = true;
 
-  # https://github.com/tree-sitter/py-tree-sitter/issues/209
-  disabled = pythonAtLeast "3.12" || pythonOlder "3.7";
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "tree-sitter";
@@ -30,6 +30,10 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "tree_sitter" ];
 
+  # Needed explicitly for Python >= 3.12 as tree-sitter provides
+  # calls to distutils functions to compile language files
+  dependencies = lib.optionals (pythonAtLeast "3.12") [ distutils ];
+
   preCheck = ''
     rm -r tree_sitter
   '';
