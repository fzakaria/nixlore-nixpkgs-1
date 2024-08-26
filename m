From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.recurring-ical-events: 2.2.0 -> 3.2.0
Date: Mon, 26 Aug 2024 00:32:26 +0000
Message-ID: <337367.patch.e5c01afd828f@nixpkgs.nixlore.dev>
In-Reply-To: <337367@nixpkgs.nixlore.dev>
References: <337367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/337367/commits/e5c01afd828f3b69ec1d4f67ba7d0ca7df54f400
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/niccokunzmann/python-recurring-ical-events/compare/v2.2.0...v3.2.0

Changelog: https://github.com/niccokunzmann/python-recurring-ical-events/blob/v3.2.0/README.rst#changelog
---
 .../recurring-ical-events/default.nix         | 26 ++++++++++++++-----
 1 file changed, 19 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/recurring-ical-events/default.nix b/pkgs/development/python-modules/recurring-ical-events/default.nix
index bd3b2b7a99a2..f5a266700b97 100644
--- a/pkgs/development/python-modules/recurring-ical-events/default.nix
+++ b/pkgs/development/python-modules/recurring-ical-events/default.nix
@@ -3,22 +3,23 @@
   buildPythonPackage,
   pythonOlder,
   fetchFromGitHub,
+  fetchpatch2,
   setuptools,
   icalendar,
-  pytz,
   python-dateutil,
+  tzdata,
   x-wr-timezone,
   pytestCheckHook,
+  pytz,
   restructuredtext-lint,
   pygments,
-  tzdata,
 }:
 
 buildPythonPackage rec {
   pname = "recurring-ical-events";
-  version = "2.2.0";
+  version = "3.2.0";
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   pyproject = true;
 
@@ -26,23 +27,34 @@ buildPythonPackage rec {
     owner = "niccokunzmann";
     repo = "python-recurring-ical-events";
     rev = "v${version}";
-    hash = "sha256-Njd+sc35jlA96iVf2uuVN2BK92ctwUDfBAUfpgqtPs0=";
+    hash = "sha256-qglApMoRtMqg03HBO00k9anRquA5X9ew919QUMWIpjo=";
   };
 
+  patches = [
+    # https://github.com/niccokunzmann/python-recurring-ical-events/pull/169
+    (fetchpatch2 {
+      name = "make-tests-compatible-with-icalendar-v5.patch";
+      url = "https://github.com/niccokunzmann/python-recurring-ical-events/commit/0bb4b4586b55978a1d154cd7abbc42eaf1cefb92.patch";
+      hash = "sha256-1tG/U0ELMIwS50eolXNou0aFQBZGNjcc2Zcz1gd8rd4=";
+    })
+  ];
+
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [ "icalendar" ];
+
   dependencies = [
     icalendar
-    pytz
     python-dateutil
+    tzdata
     x-wr-timezone
   ];
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytz
     restructuredtext-lint
     pygments
-    tzdata
   ];
 
   pythonImportsCheck = [ "recurring_ical_events" ];
