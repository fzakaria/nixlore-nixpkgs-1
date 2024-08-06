From: "natsukium" <tomoya.otabi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] python312Packages.tree-sitter-languages: don't propagate versioned tree-sitter
Date: Tue, 06 Aug 2024 15:47:47 +0000
Message-ID: <332747.patch.8eb41be9336c@nixpkgs.nixlore.dev>
In-Reply-To: <332747@nixpkgs.nixlore.dev>
References: <332747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332747/commits/8eb41be9336c289fb0a168b08150a666bad1d707
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python packages must not propagate such versioned packages due to PYTHONPATH conflicts.
---
 .../python-modules/tree-sitter-languages/default.nix     | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/tree-sitter-languages/default.nix b/pkgs/development/python-modules/tree-sitter-languages/default.nix
index c2d6b49915d5..9636b3dc9535 100644
--- a/pkgs/development/python-modules/tree-sitter-languages/default.nix
+++ b/pkgs/development/python-modules/tree-sitter-languages/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   setuptools,
   cython,
-  tree-sitter0_21,
+  tree-sitter,
   pytestCheckHook,
   python,
 }:
@@ -36,10 +36,7 @@ buildPythonPackage rec {
     setuptools
     cython
   ];
-  dependencies = [
-    # https://github.com/grantjenks/py-tree-sitter-languages/issues/67
-    tree-sitter0_21
-  ];
+  dependencies = [ tree-sitter ];
   # Generate languages.so file (build won't fail without this, but tests will).
   preBuild = ''
     ${python.pythonOnBuildForHost.interpreter} build.py
@@ -61,5 +58,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/grantjenks/py-tree-sitter-languages";
     license = licenses.asl20;
     maintainers = with maintainers; [ doronbehar ];
+    # https://github.com/grantjenks/py-tree-sitter-languages/issues/67
+    broken = versionAtLeast tree-sitter.version "0.22";
   };
 }
