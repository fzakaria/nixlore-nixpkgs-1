From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] weblate: 5.9.2 -> 5.10
Date: Sat, 15 Feb 2025 15:27:47 +0000
Message-ID: <382341.patch.8ba1fefd7679@nixpkgs.nixlore.dev>
In-Reply-To: <382341@nixpkgs.nixlore.dev>
References: <382341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382341/commits/8ba1fefd767932cd8853969e4a4cec5b5c61ceb1
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/WeblateOrg/weblate/releases/tag/weblate-5.10
also compile messages during build
---
 pkgs/by-name/we/weblate/package.nix | 21 ++++++++++++---------
 1 file changed, 12 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/we/weblate/package.nix b/pkgs/by-name/we/weblate/package.nix
index c5e954134479..730456373768 100644
--- a/pkgs/by-name/we/weblate/package.nix
+++ b/pkgs/by-name/we/weblate/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3,
   fetchFromGitHub,
+  gettext,
   pango,
   harfbuzz,
   librsvg,
@@ -26,7 +27,7 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "weblate";
-  version = "5.9.2";
+  version = "5.10";
 
   pyproject = true;
 
@@ -39,7 +40,7 @@ python.pkgs.buildPythonApplication rec {
     owner = "WeblateOrg";
     repo = "weblate";
     tag = "weblate-${version}";
-    hash = "sha256-/fsNQvIIgcTPZHHIwr8sruEJpPJTmXbevoxy1GPmOOU=";
+    hash = "sha256-DRodQb4IvLfpL+TzLigtiKTvXvGYbpa9Ej4+fCHSGmo=";
   };
 
   patches = [
@@ -47,7 +48,9 @@ python.pkgs.buildPythonApplication rec {
     ./cache.lock.patch
   ];
 
-  build-system = with python.pkgs; [ setuptools ];
+  build-system = [ gettext ] ++ (with python.pkgs; [ setuptools ]);
+
+  nativeBuildInputs = [ gettext ];
 
   # Build static files into a separate output
   postBuild =
@@ -64,14 +67,11 @@ python.pkgs.buildPythonApplication rec {
       mkdir $static
       cat weblate/settings_example.py ${staticSettings} > weblate/settings_static.py
       export DJANGO_SETTINGS_MODULE="weblate.settings_static"
+      ${python.pythonOnBuildForHost.interpreter} manage.py compilemessages
       ${python.pythonOnBuildForHost.interpreter} manage.py collectstatic --no-input
       ${python.pythonOnBuildForHost.interpreter} manage.py compress
     '';
 
-  pythonRelaxDeps = [
-    "rapidfuzz"
-  ];
-
   dependencies =
     with python.pkgs;
     [
@@ -99,14 +99,16 @@ python.pkgs.buildPythonApplication rec {
       django-otp
       django-otp-webauthn
       django
+      djangorestframework-csv
       djangorestframework
+      docutils
       drf-spectacular
+      drf-standardized-errors
       filelock
       fluent-syntax
       gitpython
       hiredis
       html2text
-      httpx
       iniparse
       jsonschema
       lxml
@@ -143,7 +145,8 @@ python.pkgs.buildPythonApplication rec {
     ++ django.optional-dependencies.argon2
     ++ python-redis-lock.optional-dependencies.django
     ++ celery.optional-dependencies.redis
-    ++ drf-spectacular.optional-dependencies.sidecar;
+    ++ drf-spectacular.optional-dependencies.sidecar
+    ++ drf-standardized-errors.optional-dependencies.openapi;
 
   optional-dependencies = {
     postgres = with python.pkgs; [ psycopg ];
