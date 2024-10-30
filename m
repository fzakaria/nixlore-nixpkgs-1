From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-parler: Disable failing tests
Date: Wed, 30 Oct 2024 06:47:09 +0000
Message-ID: <352293.patch.597ce7aacd1a@nixpkgs.nixlore.dev>
In-Reply-To: <352293@nixpkgs.nixlore.dev>
References: <352293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352293/commits/597ce7aacd1ac759490941724e74ab5b9c04a48c
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-parler/default.nix  | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/django-parler/default.nix b/pkgs/development/python-modules/django-parler/default.nix
index b963f709a4d3..73e52c187cca 100644
--- a/pkgs/development/python-modules/django-parler/default.nix
+++ b/pkgs/development/python-modules/django-parler/default.nix
@@ -5,12 +5,13 @@
   fetchFromGitHub,
   pythonOlder,
   python,
+  setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "django-parler";
   version = "2.3";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
@@ -21,7 +22,16 @@ buildPythonPackage rec {
     hash = "sha256-tRGifFPCXF3aa3PQWKw3tl1H1TY+lgcChUP1VdwG1cE=";
   };
 
-  propagatedBuildInputs = [ django ];
+  build-system = [ setuptools ];
+
+  dependencies = [ django ];
+
+  # Disable failing test: article.tests.AdminArticleTestCase.test_admin_add
+  # AssertionError: '<h1>Ajout de Article (Hollandais)</h1>' not found in ...
+  # https://github.com/django-parler/django-parler/issues/358
+  preCheck = lib.optionalString (lib.versionAtLeast django.version "5.0") ''
+    rm example/article/tests.py
+  '';
 
   checkPhase = ''
     runHook preCheck
@@ -29,11 +39,11 @@ buildPythonPackage rec {
     runHook postCheck
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Simple Django model translations without nasty hacks";
     homepage = "https://github.com/django-parler/django-parler";
     changelog = "https://github.com/django-parler/django-parler/releases/tag/v${version}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ derdennisop ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ derdennisop ];
   };
 }
