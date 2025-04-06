From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] apache-airflow: sort arguments and dependencies
Date: Sun, 06 Apr 2025 12:10:11 +0000
Message-ID: <396544.patch.424f6d30551e@nixpkgs.nixlore.dev>
In-Reply-To: <396544@nixpkgs.nixlore.dev>
References: <396544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/396544/commits/424f6d30551ede3fe748a5c309ac8e4efd203b17
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ap/apache-airflow/python-package.nix      | 38 ++++++++++---------
 1 file changed, 21 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ap/apache-airflow/python-package.nix b/pkgs/by-name/ap/apache-airflow/python-package.nix
index 4423b17bc54f..a5a003f05d05 100644
--- a/pkgs/by-name/ap/apache-airflow/python-package.nix
+++ b/pkgs/by-name/ap/apache-airflow/python-package.nix
@@ -1,14 +1,23 @@
 {
   lib,
   stdenv,
-  python,
-  buildPythonPackage,
   fetchFromGitHub,
+  writeScript,
+
+  # javascript
+  fetchYarnDeps,
+  nodejs,
+  webpack-cli,
+  yarnBuildHook,
+  yarnConfigHook,
+
+  # python
   alembic,
   argcomplete,
   asgiref,
   attrs,
   blinker,
+  buildPythonPackage,
   cached-property,
   cattrs,
   clickclick,
@@ -21,20 +30,21 @@
   deprecated,
   dill,
   flask,
-  flask-login,
   flask-appbuilder,
   flask-caching,
+  flask-login,
   flask-session,
   flask-wtf,
+  freezegun,
   gitpython,
   google-re2,
   graphviz,
   gunicorn,
   httpx,
-  iso8601,
-  importlib-resources,
   importlib-metadata,
+  importlib-resources,
   inflection,
+  iso8601,
   itsdangerous,
   jinja2,
   jsonschema,
@@ -56,6 +66,9 @@
   pydantic,
   pygments,
   pyjwt,
+  pytest-asyncio,
+  pytestCheckHook,
+  python,
   python-daemon,
   python-dateutil,
   python-nvd3,
@@ -72,19 +85,10 @@
   tabulate,
   tenacity,
   termcolor,
+  time-machine,
   typing-extensions,
   unicodecsv,
   werkzeug,
-  freezegun,
-  pytest-asyncio,
-  pytestCheckHook,
-  time-machine,
-  yarnConfigHook,
-  yarnBuildHook,
-  nodejs,
-  webpack-cli,
-  fetchYarnDeps,
-  writeScript,
 
   # Extra airflow providers to enable
   enabledProviders ? [ ],
@@ -174,17 +178,17 @@ buildPythonPackage rec {
     flask
     flask-appbuilder
     flask-caching
+    flask-login
     flask-session
     flask-wtf
-    flask-login
     gitpython
     google-re2
     graphviz
     gunicorn
     httpx
-    iso8601
     importlib-resources
     inflection
+    iso8601
     itsdangerous
     jinja2
     jsonschema
