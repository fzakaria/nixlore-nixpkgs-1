From: "P." <d.ol.rod@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.generic: use fetchFromGithub, enable tests
Date: Wed, 24 Jan 2024 15:34:19 +0000
Message-ID: <283526.patch.b3895e30212b@nixpkgs.nixlore.dev>
In-Reply-To: <283526@nixpkgs.nixlore.dev>
References: <283526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/283526/commits/b3895e30212b2b0a8b63545bfb12967d1a81edad
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/generic/default.nix         | 18 ++++++++++++------
 1 file changed, 12 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/generic/default.nix b/pkgs/development/python-modules/generic/default.nix
index 77952b5046b4..fbd8844c6ed4 100644
--- a/pkgs/development/python-modules/generic/default.nix
+++ b/pkgs/development/python-modules/generic/default.nix
@@ -1,21 +1,23 @@
 { lib
 , buildPythonPackage
+, fetchFromGitHub
 , pythonOlder
-, fetchPypi
 , exceptiongroup
 , poetry-core
+, pytestCheckHook
 }:
 
 buildPythonPackage rec {
   pname = "generic";
   version = "1.1.2";
+  pyproject = true;
   disabled = pythonOlder "3.7";
 
-  format = "pyproject";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-NfUvmkUIAdm+UZqmBWh0MZTViLJSkeRonPNSnVd+RbA=";
+  src = fetchFromGitHub {
+    owner = "gaphor";
+    repo = "generic";
+    rev = version;
+    hash = "sha256-w9Vla5S6VYeoI4tAnHbrfu1xKlEpx2wlMD0iD4Ovlgk=";
   };
 
   nativeBuildInputs = [
@@ -26,6 +28,10 @@ buildPythonPackage rec {
     exceptiongroup
   ];
 
+  checkInputs = [
+    pytestCheckHook
+  ];
+
   pythonImportsCheck = [ "generic" ];
 
   meta = with lib; {
