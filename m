From: "nicoo" <nicoo@mur.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] mkPythonDerivation: add `pythonRelaxBuildDepsHook` if the relevant attributes are set
Date: Fri, 14 Feb 2025 19:39:22 +0000
Message-ID: <382125.patch.ae996a9b3b6e@nixpkgs.nixlore.dev>
In-Reply-To: <382125@nixpkgs.nixlore.dev>
References: <382125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382125/commits/ae996a9b3b6e149de44751edb3675806c89aa5e6
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/mk-python-derivation.nix       | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
index 09d2e52d276a..1606f10696e3 100644
--- a/pkgs/development/interpreters/python/mk-python-derivation.nix
+++ b/pkgs/development/interpreters/python/mk-python-derivation.nix
@@ -18,6 +18,7 @@
   pythonImportsCheckHook,
   pythonNamespacesHook,
   pythonOutputDistHook,
+  pythonRelaxBuildDepsHook,
   pythonRelaxDepsHook,
   pythonRemoveBinBytecodeHook,
   pythonRemoveTestsDirHook,
@@ -219,6 +220,9 @@ let
         else
           "setuptools";
 
+      relaxBuildDeps =
+        finalAttrs.pythonRelaxBuildDeps or [ ] != [ ] || finalAttrs.pythonRemoveBuildDeps or [ ] != [ ];
+
       withDistOutput = withDistOutput' format';
 
       validatePythonMatches =
@@ -303,6 +307,12 @@ let
         ++ optionals (attrs ? pythonRelaxDeps || attrs ? pythonRemoveDeps) [
           pythonRelaxDepsHook
         ]
+        ++ optionals relaxBuildDeps [
+          (extendDerivation (
+            !finalAttrs.__structuredAttrs
+            -> throw "${getName finalAttrs}: pythonRelaxBuildDepsHook requires __structuredAttrs = true."
+          ) { } pythonRelaxBuildDepsHook)
+        ]
         ++ optionals removeBinBytecode [
           pythonRemoveBinBytecodeHook
         ]
