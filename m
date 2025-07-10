From: "Tom van Dijk" <18gatenmaker6@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.tree-sitter: 0.24.0 -> 0.24.0-unstable-2025-06-02
Date: Thu, 10 Jul 2025 10:22:24 +0000
Message-ID: <424008.patch.2e433f173c7b@nixpkgs.nixlore.dev>
In-Reply-To: <424008@nixpkgs.nixlore.dev>
References: <424008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/424008/commits/2e433f173c7bfe7ff02b01ad355c7eedb8621eda
X-GitHub-Login: dtomvan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adresses https://github.com/NixOS/nixpkgs/pull/414233#issuecomment-3056281422
---
 .../python-modules/tree-sitter/default.nix    | 30 ++++++++++++-------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/tree-sitter/default.nix b/pkgs/development/python-modules/tree-sitter/default.nix
index 1ca0885a73ac..19f839ffcb61 100644
--- a/pkgs/development/python-modules/tree-sitter/default.nix
+++ b/pkgs/development/python-modules/tree-sitter/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "tree-sitter";
-  version = "0.24.0";
+  version = "0.24.0-unstable-2025-06-02";
   pyproject = true;
 
   disabled = pythonOlder "3.10";
@@ -23,8 +23,8 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "tree-sitter";
     repo = "py-tree-sitter";
-    tag = "v${version}";
-    hash = "sha256-ZDt/8suteaAjGdk71l8eej7jDkkVpVDBIZS63SA8tsU=";
+    rev = "9c78f3b8d10f81b97fbb2181c9333323d6375480";
+    hash = "sha256-jPqTraGrYFXBlci4Zaleyp/NTQhvuI39tYWRckjnV2E=";
     fetchSubmodules = true;
   };
 
@@ -56,11 +56,21 @@ buildPythonPackage rec {
     "test_dot_graphs"
   ];
 
-  meta = {
-    description = "Python bindings to the Tree-sitter parsing library";
-    homepage = "https://github.com/tree-sitter/py-tree-sitter";
-    changelog = "https://github.com/tree-sitter/py-tree-sitter/releases/tag/${src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
+  meta =
+    let
+      # for an -unstable version, we grab the release notes for the last tagged
+      # version it is based upon
+      lastTag = lib.pipe version [
+        lib.splitVersion
+        (lib.take 3)
+        (lib.concatStringsSep ".")
+      ];
+    in
+    {
+      description = "Python bindings to the Tree-sitter parsing library";
+      homepage = "https://github.com/tree-sitter/py-tree-sitter";
+      changelog = "https://github.com/tree-sitter/py-tree-sitter/releases/tag/v${lastTag}";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ fab ];
+    };
 }
