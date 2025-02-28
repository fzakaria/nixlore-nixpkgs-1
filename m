From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] open-web-calendar: 1.42 -> 1.48
Date: Fri, 28 Feb 2025 13:37:05 +0000
Message-ID: <385801.patch.d06fab435bff@nixpkgs.nixlore.dev>
In-Reply-To: <385801@nixpkgs.nixlore.dev>
References: <385801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385801/commits/d06fab435bffb2db245edf1a77aba4317ef16a83
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://open-web-calendar.quelltext.eu/changelog/#v143
https://open-web-calendar.quelltext.eu/changelog/#v144
https://open-web-calendar.quelltext.eu/changelog/#v145
https://open-web-calendar.quelltext.eu/changelog/#v146
https://open-web-calendar.quelltext.eu/changelog/#v147
https://open-web-calendar.quelltext.eu/changelog/#v148
---
 pkgs/by-name/op/open-web-calendar/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/open-web-calendar/package.nix b/pkgs/by-name/op/open-web-calendar/package.nix
index 5e77b50f470b..0d8c0cc7cac9 100644
--- a/pkgs/by-name/op/open-web-calendar/package.nix
+++ b/pkgs/by-name/op/open-web-calendar/package.nix
@@ -12,7 +12,7 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "open-web-calendar";
-  version = "1.42";
+  version = "1.48";
   pyproject = true;
 
   disabled = python.pythonOlder "3.9";
@@ -20,7 +20,7 @@ python.pkgs.buildPythonApplication rec {
   src = fetchPypi {
     inherit version;
     pname = "open_web_calendar";
-    hash = "sha256-w4XaT1+qIM80K6B+LIAeYdZzYIw4FYSd/nvWphOx460=";
+    hash = "sha256-SSe5vkrfTpUFdSLglBxo5//VZfuXYnWs5sUKJL2zWOw=";
   };
 
   # The Pypi tarball doesn't contain open_web_calendars/features
@@ -35,6 +35,7 @@ python.pkgs.buildPythonApplication rec {
   build-system = with python.pkgs; [
     hatchling
     hatch-vcs
+    hatch-requirements-txt
   ];
 
   dependencies =
@@ -44,6 +45,10 @@ python.pkgs.buildPythonApplication rec {
       flask-allowed-hosts
       flask
       icalendar
+      icalendar-compatibility
+      cryptography
+      bcrypt
+      caldav
       requests
       pyyaml
       recurring-ical-events
@@ -52,6 +57,7 @@ python.pkgs.buildPythonApplication rec {
       beautifulsoup4
       lxml-html-clean
       pytz
+      mergecal
     ]
     ++ requests.optional-dependencies.socks;
 
