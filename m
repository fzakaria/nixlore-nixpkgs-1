From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.django-cms: use djangocms-text in tests
Date: Fri, 11 Dec 2026 15:09:04 +0000
Message-ID: <600849.patch.58b7c6cfb49a@nixpkgs.nixlore.dev>
In-Reply-To: <600849@nixpkgs.nixlore.dev>
References: <600849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600849/commits/58b7c6cfb49a8a9cbe645db18c7317b6498c51fa
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: OpenCode with SubQ Savant 1.4
---
 pkgs/development/python-modules/django-cms/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-cms/default.nix b/pkgs/development/python-modules/django-cms/default.nix
index 92f979406655..63a6f9f10bdd 100644
--- a/pkgs/development/python-modules/django-cms/default.nix
+++ b/pkgs/development/python-modules/django-cms/default.nix
@@ -11,7 +11,7 @@
   djangocms-admin-style,
   python,
   dj-database-url,
-  djangocms-text-ckeditor,
+  djangocms-text,
   fetchpatch,
   django-cms,
   gettext,
@@ -58,7 +58,7 @@ buildPythonPackage rec {
 
   checkInputs = [
     dj-database-url
-    djangocms-text-ckeditor
+    djangocms-text
     iptools
   ];
 
@@ -73,7 +73,7 @@ buildPythonPackage rec {
     runHook postCheck
   '';
 
-  # Tests depend on djangocms-text-ckeditor and djangocms-admin-style,
+  # Tests depend on djangocms-text and djangocms-admin-style,
   # which depends on this package.
   # To avoid infinite recursion, we only enable tests when building passthru.tests.
   doCheck = false;
