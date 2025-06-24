From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.caldav: 1.6.0 -> 2.0.1
Date: Tue, 24 Jun 2025 05:43:30 +0000
Message-ID: <419455.patch.18576adb2c39@nixpkgs.nixlore.dev>
In-Reply-To: <419455@nixpkgs.nixlore.dev>
References: <419455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419455/commits/18576adb2c398732d97917f81ad69589ecc795f8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-caldav/caldav/compare/refs/tags/v1.6.0...refs/tags/v2.0.1

Changelog: https://github.com/python-caldav/caldav/blob/v2.0.1/CHANGELOG.md
---
 .../python-modules/caldav/default.nix         | 38 ++++++++++++-------
 1 file changed, 25 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/caldav/default.nix b/pkgs/development/python-modules/caldav/default.nix
index 99a18e14a498..eaa4df6c3223 100644
--- a/pkgs/development/python-modules/caldav/default.nix
+++ b/pkgs/development/python-modules/caldav/default.nix
@@ -2,60 +2,72 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
   icalendar,
   lxml,
+  manuel,
+  requests,
+  proxy-py,
+  pyfakefs,
   pytestCheckHook,
   pythonOlder,
   python,
+  radicale,
   recurring-ical-events,
-  requests,
-  setuptools,
-  setuptools-scm,
   toPythonModule,
   tzlocal,
   vobject,
+  writableTmpDirAsHomeHook,
   xandikos,
 }:
 
 buildPythonPackage rec {
   pname = "caldav";
-  version = "1.6.0";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "python-caldav";
     repo = "caldav";
     tag = "v${version}";
-    hash = "sha256-SWecaXiXp8DSOLVWzgPsbL7UGCtTBfNXYmuDQGdyqbQ=";
+    hash = "sha256-n7ZKTBXg66firbS34J41NrTM/PL/OrKMnS4iguRz4Ho=";
   };
 
   build-system = [
-    setuptools
-    setuptools-scm
+    hatch-vcs
+    hatchling
   ];
 
   dependencies = [
-    vobject
+    icalendar
     lxml
     requests
-    icalendar
     recurring-ical-events
   ];
 
   nativeCheckInputs = [
+    manuel
+    proxy-py
+    pyfakefs
     pytestCheckHook
+    (toPythonModule (radicale.override { python3 = python; }))
     tzlocal
+    vobject
+    writableTmpDirAsHomeHook
     (toPythonModule (xandikos.override { python3Packages = python.pkgs; }))
   ];
 
+  __darwinAllowLocalNetworking = true;
+
   pythonImportsCheck = [ "caldav" ];
 
-  meta = with lib; {
+  meta = {
     description = "CalDAV (RFC4791) client library";
     homepage = "https://github.com/python-caldav/caldav";
-    changelog = "https://github.com/python-caldav/caldav/blob/v${version}/CHANGELOG.md";
-    license = licenses.asl20;
-    maintainers = with maintainers; [
+    changelog = "https://github.com/python-caldav/caldav/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
       marenz
       dotlambda
     ];
