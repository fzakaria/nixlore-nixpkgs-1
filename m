From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.djangorestframework-dataclasses: modernize
Date: Thu, 15 May 2025 07:00:36 +0000
Message-ID: <407268.patch.9745c36f0ea5@nixpkgs.nixlore.dev>
In-Reply-To: <407268@nixpkgs.nixlore.dev>
References: <407268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407268/commits/9745c36f0ea54c4ec1b5e1ae21a20ada03c975b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../djangorestframework-dataclasses/default.nix | 17 +++++++++++------
 1 file changed, 11 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/djangorestframework-dataclasses/default.nix b/pkgs/development/python-modules/djangorestframework-dataclasses/default.nix
index cb40b3b04b20..149993805a6e 100644
--- a/pkgs/development/python-modules/djangorestframework-dataclasses/default.nix
+++ b/pkgs/development/python-modules/djangorestframework-dataclasses/default.nix
@@ -9,7 +9,7 @@
 buildPythonPackage rec {
   pname = "djangorestframework-dataclasses";
   version = "1.4.0";
-  format = "pyproject";
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "oxan";
@@ -18,24 +18,29 @@ buildPythonPackage rec {
     hash = "sha256-nUkR5xTyeBv7ziJ6Mej9TKvMOa5/k+ELBqt4BVam/wk=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   postPatch = ''
     patchShebangs manage.py
   '';
 
-  propagatedBuildInputs = [ djangorestframework ];
+  dependencies = [ djangorestframework ];
 
   checkPhase = ''
+    runHook preCheck
+
     ./manage.py test
+
+    runHook postCheck
   '';
 
   pythonImportsCheck = [ "rest_framework_dataclasses" ];
 
-  meta = with lib; {
-    description = " Dataclasses serializer for Django REST framework";
+  meta = {
+    changelog = "https://github.com/oxan/djangorestframework-dataclasses/blob/${src.tag}/CHANGELOG.rst";
+    description = "Dataclasses serializer for Django REST framework";
     homepage = "https://github.com/oxan/djangorestframework-dataclasses";
-    license = licenses.bsd3;
+    license = lib.licenses.bsd3;
     maintainers = [ ];
   };
 }
