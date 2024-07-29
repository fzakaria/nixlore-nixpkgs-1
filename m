From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.neo: drop nose dependency
Date: Mon, 29 Jul 2024 15:33:27 +0000
Message-ID: <330882.patch.3dea5add9d5c@nixpkgs.nixlore.dev>
In-Reply-To: <330882@nixpkgs.nixlore.dev>
References: <330882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330882/commits/3dea5add9d5ccfe645435492cb66799015a1f56a
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/neo/default.nix | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/neo/default.nix b/pkgs/development/python-modules/neo/default.nix
index b74e8c3a4df1..725aa1f5d99a 100644
--- a/pkgs/development/python-modules/neo/default.nix
+++ b/pkgs/development/python-modules/neo/default.nix
@@ -2,12 +2,14 @@
   lib,
   buildPythonPackage,
   fetchPypi,
-  nose,
   numpy,
   packaging,
   quantities,
   pythonOlder,
   setuptools,
+  pytestCheckHook,
+  pillow,
+  which,
 }:
 
 buildPythonPackage rec {
@@ -30,11 +32,16 @@ buildPythonPackage rec {
     quantities
   ];
 
-  nativeCheckInputs = [ nose ];
+  nativeCheckInputs = [
+    pytestCheckHook
+    pillow
+    which
+  ];
 
-  checkPhase = ''
-    nosetests --exclude=iotest
-  '';
+  disabledTestPaths = [
+    # Requires network and export HOME dir
+    "neo/test/rawiotest/test_maxwellrawio.py"
+  ];
 
   pythonImportsCheck = [ "neo" ];
 
