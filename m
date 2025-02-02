From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python312Packages.django-localflavor: refactor
Date: Sun, 02 Feb 2025 01:31:16 +0000
Message-ID: <378701.patch.2a6f860d88f0@nixpkgs.nixlore.dev>
In-Reply-To: <378701@nixpkgs.nixlore.dev>
References: <378701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378701/commits/2a6f860d88f085f4891a319d1a4f81549a3d1c5b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-localflavor/default.nix            | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/django-localflavor/default.nix b/pkgs/development/python-modules/django-localflavor/default.nix
index 0ccadac6705d..7576c4e83eef 100644
--- a/pkgs/development/python-modules/django-localflavor/default.nix
+++ b/pkgs/development/python-modules/django-localflavor/default.nix
@@ -3,10 +3,11 @@
   buildPythonPackage,
   fetchFromGitHub,
 
-  # bring your own
-  django,
+  # build-system
+  setuptools,
 
-  # propagates
+  # dependencies
+  django,
   python-stdnum,
 
   # tests
@@ -17,7 +18,7 @@
 buildPythonPackage rec {
   pname = "django-localflavor";
   version = "4.0";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "django";
@@ -26,9 +27,12 @@ buildPythonPackage rec {
     hash = "sha256-UWp3ei1VlEsEfjbJIE+MpffSzYF4X1HEQw+z+5kZoP0=";
   };
 
-  buildInputs = [ django ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [ python-stdnum ];
+  dependencies = [
+    django
+    python-stdnum
+  ];
 
   pythonImportsCheck = [
     # samples
@@ -41,12 +45,12 @@ buildPythonPackage rec {
     "localflavor.za"
   ];
 
-  checkInputs = [
+  nativeCheckInputs = [
     pytest-django
     pytestCheckHook
   ];
 
-  DJANGO_SETTINGS_MODULE = "tests.settings";
+  env.DJANGO_SETTINGS_MODULE = "tests.settings";
 
   meta = with lib; {
     description = "Country-specific Django helpers";
