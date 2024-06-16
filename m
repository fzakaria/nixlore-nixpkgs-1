From: "toastal" <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars: Add SML
Date: Sun, 16 Jun 2024 17:18:51 +0000
Message-ID: <320324.patch.8ac8197cb0d3@nixpkgs.nixlore.dev>
In-Reply-To: <320324@nixpkgs.nixlore.dev>
References: <320324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320324/commits/8ac8197cb0d365912001e0b6e022242424799015
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Every update script I tried failed, so this was made manually
---
 .../vim/plugins/nvim-treesitter/generated.nix        | 11 +++++++++++
 .../tools/parsing/tree-sitter/grammars/default.nix   |  1 +
 .../tree-sitter/grammars/tree-sitter-sml.json        | 12 ++++++++++++
 .../development/tools/parsing/tree-sitter/update.nix |  4 ++++
 4 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-sml.json

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index e5369b853964..6c3acd49fa4f 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -2395,6 +2395,17 @@
     };
     meta.homepage = "https://github.com/indoorvivants/tree-sitter-smithy";
   };
+  sml = buildGrammar {
+    language = "sml";
+    version = "0.0.0+rev=ec1d786";
+    src = fetchFromGitHub {
+      owner = "stonebuddha";
+      repo = "tree-sitter-sml";
+      rev = "ec1d78668f160731a818f9b6c75c41ad5fd4e67c";
+      hash = "sha256-bp7Rmrk7iqgBsLBYTDc28T+A6mcSD/Z+0SywzAmeJhw=";
+    };
+    meta.homepage = "https://github.com/stonebuddha/tree-sitter-sml";
+  };
   snakemake = buildGrammar {
     language = "snakemake";
     version = "0.0.0+rev=ba1b386";
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
index 97e825bfe390..e07b101c5f01 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
@@ -88,6 +88,7 @@
   tree-sitter-scheme = lib.importJSON ./tree-sitter-scheme.json;
   tree-sitter-scss = lib.importJSON ./tree-sitter-scss.json;
   tree-sitter-smithy = lib.importJSON ./tree-sitter-smithy.json;
+  tree-sitter-sml = lib.importJSON ./tree-sitter-sml.json;
   tree-sitter-solidity = lib.importJSON ./tree-sitter-solidity.json;
   tree-sitter-sparql = lib.importJSON ./tree-sitter-sparql.json;
   tree-sitter-sql = lib.importJSON ./tree-sitter-sql.json;
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-sml.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-sml.json
new file mode 100644
index 000000000000..fba8857abf6a
--- /dev/null
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-sml.json
@@ -0,0 +1,12 @@
+{
+  "url": "https://github.com/stonebuddha/tree-sitter-sml.git",
+  "rev": "ec1d78668f160731a818f9b6c75c41ad5fd4e67c",
+  "date": "2022-01-14T19:23:46+08:00",
+  "path": "/nix/store/4pis7a8y40n63a16f07qzb59civg5msp-tree-sitter-sml-ec1d786",
+  "sha256": "0716kq4wrc1cs5zgc3qjczm80gzi6qvlqn5hn00si2ivp6dd37kf",
+  "hash": "sha256-bp7Rmrk7iqgBsLBYTDc28T+A6mcSD/Z+0SywzAmeJhw=",
+  "fetchLFS": false,
+  "fetchSubmodules": false,
+  "deepClone": false,
+  "leaveDotGit": false
+}
diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index 9b7558b53c7b..2295502f42a1 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -435,6 +435,10 @@ let
       orga = "glehmann";
       repo = "tree-sitter-earthfile";
     };
+    "tree-sitter-sml" = {
+      orga = "stonebuddha";
+      repo = "tree-sitter-sml";
+    };
   };
 
   allGrammars =
