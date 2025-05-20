From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.tree-sitter-language-pack: add check and update script
Date: Tue, 20 May 2025 10:00:08 +0000
Message-ID: <409016.patch.17d13f690634@nixpkgs.nixlore.dev>
In-Reply-To: <409016@nixpkgs.nixlore.dev>
References: <409016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409016/commits/17d13f6906348c954d540e3a0d73108e59d9aac8
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tree-sitter-language-pack/default.nix     | 28 +++++++++++++++++--
 1 file changed, 26 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tree-sitter-language-pack/default.nix b/pkgs/development/python-modules/tree-sitter-language-pack/default.nix
index d1e099c82654..2bdfbf2efca4 100644
--- a/pkgs/development/python-modules/tree-sitter-language-pack/default.nix
+++ b/pkgs/development/python-modules/tree-sitter-language-pack/default.nix
@@ -2,6 +2,8 @@
   lib,
   buildPythonPackage,
   fetchPypi,
+  python,
+  nix-update-script,
 
   # build-system
   cython,
@@ -53,8 +55,30 @@ buildPythonPackage rec {
     "tree_sitter_language_pack.bindings"
   ];
 
-  # No tests in the pypi archive
-  doCheck = false;
+  # No tests in the pypi archive, we add a test to check that all bindings can be imported
+  checkPhase = ''
+    runHook preCheck
+
+    cat <<EOF > test-import-bindings.py
+    import sys
+    import os
+    if (cwd := os.getcwd()) in sys.path:
+      # remove current working directory from sys.path, use PYTHONPATH instead
+      sys.path.remove(cwd)
+
+    from typing import get_args
+    from tree_sitter_language_pack import SupportedLanguage, get_binding
+
+    for lang in get_args(SupportedLanguage):
+      get_binding(lang)
+    EOF
+
+    ${python.interpreter} test-import-bindings.py
+
+    runHook postCheck
+  '';
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Comprehensive collection of tree-sitter languages";
