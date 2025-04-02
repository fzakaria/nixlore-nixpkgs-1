From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vectorcode: add enableLsp toggle (defaults to true)
Date: Wed, 02 Apr 2025 13:28:33 +0000
Message-ID: <395487.patch.a8e2aa357113@nixpkgs.nixlore.dev>
In-Reply-To: <395487@nixpkgs.nixlore.dev>
References: <395487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395487/commits/a8e2aa357113393de338e9ecc5039b7f364acf31
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vectorcode/package.nix | 33 +++++++++++++++-----------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ve/vectorcode/package.nix b/pkgs/by-name/ve/vectorcode/package.nix
index 018214f14b05..1a3636d3e707 100644
--- a/pkgs/by-name/ve/vectorcode/package.nix
+++ b/pkgs/by-name/ve/vectorcode/package.nix
@@ -3,6 +3,8 @@
   python3Packages,
   fetchFromGitHub,
   versionCheckHook,
+
+  lspSupport ? true,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -21,20 +23,23 @@ python3Packages.buildPythonApplication rec {
     pdm-backend
   ];
 
-  dependencies = with python3Packages; [
-    chromadb
-    httpx
-    numpy
-    pathspec
-    psutil
-    pygments
-    sentence-transformers
-    shtab
-    tabulate
-    transformers
-    tree-sitter
-    tree-sitter-language-pack
-  ];
+  dependencies =
+    with python3Packages;
+    [
+      chromadb
+      httpx
+      numpy
+      pathspec
+      psutil
+      pygments
+      sentence-transformers
+      shtab
+      tabulate
+      transformers
+      tree-sitter
+      tree-sitter-language-pack
+    ]
+    ++ lib.optionals lspSupport optional-dependencies.lsp;
 
   optional-dependencies = with python3Packages; {
     intel = [
