From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.nbmake: disable parallelism for tests
Date: Wed, 01 Jan 2025 13:07:35 +0000
Message-ID: <369950.patch.f41c1a5d3d16@nixpkgs.nixlore.dev>
In-Reply-To: <369950@nixpkgs.nixlore.dev>
References: <369950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369950/commits/f41c1a5d3d166515076b0bd1267530017f8707eb
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbmake/default.nix | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/nbmake/default.nix b/pkgs/development/python-modules/nbmake/default.nix
index 42cd4fec4c5a..f6780ba38981 100644
--- a/pkgs/development/python-modules/nbmake/default.nix
+++ b/pkgs/development/python-modules/nbmake/default.nix
@@ -13,7 +13,6 @@
   pygments,
 
   # tests
-  pytest-xdist,
   pytestCheckHook,
   typing-extensions,
 }:
@@ -45,12 +44,7 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "nbmake" ];
 
-  # tests are prone to race conditions under high parallelism
-  # https://github.com/treebeardtech/nbmake/issues/129
-  pytestFlagsArray = [ "--maxprocesses=4" ];
-
   nativeCheckInputs = [
-    pytest-xdist
     pytestCheckHook
     typing-extensions
   ];
@@ -59,6 +53,13 @@ buildPythonPackage rec {
     export HOME=$(mktemp -d)
   '';
 
+  disabledTests = [
+    # depends on pytest-xdist that is not added, as
+    # tests are prone to race conditions under parallelism, they sometimes hang indefinitely
+    # https://github.com/treebeardtech/nbmake/issues/129
+    "test_when_parallel_passing_nbs_then_ok"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
   meta = {
