From: "emaryn" <emaryn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 017/100] csvkit: 2.0.1 -> 2.1.0
Date: Wed, 19 Mar 2025 18:12:39 +0000
Message-ID: <391343.patch.3db039176ad3@nixpkgs.nixlore.dev>
In-Reply-To: <391343@nixpkgs.nixlore.dev>
References: <391343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391343/commits/3db039176ad32fcd86fc49abc329748159292929
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/wireservice/csvkit/blob/2.1.0/CHANGELOG.rst
---
 pkgs/by-name/cs/csvkit/package.nix | 24 +++++++++---------------
 1 file changed, 9 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/cs/csvkit/package.nix b/pkgs/by-name/cs/csvkit/package.nix
index 2c852ab32d85..1c69c0be9d9e 100644
--- a/pkgs/by-name/cs/csvkit/package.nix
+++ b/pkgs/by-name/cs/csvkit/package.nix
@@ -1,24 +1,22 @@
 {
   lib,
-  python3,
+  python3Packages,
   fetchPypi,
 }:
 
-let
+python3Packages.buildPythonApplication rec {
   pname = "csvkit";
-  version = "2.0.1";
-  pythonEnv = python3;
-in
-pythonEnv.pkgs.buildPythonApplication {
-  inherit pname version;
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-qpRgJm1XE/8xKkFO0+3Ybgw6MdqbLidYy+VkP+EUbdE=";
+    hash = "sha256-uR6PWkhYiMPFFbFcwlJc5L5c/NT0dm6tgxE+eHtf1TY=";
   };
 
-  propagatedBuildInputs = with pythonEnv.pkgs; [
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
     agate
     agate-excel
     agate-dbf
@@ -26,13 +24,9 @@ pythonEnv.pkgs.buildPythonApplication {
     setuptools # csvsql imports pkg_resources
   ];
 
-  nativeCheckInputs = with pythonEnv.pkgs; [
-    pytestCheckHook
-  ];
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
 
-  pythonImportsCheck = [
-    "csvkit"
-  ];
+  pythonImportsCheck = [ "csvkit" ];
 
   disabledTests = [
     # Tries to compare CLI output - and fails!
