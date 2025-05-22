From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-google-analytics-app: cleanup
Date: Thu, 22 May 2025 23:53:49 +0000
Message-ID: <409963.patch.0f1b754a1440@nixpkgs.nixlore.dev>
In-Reply-To: <409963@nixpkgs.nixlore.dev>
References: <409963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409963/commits/0f1b754a14401196a4e5946d7afccc6a611d7d19
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cleanup: modernize build, fix 'with lib'.
---
 .../django-google-analytics-app/default.nix   | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/django-google-analytics-app/default.nix b/pkgs/development/python-modules/django-google-analytics-app/default.nix
index 9d7f3de0f8aa..77fce01da096 100644
--- a/pkgs/development/python-modules/django-google-analytics-app/default.nix
+++ b/pkgs/development/python-modules/django-google-analytics-app/default.nix
@@ -7,17 +7,15 @@
   fetchFromGitHub,
   importlib-metadata,
   python,
-  pythonOlder,
   requests,
+  setuptools,
   structlog,
 }:
 
 buildPythonPackage rec {
   pname = "django-google-analytics-app";
   version = "6.0.0";
-  format = "setuptools";
-
-  disabled = pythonOlder "3.7";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "praekeltfoundation";
@@ -26,7 +24,14 @@ buildPythonPackage rec {
     hash = "sha256-0KLfGZY8qq5JGb+LJXpQRS76+qXtrf/hv6QLenm+BhQ=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  pythonRelaxDeps = [
+    "celery"
+    "django"
+  ];
+
+  dependencies = [
     beautifulsoup4
     celery
     django
@@ -43,11 +48,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "google_analytics" ];
 
-  meta = with lib; {
+  meta = {
     description = "Django Google Analytics brings the power of server side/non-js Google Analytics to your Django projects";
     homepage = "https://github.com/praekeltfoundation/django-google-analytics/";
     changelog = "https://github.com/praekeltfoundation/django-google-analytics/releases/tag/${version}";
-    license = licenses.bsd3;
-    maintainers = with maintainers; [ derdennisop ];
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ derdennisop ];
   };
 }
