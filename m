From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-postgres-partition: 0.1.1 -> 0.1.4
Date: Wed, 25 Jun 2025 23:47:22 +0000
Message-ID: <420073.patch.4f72f7222c67@nixpkgs.nixlore.dev>
In-Reply-To: <420073@nixpkgs.nixlore.dev>
References: <420073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420073/commits/4f72f7222c6733ec66c2137d4c791dbe67b0eb11
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/burke-software/django-postgres-partition/-/releases/0.1.4
---
 .../django-postgres-partition/default.nix     | 24 +++++++++++--------
 1 file changed, 14 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/django-postgres-partition/default.nix b/pkgs/development/python-modules/django-postgres-partition/default.nix
index ad4069ab1e66..0b8ce8fd7a9b 100644
--- a/pkgs/development/python-modules/django-postgres-partition/default.nix
+++ b/pkgs/development/python-modules/django-postgres-partition/default.nix
@@ -1,29 +1,29 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitLab,
   setuptools,
   django,
   psycopg,
   python-dateutil,
+  nix-update-script,
 }:
 
 buildPythonPackage rec {
   pname = "django-postgres-partition";
-  version = "0.1.1";
+  version = "0.1.4";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit version;
-    pname = "django_postgres_partition";
-    hash = "sha256-KUrgnfUXWyRerW4dqtVZO9bu5jHYnHcVOIg97w695RU=";
+  src = fetchFromGitLab {
+    owner = "burke-software";
+    repo = "django-postgres-partition";
+    tag = version;
+    hash = "sha256-Wk+m75gO9iClN9/vXGBl27VcmqyE6c1xpQX+X1qcKuU=";
   };
 
   build-system = [ setuptools ];
 
-  pythonRelaxDeps = [
-    "django"
-  ];
+  pythonRelaxDeps = [ "django" ];
 
   dependencies = [
     django
@@ -31,13 +31,17 @@ buildPythonPackage rec {
     python-dateutil
   ];
 
-  doCheck = false; # pypi version doesn't ship with tests
+  # tests don't work yet, see https://gitlab.com/burke-software/django-postgres-partition/-/issues/4
+  doCheck = false;
 
   pythonImportsCheck = [ "psql_partition" ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Partition support for django, based on django-postgres-extra";
     homepage = "https://gitlab.com/burke-software/django-postgres-partition";
+    changelog = "https://gitlab.com/burke-software/django-postgres-partition/-/releases/${version}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ defelo ];
   };
