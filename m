From: "Martin Weinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python311Packages.markupsafe: 2.1.3 -> 2.1.5"
Date: Sat, 03 Feb 2024 14:41:41 +0000
Message-ID: <286070.patch.eb7b64e12232@nixpkgs.nixlore.dev>
In-Reply-To: <286070@nixpkgs.nixlore.dev>
References: <286070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286070/commits/eb7b64e12232e7480d38cd2386c660ce62d1d4f6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/markupsafe/default.nix     | 38 +++----------------
 1 file changed, 6 insertions(+), 32 deletions(-)

diff --git a/pkgs/development/python-modules/markupsafe/default.nix b/pkgs/development/python-modules/markupsafe/default.nix
index 17f8ce118e5b..e63af344a3a0 100644
--- a/pkgs/development/python-modules/markupsafe/default.nix
+++ b/pkgs/development/python-modules/markupsafe/default.nix
@@ -1,54 +1,28 @@
 { lib
 , buildPythonPackage
-, fetchPypi
 , pythonOlder
-
-# build-system
-, setuptools
-
-# tests
+, fetchPypi
 , pytestCheckHook
-
-# reverse dependencies
-, jinja2
-, mkdocs
-, quart
-, werkzeug
 }:
 
 buildPythonPackage rec {
   pname = "markupsafe";
-  version = "2.1.5";
-  pyproject = true;
+  version = "2.1.3";
+  format = "setuptools";
 
-  disabled = pythonOlder "3.8";
+  disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     pname = "MarkupSafe";
     inherit version;
-    hash = "sha256-0oPTeokLpMGuc/+t+ARkNcdue8Ike7tjwAvRpwnGVEs=";
+    hash = "sha256-r1mO0y1q6G8bdHuCeDlYsaSrj2F7Bv5oeVx/Amq73K0=";
   };
 
-  nativeBuildInputs = [
-    setuptools
-  ];
-
   nativeCheckInputs = [
     pytestCheckHook
   ];
 
-  pythonImportsCheck = [
-    "markupsafe"
-  ];
-
-  passthru.tests = {
-    inherit
-      jinja2
-      mkdocs
-      quart
-      werkzeug
-    ;
-  };
+  pythonImportsCheck = [ "markupsafe" ];
 
   meta = with lib; {
     changelog = "https://markupsafe.palletsprojects.com/en/${versions.majorMinor version}.x/changes/#version-${replaceStrings [ "." ] [ "-" ] version}";
