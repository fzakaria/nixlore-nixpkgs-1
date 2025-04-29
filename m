From: "Yifei Sun" <ysun@hey.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tree-sitter-grammars: fix dynamic linker cannot find `parser` on darwin
Date: Tue, 29 Apr 2025 17:51:13 +0000
Message-ID: <402872.patch.73d583f062e3@nixpkgs.nixlore.dev>
In-Reply-To: <402872@nixpkgs.nixlore.dev>
References: <402872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402872/commits/73d583f062e364c36135ddeed7dee2b9298378d7
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

closes #402677

need to make `DYLD_LIBRARY_PATH` available
---
 .../python-modules/tree-sitter-grammars/default.nix          | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/tree-sitter-grammars/default.nix b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
index a8ea305dc2ae..d87ded63867c 100644
--- a/pkgs/development/python-modules/tree-sitter-grammars/default.nix
+++ b/pkgs/development/python-modules/tree-sitter-grammars/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   pytestCheckHook,
   tree-sitter,
@@ -132,6 +133,10 @@ buildPythonPackage {
     ];
   };
 
+  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export DYLD_LIBRARY_PATH="${grammarDrv}"
+  '';
+
   preCheck = ''
     # https://github.com/NixOS/nixpkgs/issues/255262
     rm -r ${snakeCaseName}
