From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] home-assistant: 2026.12.1 -> 2026.12.2
Date: Fri, 11 Dec 2026 15:52:23 +0000
Message-ID: <600860.patch.c794b77c26cc@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/c794b77c26cced30be97f482ad05f232364bfd38
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant/core/compare/2026.12.1...2026.12.2

Changelog: https://github.com/home-assistant/core/releases/tag/2026.12.2
---
 pkgs/servers/home-assistant/component-packages.nix | 2 +-
 pkgs/servers/home-assistant/default.nix            | 8 +++++---
 2 files changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 056aa1b85d67..b18729a46df0 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2,7 +2,7 @@
 # Do not edit!
 
 {
-  version = "2026.12.1";
+  version = "2026.12.2";
   components = {
     "3_day_blinds" =
       ps: with ps; [
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 6617aed463ac..a9360dbf6dc9 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -141,7 +141,7 @@ let
   extraBuildInputs = extraPackages python3Packages;
 
   # Don't forget to run update-component-packages.py after updating
-  hassVersion = "2026.12.1";
+  hassVersion = "2026.12.2";
 
 in
 python3Packages.buildPythonApplication rec {
@@ -162,13 +162,13 @@ python3Packages.buildPythonApplication rec {
     owner = "home-assistant";
     repo = "core";
     tag = version;
-    hash = "sha256-Gh4SASzKokmOTRGED9EfNA9JjuROuqjsK9qcCDZSVig=";
+    hash = "sha256-UjdTBNb6KIELFHvDXJpu2EZuXNJU+Q3036s6MO2KBGM=";
   };
 
   # Secondary source is pypi sdist for translations
   sdist = fetchPypi {
     inherit pname version;
-    hash = "sha256-RAA1e5rvZ9L2Kp3T+sZSfqwlD4Me4t+61gNrJ876q0o=";
+    hash = "sha256-njEyEe2n9sUbglUNEyoiVW3rQQ23y55XJ6c2Kijf5Rc=";
   };
 
   build-system = with python3Packages; [
@@ -261,6 +261,8 @@ python3Packages.buildPythonApplication rec {
     infrared-protocols
     jinja2
     lru-dict
+    meteorjson
+    meteorjson-orjson
     mutagen
     orjson
     packaging
