From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.crontab: 0.23.0 -> 3.2.0
Date: Sat, 30 Nov 2024 13:12:22 +0000
Message-ID: <360418.patch.32106323977a@nixpkgs.nixlore.dev>
In-Reply-To: <360418@nixpkgs.nixlore.dev>
References: <360418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/360418/commits/32106323977af86e7cea8b2d3eaa41ab77a41e8d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/doctormo/python-crontab/-/tags/v3.2.0
---
 .../python-modules/crontab/default.nix         | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/crontab/default.nix b/pkgs/development/python-modules/crontab/default.nix
index 7bb780ab0157..31cbafc2c8a4 100644
--- a/pkgs/development/python-modules/crontab/default.nix
+++ b/pkgs/development/python-modules/crontab/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchFromGitHub,
+  fetchFromGitLab,
   pytestCheckHook,
   pythonOlder,
   python-dateutil,
@@ -11,19 +11,19 @@
 
 buildPythonPackage rec {
   pname = "crontab";
-  version = "0.23.0";
+  version = "3.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
 
-  src = fetchFromGitHub {
-    owner = "josiahcarlson";
-    repo = "parse-crontab";
-    rev = "refs/tags/${version}";
-    hash = "sha256-8vMkgBU1jIluo9+hAvk2KNM+Wn0+PvJqFNwX+JLXD+w=";
+  src = fetchFromGitLab {
+    owner = "doctormo";
+    repo = "python-crontab";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-OZalqh/A4pBM1Hat4t76Odk2cTmKLwaHGY7pndgIgss=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
   nativeCheckInputs = [
     pytestCheckHook
@@ -35,7 +35,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Parse and use crontab schedules in Python";
-    homepage = "https://github.com/josiahcarlson/parse-crontab";
+    homepage = "https://gitlab.com/doctormo/python-crontab/";
     license = licenses.lgpl21Only;
     maintainers = with maintainers; [ fab ];
   };
