From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.catboost: mark as broken
Date: Tue, 11 Feb 2025 07:02:11 +0000
Message-ID: <381085.patch.8d1cad230981@nixpkgs.nixlore.dev>
In-Reply-To: <381085@nixpkgs.nixlore.dev>
References: <381085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381085/commits/8d1cad230981223e308ef72fb8c5d35961b2b5d3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/catboost/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/catboost/default.nix b/pkgs/development/python-modules/catboost/default.nix
index d0fc77b70038..919e206da006 100644
--- a/pkgs/development/python-modules/catboost/default.nix
+++ b/pkgs/development/python-modules/catboost/default.nix
@@ -22,8 +22,8 @@ buildPythonPackage rec {
     pname
     version
     src
-    meta
     ;
+
   pyproject = true;
 
   sourceRoot = "${src.name}/catboost/python-package";
@@ -55,4 +55,10 @@ buildPythonPackage rec {
   doCheck = false;
 
   pythonImportsCheck = [ "catboost" ];
+
+  meta = catboost.meta // {
+    # Incompatible with numpy >= 2.0
+    # https://github.com/catboost/catboost/issues/2671
+    broken = true;
+  };
 }
