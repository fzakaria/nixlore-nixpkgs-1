From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter: fix most tree-sitter grammar pnames
Date: Fri, 05 Jul 2024 08:26:21 +0000
Message-ID: <324770.patch.51e76bc350c5@nixpkgs.nixlore.dev>
In-Reply-To: <324770@nixpkgs.nixlore.dev>
References: <324770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/324770/commits/51e76bc350c5835d0387f124bbdaf2f2a9be7632
X-GitHub-Login: mightyiam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Except for {org-nvim,markdown-inline}-grammar, which are in the correct
format.

closes #324764

Co-authored-by: Yifei Sun <ysun@hey.com>
Co-authored-by: Shahar "Dawn" Or <mightyiampresence@gmail.com>
---
 pkgs/development/tools/parsing/tree-sitter/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
index 6e3390103b34..65492ec0ec5d 100644
--- a/pkgs/development/tools/parsing/tree-sitter/default.nix
+++ b/pkgs/development/tools/parsing/tree-sitter/default.nix
@@ -55,7 +55,7 @@ let
     let
       build = name: grammar:
         buildGrammar {
-          language = grammar.language or name;
+          language = grammar.language or (lib.removePrefix "tree-sitter-" name);
           inherit version;
           src = grammar.src or (fetchGrammar grammar);
           location = grammar.location or null;
