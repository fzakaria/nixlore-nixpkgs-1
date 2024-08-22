From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.pytest-django: drop xdist again due to too many race conditions
Date: Thu, 22 Aug 2024 16:07:22 +0000
Message-ID: <336569.patch.8d1481b0fcf5@nixpkgs.nixlore.dev>
In-Reply-To: <336569@nixpkgs.nixlore.dev>
References: <336569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336569/commits/8d1481b0fcf561104961f883a2f934c6a9daa99c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytest-django/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-django/default.nix b/pkgs/development/python-modules/pytest-django/default.nix
index 71e6e66c5b5b..19ccaf2a40da 100644
--- a/pkgs/development/python-modules/pytest-django/default.nix
+++ b/pkgs/development/python-modules/pytest-django/default.nix
@@ -7,7 +7,6 @@
   setuptools-scm,
   django-configurations,
   pytest,
-  pytest-xdist,
   pytestCheckHook,
 }:
 buildPythonPackage rec {
@@ -31,7 +30,7 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     django-configurations
-    pytest-xdist
+    # pytest-xdist cannot be added as it causes race conditions in many tests
     pytestCheckHook
   ];
 
