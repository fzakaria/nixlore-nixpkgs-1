From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.jaraco-abode: 6.2.1 -> 6.3.0
Date: Wed, 26 Mar 2025 23:56:46 +0000
Message-ID: <393550.patch.dbd4a16a18e3@nixpkgs.nixlore.dev>
In-Reply-To: <393550@nixpkgs.nixlore.dev>
References: <393550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/393550/commits/dbd4a16a18e394f61da935b249d1503ef1be8710
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jaraco/jaraco.abode/compare/refs/tags/v6.2.1...v6.3.0

Changelog: https://github.com/jaraco/jaraco.abode/blob/v6.3.0/NEWS.rst
---
 .../python-modules/jaraco-abode/default.nix   | 26 +++++++++----------
 1 file changed, 12 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/jaraco-abode/default.nix b/pkgs/development/python-modules/jaraco-abode/default.nix
index 3154651d486c..e5c4147dd0ac 100644
--- a/pkgs/development/python-modules/jaraco-abode/default.nix
+++ b/pkgs/development/python-modules/jaraco-abode/default.nix
@@ -9,15 +9,15 @@
   jaraco-collections,
   jaraco-itertools,
   jaraco-context,
+  jaraco-functools,
   jaraco-net,
   keyring,
   lomond,
   more-itertools,
   platformdirs,
+  pytest-responses,
   pytestCheckHook,
-  pythonOlder,
   requests,
-  requests-mock,
   requests-toolbelt,
   setuptools,
   setuptools-scm,
@@ -25,24 +25,22 @@
 
 buildPythonPackage rec {
   pname = "jaraco-abode";
-  version = "6.2.1";
+  version = "6.3.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "jaraco";
     repo = "jaraco.abode";
     tag = "v${version}";
-    hash = "sha256-t5AI2wpSM6xMzULEZYkUgGvcODM8PVxdd2Vy/PV0Ga4=";
+    hash = "sha256-AqnyQdLkg2vobVJ84X15AB0Yyj3gZf4rP3pEdk3MqZ4=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     requests
     lomond
     colorlog
@@ -57,11 +55,12 @@ buildPythonPackage rec {
     bx-py-utils
     platformdirs
     jaraco-itertools
+    jaraco-functools
   ];
 
   nativeCheckInputs = [
+    pytest-responses
     pytestCheckHook
-    requests-mock
   ];
 
   pythonImportsCheck = [ "jaraco.abode" ];
@@ -79,13 +78,12 @@ buildPythonPackage rec {
     "test_camera_capture_no_control_URLs"
   ];
 
-  meta = with lib; {
-    changelog = "https://github.com/jaraco/jaraco.abode/blob/${version}/CHANGES.rst";
+  meta = {
+    changelog = "https://github.com/jaraco/jaraco.abode/blob/${src.tag}/NEWS.rst";
     homepage = "https://github.com/jaraco/jaraco.abode";
     description = "Library interfacing to the Abode home security system";
-    mainProgram = "abode";
-    license = licenses.mit;
-    maintainers = with maintainers; [
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
       jamiemagee
       dotlambda
     ];
