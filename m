From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pymodes: 2.11 -> 2.19
Date: Wed, 27 Nov 2024 09:41:13 +0000
Message-ID: <359536.patch.261ec4e6d99e@nixpkgs.nixlore.dev>
In-Reply-To: <359536@nixpkgs.nixlore.dev>
References: <359536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359536/commits/261ec4e6d99eed3a856a0d78267b13cf50c5b5e7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/junzis/pyModeS/releases/tag/v2.19
---
 .../python-modules/pymodes/default.nix        | 46 ++++++++++++-------
 1 file changed, 30 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/pymodes/default.nix b/pkgs/development/python-modules/pymodes/default.nix
index 09a86acda2fe..3cc7a9ac8690 100644
--- a/pkgs/development/python-modules/pymodes/default.nix
+++ b/pkgs/development/python-modules/pymodes/default.nix
@@ -1,35 +1,49 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, buildPythonPackage
-, pythonOlder
-, pytest
-, numpy
-, pyzmq }:
+{
+  lib,
+  buildPythonPackage,
+  cython,
+  fetchFromGitHub,
+  hatchling,
+  numpy,
+  pytestCheckHook,
+  pythonOlder,
+  pyzmq,
+  setuptools,
+}:
 
 buildPythonPackage rec {
   pname = "pymodes";
-  version = "2.11";
+  version = "2.19";
+  pyproject = true;
+
+  disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "junzis";
     repo = "pyModeS";
-    rev = "b36540e2a17c49bf36bc824bc1e4488306d1a1a0";
-    sha256 = "1j8brmiz0pqiv9zy2fxg1w65n9pzfnbag54mqkg5yrvz25b93nba";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-rVxqtT/sBFQM2Y+GPR2Tc5J2skavvjxwPB7paDBqYRQ=";
   };
 
-  format = "setuptools";
+  build-system = [
+    cython
+    hatchling
+    setuptools
+  ];
 
-  disabled = pythonOlder "3.7";
+  dependencies = [
+    numpy
+    pyzmq
+  ];
 
-  propagatedBuildInputs = [ numpy pyzmq ];
+  nativeCheckInputs = [ pytestCheckHook ];
 
-  checkInputs = [ pytest ];
-  checkPhase = "pytest";
+  pythonImportsCheck = [ "pyModeS" ];
 
   meta = with lib; {
     description = "Python Mode-S and ADS-B Decoder";
     homepage = "https://github.com/junzis/pyModeS";
+    changelog = "https://github.com/junzis/pyModeS/releases/tag/v${version}";
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [ snicket2100 ];
   };
