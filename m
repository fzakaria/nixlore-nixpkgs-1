From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.swcgeom: enable tests
Date: Tue, 17 Jun 2025 14:22:25 +0000
Message-ID: <417555.patch.a66b2467a33e@nixpkgs.nixlore.dev>
In-Reply-To: <417555@nixpkgs.nixlore.dev>
References: <417555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/417555/commits/a66b2467a33e2eaa158080581f7dae1a5c22193b
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/swcgeom/default.nix            | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/swcgeom/default.nix b/pkgs/development/python-modules/swcgeom/default.nix
index 7de34846241a..e940ac5e6c49 100644
--- a/pkgs/development/python-modules/swcgeom/default.nix
+++ b/pkgs/development/python-modules/swcgeom/default.nix
@@ -22,7 +22,7 @@
   lmdb,
   requests,
   urllib3,
-  pytest,
+  pytestCheckHook,
 }:
 
 let
@@ -72,14 +72,19 @@ buildPythonPackage {
     ];
   };
 
-  nativeCheckInputs = [
-    pytest
-  ];
-
   pythonImportsCheck = [
     "swcgeom"
   ];
 
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    # make sure import the built version, not the source one
+    rm -r swcgeom
+  '';
+
   meta = {
     description = "Neuron geometry library for swc format";
     homepage = "https://github.com/yzx9/swcgeom";
