From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] django-simple-history: refactor
Date: Sat, 14 Sep 2024 11:19:37 +0000
Message-ID: <341806.patch.f58ca7ca7b5e@nixpkgs.nixlore.dev>
In-Reply-To: <341806@nixpkgs.nixlore.dev>
References: <341806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341806/commits/f58ca7ca7b5ecbe4126e52fc469f6b7f80a176ca
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fix build (https://hydra.nixos.org/build/271981979)
---
 .../python-modules/django-simple-history/default.nix      | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/django-simple-history/default.nix b/pkgs/development/python-modules/django-simple-history/default.nix
index 0179760be698..45e1854de8d9 100644
--- a/pkgs/development/python-modules/django-simple-history/default.nix
+++ b/pkgs/development/python-modules/django-simple-history/default.nix
@@ -13,7 +13,7 @@
 buildPythonPackage rec {
   pname = "django-simple-history";
   version = "3.7.0";
-  format = "setuptools";
+  pyproject = true;
 
   disabled = pythonOlder "3.8";
 
@@ -24,13 +24,13 @@ buildPythonPackage rec {
     hash = "sha256-bPdMdtiEDRvRD00ZBwUQkeCDKCx2SW65+FsbuMwVdK0=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     hatch-fancy-pypi-readme
     hatchling
     hatch-vcs
   ];
 
-  propagatedBuildInputs = [ django ];
+  dependencies = [ django ];
 
   checkPhase = ''
     runHook preCheck
@@ -41,7 +41,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "simple_history" ];
 
   meta = with lib; {
-    description = "django-simple-history stores Django model state on every create/update/delete";
+    description = "Module to store Django model state on every create/update/delete";
     homepage = "https://github.com/jazzband/django-simple-history/";
     changelog = "https://github.com/jazzband/django-simple-history/releases/tag/${version}";
     license = licenses.bsd3;
