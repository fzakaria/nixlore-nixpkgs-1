From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] autotools-language-server: fix build with old tree-sitter 0.21
Date: Sat, 10 Aug 2024 06:06:25 +0000
Message-ID: <333617.patch.39f28adb1916@nixpkgs.nixlore.dev>
In-Reply-To: <333617@nixpkgs.nixlore.dev>
References: <333617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333617/commits/39f28adb191672439189d8dbed3c990de5580ae9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autotools-language-server/package.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/autotools-language-server/package.nix b/pkgs/by-name/au/autotools-language-server/package.nix
index 9cd9c57ba463..68439d57dcf0 100644
--- a/pkgs/by-name/au/autotools-language-server/package.nix
+++ b/pkgs/by-name/au/autotools-language-server/package.nix
@@ -7,7 +7,12 @@
 let
   python3 = python311.override {
     self = python3;
-    packageOverrides = _: super: { tree-sitter = super.tree-sitter_0_21; };
+    packageOverrides = _: super: {
+      tree-sitter = super.tree-sitter_0_21;
+      lsp-tree-sitter = super.lsp-tree-sitter.overridePythonAttrs(__: {
+        pythonRelaxDeps = [ "tree-sitter" ];
+      });
+    };
   };
 in
 python3.pkgs.buildPythonApplication rec {
