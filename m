From: =?utf-8?q?Robert_Sch=C3=BCtz?= <mail@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python312Packages.sphinx: add breathe to passthru.tests
Date: Fri, 02 Aug 2024 11:58:10 +0000
Message-ID: <331753.patch.32e8944cd919@nixpkgs.nixlore.dev>
In-Reply-To: <331753@nixpkgs.nixlore.dev>
References: <331753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331753/commits/32e8944cd91965ab204b91007441ec9e4c2757b0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index 8a77c74e8c4b..ab76d6363735 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -36,6 +36,9 @@
   html5lib,
   pytestCheckHook,
   pytest-xdist,
+
+  # reverse dependencies to test
+  breathe,
 }:
 
 buildPythonPackage rec {
@@ -143,6 +146,10 @@ buildPythonPackage rec {
       "test_partialfunction"
     ];
 
+  passthru.tests = {
+    inherit breathe;
+  };
+
   meta = {
     description = "Python documentation generator";
     longDescription = ''
