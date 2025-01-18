From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.django-environ: 0.11.2 -> 0.12.0
Date: Sat, 18 Jan 2025 08:45:17 +0000
Message-ID: <374755.patch.2de545570b2e@nixpkgs.nixlore.dev>
In-Reply-To: <374755@nixpkgs.nixlore.dev>
References: <374755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/374755/commits/2de545570b2efe1b1c310d726cf26d477568ec75
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/joke2k/django-environ/releases/tag/v0.12.0
---
 .../python-modules/django-environ/default.nix | 28 ++++++++++++-------
 1 file changed, 18 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/django-environ/default.nix b/pkgs/development/python-modules/django-environ/default.nix
index 4820a064658e..47d4cf94731f 100644
--- a/pkgs/development/python-modules/django-environ/default.nix
+++ b/pkgs/development/python-modules/django-environ/default.nix
@@ -1,31 +1,39 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
   django,
-  six,
+  fetchPypi,
+  pythonOlder,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "django-environ";
-  version = "0.11.2";
-  format = "setuptools";
+  version = "0.12.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.9";
 
   src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-8yqHqgiZiUwn1OF3b6a0d+gWTtf2s+QQpiptcsqvZL4=";
+    pname = "django_environ";
+    inherit version;
+    hash = "sha256-In3IkUU91b3nacNEnPSnS28u6PerI2HJOgcGj0F5BBo=";
   };
 
+  build-system = [ setuptools ];
+
+  buildInputs = [ django ];
+
   # The testsuite fails to modify the base environment
   doCheck = false;
-  propagatedBuildInputs = [
-    django
-    six
-  ];
+
+  pythonImportsCheck = [ "environ" ];
 
   meta = with lib; {
     description = "Utilize environment variables to configure your Django application";
     homepage = "https://github.com/joke2k/django-environ/";
+    changelog = "https://github.com/joke2k/django-environ/releases/tag/v${version}";
     license = licenses.mit;
+    maintainers = with maintainers; [ ];
   };
 }
