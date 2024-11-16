From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.eve: 2.1.0 -> 2.2.0
Date: Sat, 16 Nov 2024 11:22:22 +0000
Message-ID: <356443.patch.d5ef44e3bcd8@nixpkgs.nixlore.dev>
In-Reply-To: <356443@nixpkgs.nixlore.dev>
References: <356443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356443/commits/d5ef44e3bcd84c9f2b47397d359fe5384a776b2a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyeve/eve/compare/refs/tags/v2.1.0...v2.2.0

Changelog: https://github.com/pyeve/eve/blob/v2.2.0/CHANGES.rst
---
 .../python-modules/eve/default.nix            | 39 +++++++++----------
 1 file changed, 19 insertions(+), 20 deletions(-)

diff --git a/pkgs/development/python-modules/eve/default.nix b/pkgs/development/python-modules/eve/default.nix
index ef664651a542..0e25f3a12115 100644
--- a/pkgs/development/python-modules/eve/default.nix
+++ b/pkgs/development/python-modules/eve/default.nix
@@ -1,28 +1,33 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
-  pythonOlder,
-  flask,
+  cerberus,
   events,
+  fetchFromGitHub,
+  flask,
   pymongo,
-  simplejson,
-  cerberus,
+  pythonOlder,
   setuptools,
+  simplejson,
 }:
 
 buildPythonPackage rec {
   pname = "eve";
-  version = "2.1.0";
-  format = "setuptools";
+  version = "2.2.0";
+  pyproject = true;
 
-  src = fetchPypi {
-    inherit version;
-    pname = "Eve";
-    hash = "sha256-NobIzu+7+NI7M4NRQKjrhye3v6YGMeGnbDRB39b3Dy8=";
+  disabled = pythonOlder "3.7";
+
+  src = fetchFromGitHub {
+    owner = "pyeve";
+    repo = "eve";
+    rev = "refs/tags/v${version}";
+    hash = "sha256-BLDuJLAN6ieaD7vBPV6AwlpPqbAyb+LzEp9AfCHveSY=";
   };
 
-  disabled = pythonOlder "3.7";
+  pythonRelaxDeps = [ "events" ];
+
+  build-system = [ setuptools ];
 
   propagatedBuildInputs = [
     cerberus
@@ -30,22 +35,16 @@ buildPythonPackage rec {
     flask
     pymongo
     simplejson
-    setuptools
   ];
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace "events>=0.3,<0.4" "events>=0.3"
-  '';
-
   pythonImportsCheck = [ "eve" ];
 
-  # tests call a running mongodb instance
+  # Tests call a running mongodb instance
   doCheck = false;
 
   meta = with lib; {
-    homepage = "https://python-eve.org/";
     description = "Open source Python REST API framework designed for human beings";
+    homepage = "https://python-eve.org/";
     changelog = "https://github.com/pyeve/eve/blob/v${version}/CHANGES.rst";
     license = licenses.bsd3;
     maintainers = [ ];
