From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python312Packages.pycollada: modernize
Date: Tue, 25 Feb 2025 17:55:19 +0000
Message-ID: <385071.patch.812c98d4191f@nixpkgs.nixlore.dev>
In-Reply-To: <385071@nixpkgs.nixlore.dev>
References: <385071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/385071/commits/812c98d4191ffbe4f7cac3ac443cc89d900d6c64
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycollada/default.nix            | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycollada/default.nix b/pkgs/development/python-modules/pycollada/default.nix
index a57f37ff2622..f7e174c78df2 100644
--- a/pkgs/development/python-modules/pycollada/default.nix
+++ b/pkgs/development/python-modules/pycollada/default.nix
@@ -2,6 +2,7 @@
   lib,
   fetchPypi,
   buildPythonPackage,
+  setuptools,
   numpy,
   python-dateutil,
 }:
@@ -9,14 +10,18 @@
 buildPythonPackage rec {
   pname = "pycollada";
   version = "0.9";
-  format = "setuptools";
+  pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
     hash = "sha256-gk9ugJ5RDWSbWYSm6o5hTOXPJwyB6rb76q8K5x3mpq8=";
   };
 
-  propagatedBuildInputs = [
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
     numpy
     python-dateutil
   ];
@@ -25,6 +30,10 @@ buildPythonPackage rec {
   # (upstream packaging issue)
   doCheck = false;
 
+  pythonImportsCheck = [
+    "collada"
+  ];
+
   meta = with lib; {
     description = "Python library for reading and writing collada documents";
     homepage = "http://pycollada.github.io/";
