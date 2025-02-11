From: =?utf-8?q?Robert_Sch=C3=BCtz?= <github@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "python312Packages.catboost: mark as broken"
Date: Tue, 11 Feb 2025 22:00:57 +0000
Message-ID: <381295.patch.5285d91e2c33@nixpkgs.nixlore.dev>
In-Reply-To: <381295@nixpkgs.nixlore.dev>
References: <381295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381295/commits/5285d91e2c330b41a0f4dab3812744eb1995ab94
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/catboost/default.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/catboost/default.nix b/pkgs/development/python-modules/catboost/default.nix
index 919e206da006..d0fc77b70038 100644
--- a/pkgs/development/python-modules/catboost/default.nix
+++ b/pkgs/development/python-modules/catboost/default.nix
@@ -22,8 +22,8 @@ buildPythonPackage rec {
     pname
     version
     src
+    meta
     ;
-
   pyproject = true;
 
   sourceRoot = "${src.name}/catboost/python-package";
@@ -55,10 +55,4 @@ buildPythonPackage rec {
   doCheck = false;
 
   pythonImportsCheck = [ "catboost" ];
-
-  meta = catboost.meta // {
-    # Incompatible with numpy >= 2.0
-    # https://github.com/catboost/catboost/issues/2671
-    broken = true;
-  };
 }
