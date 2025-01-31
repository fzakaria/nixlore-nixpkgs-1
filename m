From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.rns: cleanup
Date: Fri, 31 Jan 2025 22:15:54 +0000
Message-ID: <378360.patch.295b03780caa@nixpkgs.nixlore.dev>
In-Reply-To: <378360@nixpkgs.nixlore.dev>
References: <378360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378360/commits/295b03780caa349d63389568727c1a0c4c43d45c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/rns/default.nix            | 39 +++++++++++--------
 1 file changed, 23 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/rns/default.nix b/pkgs/development/python-modules/rns/default.nix
index 82e72af1446c..89dccd77fdb8 100644
--- a/pkgs/development/python-modules/rns/default.nix
+++ b/pkgs/development/python-modules/rns/default.nix
@@ -1,15 +1,21 @@
 {
   lib,
-  bleak,
   buildPythonPackage,
-  cryptography,
-  esptool,
   fetchFromGitHub,
-  netifaces,
-  pyserial,
-  pythonOlder,
   replaceVars,
+  esptool,
+
+  # build-system
   setuptools,
+
+  # dependencies
+  bleak,
+  cryptography,
+  netifaces,
+  pyserial,
+
+  # tests
+  versionCheckHook,
 }:
 
 buildPythonPackage rec {
@@ -17,8 +23,6 @@ buildPythonPackage rec {
   version = "0.9.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "markqvist";
     repo = "Reticulum";
@@ -41,17 +45,20 @@ buildPythonPackage rec {
     pyserial
   ];
 
-  # Module has no tests
-  doCheck = false;
-
   pythonImportsCheck = [ "RNS" ];
 
-  meta = with lib; {
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
+  versionCheckProgram = "${placeholder "out"}/bin/rncp";
+  versionCheckProgramArg = [ "--version" ];
+
+  meta = {
     description = "Cryptography-based networking stack for wide-area networks";
-    homepage = "https://github.com/markqvist/Reticulum";
-    changelog = "https://github.com/markqvist/Reticulum/releases/tag/${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    homepage = "https://reticulum.network";
+    changelog = "https://github.com/markqvist/Reticulum/blob/${version}/Changelog.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       fab
       qbit
     ];
