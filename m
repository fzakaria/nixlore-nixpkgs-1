From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] [wip] emacs.pkgs.git-undo: use writeMelpaRecipe
Date: Sat, 06 Jan 2024 16:57:33 +0000
Message-ID: <279195.patch.17611f1bfafb@nixpkgs.nixlore.dev>
In-Reply-To: <279195@nixpkgs.nixlore.dev>
References: <279195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279195/commits/17611f1bfafb35b8aa926bb8e03a136748d5fd49
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/git-undo/default.nix          | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/git-undo/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/git-undo/default.nix
index dd96d56ebb99..de423d200d41 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/git-undo/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/git-undo/default.nix
@@ -1,12 +1,11 @@
 { lib
 , fetchFromGitHub
 , melpaBuild
-, writeText
+, writeMelpaRecipe
 }:
 
 let
   pname = "git-undo";
-  ename = "git-undo";
   version = "20231224.2002";
 
   src = fetchFromGitHub {
@@ -17,13 +16,13 @@ let
   };
 in
 melpaBuild {
-  inherit pname ename version src;
+  inherit pname version src;
 
-  recipe = writeText "" ''
-    (git-undo
-     :repo "jwiegley/git-undo-el"
-     :fetcher github)
-  '';
+  recipe = writeMelpaRecipe {
+    package-name = "git-undo";
+    fetcher = "github";
+    repo = "jwiegley/git-undo-el";
+  };
 
   commit = src.rev;
 
