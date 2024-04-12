From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.gekko: refactor
Date: Fri, 12 Apr 2024 07:41:14 +0000
Message-ID: <303550.patch.a726656b84a4@nixpkgs.nixlore.dev>
In-Reply-To: <303550@nixpkgs.nixlore.dev>
References: <303550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/303550/commits/a726656b84a4cdd3f8ed986bb92742f013596805
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/gekko/default.nix          | 27 +++++++++++--------
 1 file changed, 16 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/gekko/default.nix b/pkgs/development/python-modules/gekko/default.nix
index 49ea88b90c09..745898f8992d 100644
--- a/pkgs/development/python-modules/gekko/default.nix
+++ b/pkgs/development/python-modules/gekko/default.nix
@@ -1,35 +1,40 @@
-{ fetchPypi
-, lib
+{ lib
 , buildPythonPackage
-, setuptools
+, fetchPypi
 , numpy
-, wheel
-,
+, pythonOlder
+, setuptools
 }:
+
 buildPythonPackage rec {
   pname = "gekko";
   version = "1.1.1";
   pyproject = true;
 
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-xc6NfPCvkEYjUG82QmFqDuu02QNwKfoS6DDpkdaMWJ8=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
-    wheel
   ];
 
-  pythonImportsCheck = [ "gekko" ];
-
-  propagatedBuildInputs = [
+  dependencies = [
     numpy
   ];
 
+  # Module has no tests
+  doCHeck = false;
+
+  pythonImportsCheck = [ "gekko" ];
+
   meta = with lib; {
+    description = "Module for machine learning and optimization";
     homepage = "https://github.com/BYU-PRISM/GEKKO";
-    description = "A Python package for machine learning and optimization";
+    changelog = "https://github.com/BYU-PRISM/GEKKO/releases/tag/v${version}";
     license = licenses.mit;
     maintainers = with maintainers; [ ayes-web ];
   };
