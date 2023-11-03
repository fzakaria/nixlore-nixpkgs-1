From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python311Packages.flufl-i18n: 4.1.1 -> 5.0.2
Date: Fri, 03 Nov 2023 10:31:29 +0000
Message-ID: <265198.patch.a490d3a9320f@nixpkgs.nixlore.dev>
In-Reply-To: <265198@nixpkgs.nixlore.dev>
References: <265198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/265198/commits/a490d3a9320f799c5330d989f51c636ccc2297de
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://gitlab.com/warsaw/flufl.i18n/-/raw/5.0.2/docs/NEWS.rst
---
 pkgs/development/python-modules/flufl/i18n.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/flufl/i18n.nix b/pkgs/development/python-modules/flufl/i18n.nix
index bd5bcb62fe6c..522ea487e76f 100644
--- a/pkgs/development/python-modules/flufl/i18n.nix
+++ b/pkgs/development/python-modules/flufl/i18n.nix
@@ -3,22 +3,22 @@
 , fetchPypi
 , pythonOlder
 , atpublic
-, pdm-pep517
+, pdm-backend
 , pytestCheckHook
 , sybil
 }:
 
 buildPythonPackage rec {
   pname = "flufl-i18n";
-  version = "4.1.1";
+  version = "5.0.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
+  disabled = pythonOlder "3.8";
 
   src = fetchPypi {
-    pname = "flufl.i18n";
+    pname = "flufl_i18n";
     inherit version;
-    hash = "sha256-wKz6aggkJ9YBJ+o75XjC4Ddnn+Zi9hlYDnliwTc7DNs=";
+    hash = "sha256-ct6grvDeTIGJ1YuV9y/eFIilVZ/Z2RyoLKgko3CduG4=";
   };
 
   postPatch = ''
@@ -26,7 +26,7 @@ buildPythonPackage rec {
       --replace "--cov=flufl --cov-report=term --cov-report=xml" ""
   '';
 
-  nativeBuildInputs = [ pdm-pep517 ];
+  nativeBuildInputs = [ pdm-backend ];
 
   propagatedBuildInputs = [ atpublic ];
 
