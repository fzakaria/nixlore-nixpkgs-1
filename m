From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python312Packages.tree-sitter: patch segfaulting code, enable tests
Date: Tue, 28 Jan 2025 10:44:46 +0000
Message-ID: <377525.patch.c31e83ecd21c@nixpkgs.nixlore.dev>
In-Reply-To: <377525@nixpkgs.nixlore.dev>
References: <377525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/377525/commits/c31e83ecd21c4b78f3f09ad3bef91ebab808e512
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tree-sitter/default.nix         | 14 ++++++++------
 .../python-modules/tree-sitter/segfault-patch.diff | 13 +++++++++++++
 2 files changed, 21 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/python-modules/tree-sitter/segfault-patch.diff

diff --git a/pkgs/development/python-modules/tree-sitter/default.nix b/pkgs/development/python-modules/tree-sitter/default.nix
index 3ec5c58411e6..1ca0885a73ac 100644
--- a/pkgs/development/python-modules/tree-sitter/default.nix
+++ b/pkgs/development/python-modules/tree-sitter/default.nix
@@ -28,6 +28,11 @@ buildPythonPackage rec {
     fetchSubmodules = true;
   };
 
+  # see https://github.com/tree-sitter/py-tree-sitter/issues/330#issuecomment-2629403946
+  patches = lib.optionals (stdenv.hostPlatform.isAarch64 && stdenv.hostPlatform.isLinux) [
+    ./segfault-patch.diff
+  ];
+
   build-system = [ setuptools ];
 
   nativeCheckInputs = [
@@ -51,14 +56,11 @@ buildPythonPackage rec {
     "test_dot_graphs"
   ];
 
-  # Segfaults explosively for some reason, but dependents seem to work?
-  doCheck = !stdenv.hostPlatform.isAarch64;
-
-  meta = with lib; {
+  meta = {
     description = "Python bindings to the Tree-sitter parsing library";
     homepage = "https://github.com/tree-sitter/py-tree-sitter";
     changelog = "https://github.com/tree-sitter/py-tree-sitter/releases/tag/${src.tag}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ fab ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ fab ];
   };
 }
diff --git a/pkgs/development/python-modules/tree-sitter/segfault-patch.diff b/pkgs/development/python-modules/tree-sitter/segfault-patch.diff
new file mode 100644
index 000000000000..9d325ac532c0
--- /dev/null
+++ b/pkgs/development/python-modules/tree-sitter/segfault-patch.diff
@@ -0,0 +1,13 @@
+--- i/tree_sitter/core/lib/src/parser.c
++++ w/tree_sitter/core/lib/src/parser.c
+@@ -2084,6 +2084,10 @@ void ts_parser_reset(TSParser *self) {
+   self->parse_state = (TSParseState) {0};
+ }
+ 
++// FIXME: see tree-sitter/py-tree-sitter#330
++#if __GNUC__ >= 14 && defined(__aarch64__) && defined(__OPTIMIZE__) && !defined(__OPTIMIZE_SIZE__)
++__attribute__((optimize(2)))
++#endif
+ TSTree *ts_parser_parse(
+   TSParser *self,
+   const TSTree *old_tree,
