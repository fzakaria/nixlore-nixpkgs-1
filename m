From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python311Packages.django-import-export: refactor
Date: Sat, 18 May 2024 12:58:37 +0000
Message-ID: <312650.patch.eaaf883c8599@nixpkgs.nixlore.dev>
In-Reply-To: <312650@nixpkgs.nixlore.dev>
References: <312650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/312650/commits/eaaf883c8599d0f5c9a6cd7d368786e8e27ebd00
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-import-export/default.nix            | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-import-export/default.nix b/pkgs/development/python-modules/django-import-export/default.nix
index b0e89e389274..fd6f0d43f7ea 100644
--- a/pkgs/development/python-modules/django-import-export/default.nix
+++ b/pkgs/development/python-modules/django-import-export/default.nix
@@ -7,6 +7,7 @@
 , psycopg2
 , python
 , pythonOlder
+, pythonRelaxDepsHook
 , pytz
 , setuptools-scm
 , tablib
@@ -15,22 +16,30 @@
 buildPythonPackage rec {
   pname = "django-import-export";
   version = "4.0.3";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "django-import-export";
-    repo = pname;
+    repo = "django-import-export";
     rev = "refs/tags/${version}";
     hash = "sha256-ItJx9yJSy88/OvkpjGDWGBOMk5YlSquicSWi0tbKeWE=";
   };
 
-  nativeBuildInputs = [
+  pythonRelaxDeps = [
+    "tablib"
+  ];
+
+  build-system = [
     setuptools-scm
   ];
 
-  propagatedBuildInputs = [
+  nativeBuildInputs = [
+    pythonRelaxDepsHook
+  ];
+
+  dependencies = [
     diff-match-patch
     django
     tablib
