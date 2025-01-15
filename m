From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] python312Packages.django-cacheops: 7.0.2 -> 7.1
Date: Wed, 15 Jan 2025 21:17:22 +0000
Message-ID: <374142.patch.cde557c774cc@nixpkgs.nixlore.dev>
In-Reply-To: <374142@nixpkgs.nixlore.dev>
References: <374142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374142/commits/cde557c774cc475f916dd82095cd9ea2d5c0b67a
X-GitHub-Login: HarisDotParis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Suor/django-cacheops/blob/7.1/CHANGELOG
---
 .../python-modules/django-cacheops/default.nix     | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/django-cacheops/default.nix b/pkgs/development/python-modules/django-cacheops/default.nix
index ab29fb9d843c..022a84e057d2 100644
--- a/pkgs/development/python-modules/django-cacheops/default.nix
+++ b/pkgs/development/python-modules/django-cacheops/default.nix
@@ -15,23 +15,27 @@
   pythonOlder,
   nettools,
   pkgs,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "django-cacheops";
-  version = "7.0.2";
-  format = "setuptools";
+  version = "7.1";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-d6N8c9f6z8cpk2XtZqEr56SH3XRd2GwdM8ouv9OzKHg=";
+    pname = "django_cacheops";
+    inherit version;
+    hash = "sha256-7Aeau5aFVzIe4gjGJ0ggIxgg+YymN33alx8EmBvCq1I=";
   };
 
   pythonRelaxDeps = [ "funcy" ];
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     django
     funcy
     redis
