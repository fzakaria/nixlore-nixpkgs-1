From: "jaredmontoya" <49511278+jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-qmljs: init
Date: Sat, 28 Jun 2025 20:12:54 +0000
Message-ID: <420833.patch.f2ed26857a2b@nixpkgs.nixlore.dev>
In-Reply-To: <420833@nixpkgs.nixlore.dev>
References: <420833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/420833/commits/f2ed26857a2b749545be67c5bab3c3037eabb3f5
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/default.nix |  2 +-
 .../tree-sitter/grammars/grammar-sources.nix       | 14 ++++++++++++++
 2 files changed, 15 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
index c61bb8046e91..82437c2b9504 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
@@ -10,7 +10,7 @@ let
   /**
     Set of grammar sources. See ./grammar-sources.nix to define a new grammar.
   */
-  grammar-sources = import ./grammar-sources.nix;
+  grammar-sources = import ./grammar-sources.nix { inherit lib; };
 
   /**
     Parse a flakeref style string to { type, owner, repo, ref }
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
index 2fa19af65f72..42a7e269cbd9 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/grammar-sources.nix
@@ -1,3 +1,5 @@
+{ lib }:
+
 {
   bash = {
     version = "0.23.3";
@@ -527,6 +529,18 @@
     hash = "sha256-mJ/bj09mT1WTaiKoXiRXDM7dkenf5hv2ArXieeTVe6I=";
   };
 
+  qmljs = rec {
+    version = "0.3.0";
+    url = "github:yuja/tree-sitter-qmljs?ref=${version}";
+    hash = "sha256-tV4lipey+OAQwygRFp9lQAzgCNiZzSu7p3Mr6CCBH1g=";
+    meta = {
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [
+        jaredmontoya
+      ];
+    };
+  };
+
   query = {
     version = "0.5.0";
     url = "github:nvim-treesitter/tree-sitter-query";
