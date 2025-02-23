From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.dm-tree: ensure that tree._tree can be imported
Date: Sun, 23 Feb 2025 10:40:15 +0000
Message-ID: <384477.patch.d5ff2517e28e@nixpkgs.nixlore.dev>
In-Reply-To: <384477@nixpkgs.nixlore.dev>
References: <384477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384477/commits/d5ff2517e28e66513f638375ada4352e6155f327
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dm-tree/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/dm-tree/default.nix b/pkgs/development/python-modules/dm-tree/default.nix
index 8192377125f5..bfcfd6cfb7cf 100644
--- a/pkgs/development/python-modules/dm-tree/default.nix
+++ b/pkgs/development/python-modules/dm-tree/default.nix
@@ -65,7 +65,10 @@ buildPythonPackage rec {
     wrapt
   ];
 
-  pythonImportsCheck = [ "tree" ];
+  pythonImportsCheck = [
+    "tree"
+    "tree._tree"
+  ];
 
   meta = {
     description = "Tree is a library for working with nested data structures";
