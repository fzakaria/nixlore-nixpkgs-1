From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] python3Packages.django-postgres-partition: don't pin django_5_2
Date: Thu, 12 Jun 2025 02:56:01 +0000
Message-ID: <416022.patch.127252b5ed85@nixpkgs.nixlore.dev>
In-Reply-To: <416022@nixpkgs.nixlore.dev>
References: <416022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/416022/commits/127252b5ed85c83416c6de760d97b00dd14cab8e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-postgres-partition/default.nix  | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-postgres-partition/default.nix b/pkgs/development/python-modules/django-postgres-partition/default.nix
index faf3774871e1..ad4069ab1e66 100644
--- a/pkgs/development/python-modules/django-postgres-partition/default.nix
+++ b/pkgs/development/python-modules/django-postgres-partition/default.nix
@@ -3,7 +3,7 @@
   buildPythonPackage,
   fetchPypi,
   setuptools,
-  django_5_2,
+  django,
   psycopg,
   python-dateutil,
 }:
@@ -21,8 +21,12 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "django"
+  ];
+
   dependencies = [
-    django_5_2
+    django
     psycopg
     python-dateutil
   ];
