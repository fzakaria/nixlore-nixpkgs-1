From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.stringzilla: 3.10.7 -> 3.11.1
Date: Wed, 11 Dec 2024 23:49:09 +0000
Message-ID: <364394.patch.7e87764c541f@nixpkgs.nixlore.dev>
In-Reply-To: <364394@nixpkgs.nixlore.dev>
References: <364394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364394/commits/7e87764c541ff5f90cbae9f0fd85b80e34934d83
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ashvardanian/stringzilla/compare/refs/tags/v3.10.7...v3.11.1

Changelog: https://github.com/ashvardanian/StringZilla/releases/tag/v3.10.11
           https://github.com/ashvardanian/StringZilla/releases/tag/v3.11.0
           https://github.com/ashvardanian/StringZilla/releases/tag/v3.11.1
---
 .../python-modules/stringzilla/default.nix    | 19 ++-----------------
 1 file changed, 2 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/stringzilla/default.nix b/pkgs/development/python-modules/stringzilla/default.nix
index e806a6cc5895..4b241aa47439 100644
--- a/pkgs/development/python-modules/stringzilla/default.nix
+++ b/pkgs/development/python-modules/stringzilla/default.nix
@@ -1,44 +1,29 @@
 {
   buildPythonPackage,
-  cargo,
   fetchFromGitHub,
   lib,
   numpy,
   pytest-repeat,
   pytestCheckHook,
-  rustPlatform,
-  rustc,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "stringzilla";
-  version = "3.10.7";
+  version = "3.11.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ashvardanian";
     repo = "stringzilla";
     rev = "refs/tags/v${version}";
-    hash = "sha256-36W7/PL8nRty8cHuMoTr73tQ4uvtjkwP9lyzNLCuhv0=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoTarball {
-    inherit src;
-    name = "${pname}-${version}";
-    hash = "sha256-qa03Jd0MMtDwkp2E81MacRMbzD/O7E29BT0tc2OjLiY=";
+    hash = "sha256-8HcX0P/PCaJAV333oSYZJ6xVKwYet/CF8vnEe9/dMo4=";
   };
 
   build-system = [
     setuptools
   ];
 
-  nativeBuildInputs = [
-    cargo
-    rustPlatform.cargoSetupHook
-    rustc
-  ];
-
   pythonImportsCheck = [ "stringzilla" ];
 
   nativeCheckInputs = [
