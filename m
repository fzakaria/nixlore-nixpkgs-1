From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.leb128: fix build
Date: Mon, 12 Aug 2024 22:28:08 +0000
Message-ID: <334249.patch.097287fee844@nixpkgs.nixlore.dev>
In-Reply-To: <334249@nixpkgs.nixlore.dev>
References: <334249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334249/commits/097287fee84451864499bcad0259d9567b46ba96
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes: #334248
---
 pkgs/development/python-modules/leb128/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/leb128/default.nix b/pkgs/development/python-modules/leb128/default.nix
index 1606c54c340c..d889a361d9cf 100644
--- a/pkgs/development/python-modules/leb128/default.nix
+++ b/pkgs/development/python-modules/leb128/default.nix
@@ -1,6 +1,7 @@
 {
   buildPythonPackage,
   fetchFromGitHub,
+  setuptools,
   pytestCheckHook,
   lib,
 }:
@@ -8,7 +9,7 @@
 buildPythonPackage rec {
   pname = "leb128";
   version = "1.0.7";
-  format = "setuptools";
+  pyproject = true;
 
   # fetchPypi doesn't include files required for tests
   src = fetchFromGitHub {
@@ -18,7 +19,10 @@ buildPythonPackage rec {
     hash = "sha256-17C0Eic8T2PFkuIGExcrfb3b1HldaSBAPSh5TtRBUuU=";
   };
 
+  build-system = [ setuptools ];
+
   nativeCheckInputs = [ pytestCheckHook ];
+
   pythonImportsCheck = [ "leb128" ];
 
   meta = with lib; {
