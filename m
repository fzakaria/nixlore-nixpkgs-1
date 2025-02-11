From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.catboost: mark broken with NumPy v2
Date: Tue, 11 Feb 2025 04:05:45 +0000
Message-ID: <381056.patch.221ab6a1ccda@nixpkgs.nixlore.dev>
In-Reply-To: <381056@nixpkgs.nixlore.dev>
References: <381056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381056/commits/221ab6a1ccda1743116656c0203c2a1e02db144d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/catboost/default.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/catboost/default.nix b/pkgs/development/python-modules/catboost/default.nix
index d0fc77b70038..5bb4e58d151e 100644
--- a/pkgs/development/python-modules/catboost/default.nix
+++ b/pkgs/development/python-modules/catboost/default.nix
@@ -22,7 +22,6 @@ buildPythonPackage rec {
     pname
     version
     src
-    meta
     ;
   pyproject = true;
 
@@ -55,4 +54,9 @@ buildPythonPackage rec {
   doCheck = false;
 
   pythonImportsCheck = [ "catboost" ];
+
+  meta = catboost.meta // {
+    # https://github.com/catboost/catboost/issues/2671
+    broken = lib.versionAtLeast numpy.version "2";
+  };
 }
