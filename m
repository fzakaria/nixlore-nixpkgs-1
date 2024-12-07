From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] python312Packages.django-q: use build-system/dependencies, correct used build-system
Date: Sat, 07 Dec 2024 23:48:28 +0000
Message-ID: <362977.patch.2d846e8b05d9@nixpkgs.nixlore.dev>
In-Reply-To: <362977@nixpkgs.nixlore.dev>
References: <362977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362977/commits/2d846e8b05d94a0ffb6fc259df3136b6f222c672
X-GitHub-Login: nikolaizombie1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/django-q/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-q/default.nix b/pkgs/development/python-modules/django-q/default.nix
index 0cc7ea246e8c..51670368c577 100644
--- a/pkgs/development/python-modules/django-q/default.nix
+++ b/pkgs/development/python-modules/django-q/default.nix
@@ -17,7 +17,6 @@
   pytestCheckHook,
   pythonOlder,
   redis,
-  setuptools,
 }:
 
 buildPythonPackage rec {
@@ -38,12 +37,11 @@ buildPythonPackage rec {
   # analog to https://github.com/NixOS/nixpkgs/pull/171200
   patches = [ ./pep-621.patch ];
 
-  nativeBuildInputs = [
+  build-system = [
     poetry-core
-    setuptools
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     django-picklefield
     arrow
     blessed
