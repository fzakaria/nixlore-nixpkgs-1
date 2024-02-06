From: "annalee" <150648636+a-n-n-a-l-e-e@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python311Packages.qpsolvers: refactor -- use passthru.optional-dependencies
Date: Tue, 06 Feb 2024 20:22:37 +0000
Message-ID: <286802.patch.0dffcf786084@nixpkgs.nixlore.dev>
In-Reply-To: <286802@nixpkgs.nixlore.dev>
References: <286802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/286802/commits/0dffcf786084bad4b7590fa0068d00597c16ec6e
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qpsolvers/default.nix      | 38 ++++++++++++-------
 1 file changed, 25 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/qpsolvers/default.nix b/pkgs/development/python-modules/qpsolvers/default.nix
index 085c40a4ad18..b7e9d36b4d0c 100644
--- a/pkgs/development/python-modules/qpsolvers/default.nix
+++ b/pkgs/development/python-modules/qpsolvers/default.nix
@@ -4,13 +4,17 @@
 , buildPythonPackage
 , unittestCheckHook
 , flit-core
+
+# required
+, numpy
+, scipy
+
+# solvers
 , daqp
 , ecos
-, numpy
 , osqp
-, scipy
-, scs
 , quadprog
+, scs
 }:
 buildPythonPackage rec {
   pname = "qpsolvers";
@@ -24,28 +28,36 @@ buildPythonPackage rec {
     hash = "sha256-/HLc9dFf9F/6W7ux2Fj2yJuV/xCVeGyO6MblddwIGdM=";
   };
 
-  pythonImportsCheck = [ "qpsolvers" ];
+  nativeBuildInputs = [
+    flit-core
+  ];
 
   propagatedBuildInputs = [
-    daqp
-    ecos
     numpy
-    osqp
     scipy
-    scs
   ];
 
   nativeCheckInputs = [
-    flit-core
-    quadprog
     unittestCheckHook
+  ] ++ passthru.optional-dependencies.solvers;
+
+  pythonImportsCheck = [
+    "qpsolvers"
+  ];
+
+  passthru.optional-dependencies.solvers = [
+    daqp
+    ecos
+    osqp
+    quadprog
+    scs
   ];
 
-  meta = with lib; {
+  meta = {
     changelog = "https://github.com/qpsolvers/qpsolvers/blob/${src.rev}/CHANGELOG.md";
     description = "Quadratic programming solvers in Python with a unified API";
     homepage = "https://github.com/qpsolvers/qpsolvers";
-    license = licenses.lgpl3Plus;
-    maintainers = with maintainers; [ renesat ];
+    license = lib.licenses.lgpl3Plus;
+    maintainers = with lib.maintainers; [ renesat ];
   };
 }
