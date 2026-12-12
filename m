From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.recurring-ical-events: use finalAttrs
Date: Sat, 12 Dec 2026 02:42:57 +0000
Message-ID: <601137.patch.4e33a42e81dc@nixpkgs.nixlore.dev>
In-Reply-To: <601137@nixpkgs.nixlore.dev>
References: <601137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601137/commits/4e33a42e81dc7b9a210f6803ceb5d134331d2c3b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/recurring-ical-events/default.nix  | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/recurring-ical-events/default.nix b/pkgs/development/python-modules/recurring-ical-events/default.nix
index 3f1d85a06cb8..0939a6e4aa97 100644
--- a/pkgs/development/python-modules/recurring-ical-events/default.nix
+++ b/pkgs/development/python-modules/recurring-ical-events/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  git,
   hatch-vcs,
   hatchling,
   icalendar,
@@ -15,7 +14,7 @@
   pygments,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "recurring-ical-events";
   version = "3.10.3";
   pyproject = true;
@@ -23,13 +22,13 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "PyCalendar";
     repo = "recurring-ical-events";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-MIqmAfiUryeN9WhHm6TKAVw9wyitdh5pb711mUUX/Ss=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace 'dynamic = ["urls", "version"]' 'version = "${version}"'
+      --replace 'dynamic = ["urls", "version"]' 'version = "${finalAttrs.version}"'
   '';
 
   build-system = [
@@ -54,10 +53,10 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "recurring_ical_events" ];
 
   meta = {
-    changelog = "https://github.com/PyCalendar/recurring-ical-events/blob/${src.tag}/docs/changelog.md";
+    changelog = "https://github.com/PyCalendar/recurring-ical-events/blob/${finalAttrs.src.tag}/docs/changelog.md";
     description = "Repeat ICalendar events by RRULE, RDATE and EXDATE";
     homepage = "https://github.com/PyCalendar/recurring-ical-events";
     license = lib.licenses.lgpl3Plus;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
-}
+})
