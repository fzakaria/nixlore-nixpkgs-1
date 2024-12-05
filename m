From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.check-manifest: 0.49 -> 0.50
Date: Thu, 05 Dec 2024 19:46:08 +0000
Message-ID: <362183.patch.440ec8bb8146@nixpkgs.nixlore.dev>
In-Reply-To: <362183@nixpkgs.nixlore.dev>
References: <362183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362183/commits/440ec8bb8146b8c6fce030fa5f6d2e1fd7c56295
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/mgedmin/check-manifest/blob/0.50/CHANGES.rst
---
 .../python-modules/check-manifest/default.nix | 20 +++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/check-manifest/default.nix b/pkgs/development/python-modules/check-manifest/default.nix
index a14a4ecd8ba1..f06bbda41389 100644
--- a/pkgs/development/python-modules/check-manifest/default.nix
+++ b/pkgs/development/python-modules/check-manifest/default.nix
@@ -3,7 +3,7 @@
   breezy,
   build,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   git,
   pep517,
   pytestCheckHook,
@@ -14,17 +14,21 @@
 
 buildPythonPackage rec {
   pname = "check-manifest";
-  version = "0.49";
-  format = "setuptools";
+  version = "0.50";
+  pyproject = true;
 
   disabled = pythonOlder "3.7";
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-ZKZARFVCzyJpGWV8e3jQLZwcpbHCXX5m4OH/MlBg9BY=";
+  src = fetchFromGitHub {
+    owner = "mgedmin";
+    repo = "check-manifest";
+    rev = "refs/tags/${version}";
+    hash = "sha256-wZ0mx2b3QkwTOPMLQ03SFVwnbsVO5RezOSX50ZOYvw8=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [ setuptools ];
+
+  dependencies = [
     build
     pep517
     setuptools
@@ -46,10 +50,10 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Check MANIFEST.in in a Python source package for completeness";
-    mainProgram = "check-manifest";
     homepage = "https://github.com/mgedmin/check-manifest";
     changelog = "https://github.com/mgedmin/check-manifest/blob/${version}/CHANGES.rst";
     license = licenses.mit;
     maintainers = with maintainers; [ lewo ];
+    mainProgram = "check-manifest";
   };
 }
