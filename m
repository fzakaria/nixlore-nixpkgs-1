From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.django-q: fix build
Date: Thu, 12 Dec 2024 16:58:09 +0000
Message-ID: <364654.patch.e8aede8883f3@nixpkgs.nixlore.dev>
In-Reply-To: <364654@nixpkgs.nixlore.dev>
References: <364654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364654/commits/e8aede8883f3056b93173f15b735487b87d53879
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-q/default.nix       |  8 ++-
 .../python-modules/django-q/pep-621.patch     | 50 ++++++++-----------
 2 files changed, 27 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/python-modules/django-q/default.nix b/pkgs/development/python-modules/django-q/default.nix
index 51670368c577..fac1bfa327a8 100644
--- a/pkgs/development/python-modules/django-q/default.nix
+++ b/pkgs/development/python-modules/django-q/default.nix
@@ -17,6 +17,7 @@
   pytestCheckHook,
   pythonOlder,
   redis,
+  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -33,20 +34,23 @@ buildPythonPackage rec {
     hash = "sha256-gFSrAl3QGoJEJfvTTvLQgViPPjeJ6BfvgEwgLLo+uAA=";
   };
 
-  # fixes empty version string
-  # analog to https://github.com/NixOS/nixpkgs/pull/171200
   patches = [ ./pep-621.patch ];
 
   build-system = [
     poetry-core
   ];
 
+  pythonRelaxDeps = [
+    "redis"
+  ];
+
   dependencies = [
     django-picklefield
     arrow
     blessed
     django
     future
+    setuptools # for pkg_resources
   ];
 
   nativeCheckInputs = [
diff --git a/pkgs/development/python-modules/django-q/pep-621.patch b/pkgs/development/python-modules/django-q/pep-621.patch
index e0a1568f4825..5f89201e3511 100644
--- a/pkgs/development/python-modules/django-q/pep-621.patch
+++ b/pkgs/development/python-modules/django-q/pep-621.patch
@@ -1,32 +1,24 @@
 diff --git a/pyproject.toml b/pyproject.toml
-index 9a83e90..0cdffaf 100644
+index 9a83e90..07068ac 100644
 --- a/pyproject.toml
 +++ b/pyproject.toml
-@@ -1,16 +1,12 @@
--[tool.poetry]
-+[project]
- name = "django-q"
- version = "1.3.9"
- description = "A multiprocessing distributed task queue for Django"
--authors = ["Ilan Steemers <koed00@gmail.com>"]
--maintainers = ["Ilan Steemers <koed00@gmail.com>"]
--license = "MIT"
-+authors = [ { name = "Ilan Steemers", email = "koed00@gmail.com"} ]
-+maintainers = [ { name = "Ilan Steemers", email = "koed00@gmail.com"} ]
-+license.text = "MIT"
- readme = 'README.rst'
-
--repository = "https://github.com/koed00/django-q"
--homepage = "https://django-q.readthedocs.org"
--documentation = "https://django-q.readthedocs.org"
--
- keywords = ["django", "distributed", "multiprocessing", "queue", "scheduler"]
-
- classifiers = [
-@@ -31,7 +27,6 @@ classifiers = [
-     'Topic :: System :: Distributed Computing',
-     'Topic :: Software Development :: Libraries :: Python Modules',
- ]
--include = ['CHANGELOG.md']
-
- [tool.poetry.plugins] # Optional super table
+@@ -67,13 +67,15 @@ pytest-cov = "^2.12.0"
+ black = { version = "^21.5b1", allow-prereleases = true }
+ isort = {extras = ["requirements_deprecated_finder"], version = "^5.8.0"}
+ 
+-[tool.poetry.extras]
++[build-system]
+ requires = ["poetry_core>=1.0.0"]
+-build-backend = ["poetry.core.masonry.api"]
++build-backend = "poetry.core.masonry.api"
++
++[tool.poetry.extras]
+ testing = ["django-redis", "croniter", "hiredis", "psutil", "iron-mq", "boto3", "pymongo"]
+ rollbar = ["django-q-rollbar"]
+ sentry = ["django-q-sentry"]
+ 
+ [tool.isort]
+ profile = "black"
+-multi_line_output = 3
+\ No newline at end of file
++multi_line_output = 3
