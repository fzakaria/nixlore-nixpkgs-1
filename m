From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.simplesat: modernize
Date: Fri, 06 Sep 2024 02:42:28 +0000
Message-ID: <339957.patch.4ff98df73fca@nixpkgs.nixlore.dev>
In-Reply-To: <339957@nixpkgs.nixlore.dev>
References: <339957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339957/commits/4ff98df73fcab54c637e76d2e0149f65939bcf4c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/simplesat/default.nix      | 32 +++++++++++++------
 1 file changed, 22 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/simplesat/default.nix b/pkgs/development/python-modules/simplesat/default.nix
index 804ba76255a6..3f81b311c811 100644
--- a/pkgs/development/python-modules/simplesat/default.nix
+++ b/pkgs/development/python-modules/simplesat/default.nix
@@ -4,14 +4,16 @@
   writeText,
   lib,
   attrs,
-  six,
+  mock,
   okonomiyaki,
+  pytestCheckHook,
+  pyyaml,
+  setuptools,
+  six,
 }:
 
 let
   version = "0.9.0";
-  format = "setuptools";
-
   versionFile = writeText "simplesat_ver" ''
     version = '${version}'
     full_version = '${version}'
@@ -24,12 +26,7 @@ in
 buildPythonPackage rec {
   pname = "simplesat";
   inherit version;
-
-  propagatedBuildInputs = [
-    attrs
-    six
-    okonomiyaki
-  ];
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "enthought";
@@ -41,10 +38,25 @@ buildPythonPackage rec {
   preConfigure = ''
     cp ${versionFile} simplesat/_version.py
   '';
-  dontUseSetuptoolsCheck = true;
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    attrs
+    okonomiyaki
+    six
+  ];
 
   pythonImportsCheck = [ "simplesat" ];
 
+  nativeCheckInputs = [
+    mock
+    pytestCheckHook
+    pyyaml
+  ];
+
+  pytestFlagsArray = [ "simplesat/tests" ];
+
   meta = with lib; {
     homepage = "https://github.com/enthought/sat-solver";
     description = "Prototype for SAT-based dependency handling";
