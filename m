From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] autotools-language-server: 0.0.19 -> 0.0.22
Date: Sun, 05 Jan 2025 21:33:49 +0000
Message-ID: <371263.patch.66db139ea389@nixpkgs.nixlore.dev>
In-Reply-To: <371263@nixpkgs.nixlore.dev>
References: <371263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371263/commits/66db139ea38910591e7185672b6df43e3c067233
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Freed-Wu/autotools-language-server/compare/refs/tags/0.0.19...0.0.22
---
 .../au/autotools-language-server/package.nix  | 32 +++----------------
 1 file changed, 4 insertions(+), 28 deletions(-)

diff --git a/pkgs/by-name/au/autotools-language-server/package.nix b/pkgs/by-name/au/autotools-language-server/package.nix
index 6eed1550b31e..020a5d04f58d 100644
--- a/pkgs/by-name/au/autotools-language-server/package.nix
+++ b/pkgs/by-name/au/autotools-language-server/package.nix
@@ -1,44 +1,20 @@
 {
   lib,
-  python311,
+  python3,
   fetchFromGitHub,
-  fetchpatch,
 }:
 
-let
-  python3 = python311.override {
-    self = python3;
-    packageOverrides = _: super: {
-      tree-sitter = super.tree-sitter_0_21;
-      lsp-tree-sitter = super.lsp-tree-sitter.overridePythonAttrs (__: {
-        pythonRelaxDeps = [ "tree-sitter" ];
-      });
-    };
-  };
-in
 python3.pkgs.buildPythonApplication rec {
   pname = "autotools-language-server";
-  version = "0.0.19";
+  version = "0.0.22";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Freed-Wu";
     repo = "autotools-language-server";
     tag = version;
-    hash = "sha256-V0EOV1ZmeC+4svc2fqV6AIiL37dkrxUJAnjywMZcENw=";
+    hash = "sha256-PvaEcdvUE8QpxKuW65RL8SgDl/RM/C3HTEK3v+YA73c=";
   };
-  patches = [
-    # Right before the release, upstream decided to replace the
-    # tree-sitter-languages dependency with tree-sitter-make, which is yanked
-    # from some reason. Hopefully upstream will fix this dependency a bit
-    # better in the next release. See also:
-    # https://github.com/Freed-Wu/autotools-language-server/commit/f149843becfcfd6b2bb4a98eb1f3984c01d5fd33#r142659163
-    (fetchpatch {
-      url = "https://github.com/Freed-Wu/autotools-language-server/commit/f149843becfcfd6b2bb4a98eb1f3984c01d5fd33.patch";
-      hash = "sha256-TrzHbfR6GYAEqDIFiCqSX2+Qv4JeFJ5faiKJhNYojf0=";
-      revert = true;
-    })
-  ];
 
   build-system = [
     python3.pkgs.setuptools-generate
@@ -46,7 +22,7 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   dependencies = with python3.pkgs; [
-    tree-sitter-languages
+    tree-sitter-make
     lsp-tree-sitter
   ];
   nativeCheckInputs = [
