From: "BirdeeHub" <robindbor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix: neovim treesitter grammar error
Date: Sat, 17 Aug 2024 16:53:14 +0000
Message-ID: <335422.patch.7ef5fa437bfe@nixpkgs.nixlore.dev>
In-Reply-To: <335422@nixpkgs.nixlore.dev>
References: <335422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335422/commits/7ef5fa437bfe2f72875f21f1cbcf8de75132c24e
X-GitHub-Login: BirdeeHub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addresses issue https://github.com/NixOS/nixpkgs/issues/332580

Revert to https://github.com/NixOS/nixpkgs/pull/321550

It was finding the queries before. Adding them to where you would expect
throws an error. Removing them again afterwards during
the build process fixes the error.

It is weird, but that at least seems pretty clear to me.

Opening this as a draft so that if the decision is made to revert,
all that needs to be done is accept it.
---
 pkgs/applications/editors/neovim/utils.nix | 17 -----------------
 1 file changed, 17 deletions(-)

diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index 9f0aa86de48c..089a5a13720e 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -226,23 +226,6 @@ let
       ''
         mkdir -p "$out/parser"
         ln -s "${grammar}/parser" "$out/parser/${name}.so"
-
-        mkdir -p "$out/queries/${name}"
-        if [ -d "${grammar}/queries/${name}" ]; then
-          echo "moving queries from neovim queries dir"
-          for file in "${grammar}/queries/${name}"*; do
-            ln -s "$file" "$out/queries/${name}/$(basename "$file")"
-          done
-        else
-          if [ -d "${grammar}/queries" ]; then
-            echo "moving queries from standard queries dir"
-            for file in "${grammar}/queries/"*; do
-              ln -s "$file" "$out/queries/${name}/$(basename "$file")"
-            done
-          else
-            echo "missing queries for ${name}"
-          fi
-        fi
       '');
 
   /*
