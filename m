From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.evosax: cleanup
Date: Sat, 08 Feb 2025 09:42:45 +0000
Message-ID: <380302.patch.c6582035714a@nixpkgs.nixlore.dev>
In-Reply-To: <380302@nixpkgs.nixlore.dev>
References: <380302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380302/commits/c6582035714a846ef8d4904525719f2ee049cd78
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/evosax/default.nix | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/evosax/default.nix b/pkgs/development/python-modules/evosax/default.nix
index aff474455aa9..143ece34b4ab 100644
--- a/pkgs/development/python-modules/evosax/default.nix
+++ b/pkgs/development/python-modules/evosax/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
 
   # build-system
@@ -17,12 +16,13 @@
   numpy,
   pyyaml,
 
-  # checks
+  # tests
   # brax, (unpackaged)
   # gymnax, (unpackaged)
   pytestCheckHook,
   torch,
   torchvision,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
@@ -30,8 +30,6 @@ buildPythonPackage rec {
   version = "0.1.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "RobertTLange";
     repo = "evosax";
@@ -54,16 +52,13 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "evosax" ];
 
-  preCheck = ''
-    export HOME=$(mktemp -d)
-  '';
-
   nativeCheckInputs = [
     # brax
     # gymnax
     pytestCheckHook
     torch
     torchvision
+    writableTmpDirAsHomeHook
   ];
 
   disabledTests = [
@@ -77,7 +72,7 @@ buildPythonPackage rec {
   meta = {
     description = "Evolution Strategies in JAX";
     homepage = "https://github.com/RobertTLange/evosax";
-    changelog = "https://github.com/RobertTLange/evosax/blob/${src.rev}/CHANGELOG.md";
+    changelog = "https://github.com/RobertTLange/evosax/releases/tag/v.${version}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
