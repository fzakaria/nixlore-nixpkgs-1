From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python312Packages.yapf: refactor
Date: Tue, 21 May 2024 19:17:10 +0000
Message-ID: <313463.patch.d05a5490d85a@nixpkgs.nixlore.dev>
In-Reply-To: <313463@nixpkgs.nixlore.dev>
References: <313463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/313463/commits/d05a5490d85a0e43df1d4aebc1bfa9a573cb5c07
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yapf/default.nix | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/yapf/default.nix b/pkgs/development/python-modules/yapf/default.nix
index 01b84b2f3dc2..99ae032a2861 100644
--- a/pkgs/development/python-modules/yapf/default.nix
+++ b/pkgs/development/python-modules/yapf/default.nix
@@ -1,16 +1,11 @@
 { lib
 , buildPythonPackage
 , fetchPypi
-
-# build-system
 , setuptools
-
-# dependencies
 , importlib-metadata
 , platformdirs
 , tomli
-
-# tests
+, pythonOlder
 , pytestCheckHook
 }:
 
@@ -19,24 +14,23 @@ buildPythonPackage rec {
   version = "0.40.2";
   pyproject = true;
 
+  disabled = pythonOlder "3.7";
+
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-TauKXtcTTibVfBZHx0g6+z8TaHi1eQYreGyboWuUY3s=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
   ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     importlib-metadata
     platformdirs
     tomli
   ];
 
-  # nose is unavailable on pypy
-  #doCheck = !isPyPy;
-
   nativeCheckInputs = [
     pytestCheckHook
   ];
