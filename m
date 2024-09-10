From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.recurring-ical-events: 3.2.0 -> 3.3.0
Date: Tue, 10 Sep 2024 19:24:54 +0000
Message-ID: <341077.patch.c370221bd91b@nixpkgs.nixlore.dev>
In-Reply-To: <341077@nixpkgs.nixlore.dev>
References: <341077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341077/commits/c370221bd91b5cb707935fd1cc6102512b0cb1a3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/niccokunzmann/python-recurring-ical-events/compare/v3.2.0...v3.3.0

Changelog: https://github.com/niccokunzmann/python-recurring-ical-events/blob/v3.3.0/README.rst#changelog
---
 .../recurring-ical-events/default.nix         | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/recurring-ical-events/default.nix b/pkgs/development/python-modules/recurring-ical-events/default.nix
index f5a266700b97..3be853d2fc5e 100644
--- a/pkgs/development/python-modules/recurring-ical-events/default.nix
+++ b/pkgs/development/python-modules/recurring-ical-events/default.nix
@@ -3,7 +3,6 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
-  fetchpatch2,
   setuptools,
   icalendar,
   python-dateutil,
@@ -17,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "recurring-ical-events";
-  version = "3.2.0";
+  version = "3.3.0";
 
   disabled = pythonOlder "3.8";
 
@@ -27,18 +26,9 @@ buildPythonPackage rec {
     owner = "niccokunzmann";
     repo = "python-recurring-ical-events";
     rev = "v${version}";
-    hash = "sha256-qglApMoRtMqg03HBO00k9anRquA5X9ew919QUMWIpjo=";
+    hash = "sha256-1Ggxi61epge6Rxc/vJ7OuuNjjeaQYReEPeOZV8DLghk=";
   };
 
-  patches = [
-    # https://github.com/niccokunzmann/python-recurring-ical-events/pull/169
-    (fetchpatch2 {
-      name = "make-tests-compatible-with-icalendar-v5.patch";
-      url = "https://github.com/niccokunzmann/python-recurring-ical-events/commit/0bb4b4586b55978a1d154cd7abbc42eaf1cefb92.patch";
-      hash = "sha256-1tG/U0ELMIwS50eolXNou0aFQBZGNjcc2Zcz1gd8rd4=";
-    })
-  ];
-
   build-system = [ setuptools ];
 
   pythonRelaxDeps = [ "icalendar" ];
@@ -57,6 +47,12 @@ buildPythonPackage rec {
     pygments
   ];
 
+  disabledTests = lib.optionals (lib.versionOlder icalendar.version "6") [
+    # ModuleNotFoundError: No module named 'icalendar.timezone'
+    "test_can_import_zoneinfo"
+    "test_documentation_file"
+  ];
+
   pythonImportsCheck = [ "recurring_ical_events" ];
 
   meta = {
