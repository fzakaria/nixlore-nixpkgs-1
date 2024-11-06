From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.caldav: 1.3.9 -> 1.4.0
Date: Wed, 06 Nov 2024 01:18:14 +0000
Message-ID: <353941.patch.70f47b08a068@nixpkgs.nixlore.dev>
In-Reply-To: <353941@nixpkgs.nixlore.dev>
References: <353941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353941/commits/70f47b08a068ddbf48e580fe0cdd176ef36b961d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-caldav/caldav/compare/refs/tags/v1.3.9...v1.4.0

Changelog: https://github.com/python-caldav/caldav/blob/v1.4.0/CHANGELOG.md
---
 .../python-modules/caldav/default.nix         | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/caldav/default.nix b/pkgs/development/python-modules/caldav/default.nix
index 9813d9b581bc..ce517c659439 100644
--- a/pkgs/development/python-modules/caldav/default.nix
+++ b/pkgs/development/python-modules/caldav/default.nix
@@ -7,10 +7,10 @@
   pytestCheckHook,
   pythonOlder,
   python,
-  pytz,
   recurring-ical-events,
   requests,
   setuptools,
+  setuptools-scm,
   toPythonModule,
   tzlocal,
   vobject,
@@ -19,32 +19,32 @@
 
 buildPythonPackage rec {
   pname = "caldav";
-  version = "1.3.9";
-
+  version = "1.4.0";
   pyproject = true;
-  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "python-caldav";
-    repo = pname;
+    repo = "caldav";
     rev = "refs/tags/v${version}";
-    hash = "sha256-R9zXwD0sZE4bg6MTHWWCWWlZ5wH0H6g650zA7AboAo8=";
+    hash = "sha256-rixhEIcl37ZIiYFOnJY0Ww75xZy3o/436JcgLmoOGi0=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     vobject
     lxml
     requests
     icalendar
     recurring-ical-events
-    pytz
-    tzlocal
   ];
 
   nativeCheckInputs = [
     pytestCheckHook
+    tzlocal
     (toPythonModule (xandikos.override { python3Packages = python.pkgs; }))
   ];
 
