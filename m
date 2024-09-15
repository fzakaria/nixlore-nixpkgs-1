From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-celery-beat: 2.6.0 -> 2.7.0
Date: Sun, 15 Sep 2024 08:28:11 +0000
Message-ID: <342012.patch.fc384517f180@nixpkgs.nixlore.dev>
In-Reply-To: <342012@nixpkgs.nixlore.dev>
References: <342012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342012/commits/fc384517f18073666e8fb70c86c84a188e1b4512
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/celery/django-celery-beat/compare/refs/tags/v2.6.0...v2.7.0

Changelog: https://github.com/celery/django-celery-beat/releases/tag/v2.7.0
---
 .../django-celery-beat/default.nix             | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/django-celery-beat/default.nix b/pkgs/development/python-modules/django-celery-beat/default.nix
index df4cc45bb0f4..64127acc6923 100644
--- a/pkgs/development/python-modules/django-celery-beat/default.nix
+++ b/pkgs/development/python-modules/django-celery-beat/default.nix
@@ -5,7 +5,7 @@
   cron-descriptor,
   django-timezone-field,
   ephem,
-  fetchPypi,
+  fetchFromGitHub,
   pytest-django,
   pytest-timeout,
   pytestCheckHook,
@@ -17,21 +17,23 @@
 
 buildPythonPackage rec {
   pname = "django-celery-beat";
-  version = "2.6.0";
+  version = "2.7.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-91stEpcx8SFL6Dg+GPrmv+rNtV3/shFs6EkiLAEG+a0=";
+  src = fetchFromGitHub {
+    owner = "celery";
+    repo = "django-celery-beat";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-XWcmKQXNw8eoGkld77E3rHpR9ofa1i2qO/JI8Hnpi9M=";
   };
 
-  nativeBuildInputs = [ setuptools ];
-
   pythonRelaxDeps = [ "django" ];
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     cron-descriptor
     python-crontab
     celery
