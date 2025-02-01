From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] python312Packages.django-health-check: refactor
Date: Sat, 01 Feb 2025 08:22:29 +0000
Message-ID: <378470.patch.55532f0e1b87@nixpkgs.nixlore.dev>
In-Reply-To: <378470@nixpkgs.nixlore.dev>
References: <378470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/378470/commits/55532f0e1b8792d09004ab05bf6273f1f3081c41
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-health-check/default.nix           | 39 ++++++++-----------
 1 file changed, 16 insertions(+), 23 deletions(-)

diff --git a/pkgs/development/python-modules/django-health-check/default.nix b/pkgs/development/python-modules/django-health-check/default.nix
index f4850f361aa8..17d187a6a6cb 100644
--- a/pkgs/development/python-modules/django-health-check/default.nix
+++ b/pkgs/development/python-modules/django-health-check/default.nix
@@ -1,45 +1,46 @@
 {
   lib,
-  fetchFromGitHub,
+  boto3,
   buildPythonPackage,
-  sphinx,
-  setuptools-scm,
-  django,
-  redis,
   celery,
-  boto3,
   django-storages,
+  django,
+  fetchFromGitHub,
+  gitMinimal,
+  mock,
+  pytest-cov-stub,
   pytest-django,
   pytestCheckHook,
-  mock,
-  gitMinimal,
+  redis,
+  setuptools-scm,
+  sphinx,
 }:
 
 buildPythonPackage rec {
   pname = "django-health-check";
   version = "3.18.3";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "KristianOellegaard";
-    repo = pname;
+    repo = "django-health-check";
     tag = version;
     hash = "sha256-+6+YxB/x4JdKUCwxxe+YIc+r1YAzngFUHiS6atupWM8=";
   };
 
+  build-system = [ setuptools-scm ];
+
   buildInputs = [
     sphinx
     django
   ];
 
-  nativeBuildInputs = [
-    setuptools-scm
-    gitMinimal
-  ];
+  nativeBuildInputs = [ gitMinimal ];
 
   nativeCheckInputs = [
     boto3
     django-storages
+    pytest-cov-stub
     pytest-django
     pytestCheckHook
     mock
@@ -52,20 +53,12 @@ buildPythonPackage rec {
     "test_command_with_non_existence_subset"
   ];
 
-  postPatch = ''
-    # We don't want to generate coverage
-    substituteInPlace setup.cfg \
-      --replace "pytest-runner" "" \
-      --replace "--cov=health_check" "" \
-      --replace "--cov-report=term" "" \
-      --replace "--cov-report=xml" ""
-  '';
-
   pythonImportsCheck = [ "health_check" ];
 
   meta = with lib; {
     description = "Pluggable app that runs a full check on the deployment";
     homepage = "https://github.com/KristianOellegaard/django-health-check";
+    changelog = "https://github.com/revsys/django-health-check/releases/tag/${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ onny ];
   };
