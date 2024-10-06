From: "Seong Yong-ju" <sei40kr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter-grammars.tree-sitter-moonbit: init
Date: Sun, 06 Oct 2024 13:00:23 +0000
Message-ID: <346870.patch.91bb6bd6cc8a@nixpkgs.nixlore.dev>
In-Reply-To: <346870@nixpkgs.nixlore.dev>
References: <346870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/346870/commits/91bb6bd6cc8a0d47e38965af46d7a5f341cd1690
X-GitHub-Login: sei40kr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/parsing/tree-sitter/grammars/default.nix   |  1 +
 .../tree-sitter/grammars/tree-sitter-moonbit.json    | 12 ++++++++++++
 .../development/tools/parsing/tree-sitter/update.nix |  4 ++++
 3 files changed, 17 insertions(+)
 create mode 100644 pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-moonbit.json

diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
index d4a5de263d2a..76de01b52895 100644
--- a/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/default.nix
@@ -61,6 +61,7 @@
   tree-sitter-lua = lib.importJSON ./tree-sitter-lua.json;
   tree-sitter-make = lib.importJSON ./tree-sitter-make.json;
   tree-sitter-markdown = lib.importJSON ./tree-sitter-markdown.json;
+  tree-sitter-moonbit = lib.importJSON ./tree-sitter-moonbit.json;
   tree-sitter-nickel = lib.importJSON ./tree-sitter-nickel.json;
   tree-sitter-nix = lib.importJSON ./tree-sitter-nix.json;
   tree-sitter-norg = lib.importJSON ./tree-sitter-norg.json;
diff --git a/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-moonbit.json b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-moonbit.json
new file mode 100644
index 000000000000..91c53aa1848c
--- /dev/null
+++ b/pkgs/development/tools/parsing/tree-sitter/grammars/tree-sitter-moonbit.json
@@ -0,0 +1,12 @@
+{
+  "url": "https://github.com/moonbitlang/tree-sitter-moonbit",
+  "rev": "f7cc165d23cf3e2279f4b6ca81100c71c266efc7",
+  "date": "2024-09-28T23:18:34+08:00",
+  "path": "/nix/store/mksr472v2n8qrjv7l6lxlr20ixdhyfax-tree-sitter-moonbit",
+  "sha256": "11n0dmzqhpf1rbb1kqm5jahvdz7nidbdbjv3c0z3jngqa1glblrj",
+  "hash": "sha256-MtNFX1D4WTk+YGPL1VaL9vy2oZKl4hnWysFdiH9twIY=",
+  "fetchLFS": false,
+  "fetchSubmodules": false,
+  "deepClone": false,
+  "leaveDotGit": false
+}
diff --git a/pkgs/development/tools/parsing/tree-sitter/update.nix b/pkgs/development/tools/parsing/tree-sitter/update.nix
index 3c45e4b74089..7f6a326ec2fd 100644
--- a/pkgs/development/tools/parsing/tree-sitter/update.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/update.nix
@@ -455,6 +455,10 @@ let
       orga = "grafana";
       repo = "tree-sitter-river";
     };
+    "tree-sitter-moonbit" = {
+      orga = "moonbitlang";
+      repo = "tree-sitter-moonbit";
+    };
   };
 
   allGrammars =
