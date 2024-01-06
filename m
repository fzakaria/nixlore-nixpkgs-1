From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] [wip] emacs.pkgs.evil-markdown: use writeMelpaRecipe
Date: Sat, 06 Jan 2024 16:57:34 +0000
Message-ID: <279195.patch.3859102c6637@nixpkgs.nixlore.dev>
In-Reply-To: <279195@nixpkgs.nixlore.dev>
References: <279195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279195/commits/3859102c6637ead5c732b1cb8c24fdbe55863742
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/evil-markdown/default.nix     | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/evil-markdown/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/evil-markdown/default.nix
index 1f6dc680d5b6..9d09eea7142e 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/evil-markdown/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/evil-markdown/default.nix
@@ -3,12 +3,11 @@
 , fetchFromGitHub
 , markdown-mode
 , melpaBuild
-, writeText
+, writeMelpaRecipe
 }:
 
 let
   pname = "evil-markdown";
-  ename = "evil-markdown";
   version = "20210721.723";
   src = fetchFromGitHub {
     owner = "Somelauw";
@@ -18,7 +17,7 @@ let
   };
 in
 melpaBuild {
-  inherit pname ename version src;
+  inherit pname version src;
 
   packageRequires = [
     evil
@@ -27,11 +26,11 @@ melpaBuild {
 
   commit = src.rev;
 
-  recipe = writeText "recipe" ''
-    (evil-markdown
-     :repo "Somelauw/evil-markdown"
-     :fetcher github)
-  '';
+  recipe = writeMelpaRecipe {
+    package-name = "evil-markdown";
+    fetcher = "github";
+    repo = "Somelauw/evil-markdown";
+  };
 
   meta = {
     homepage = "https://github.com/Somelauw/evil-markdown";
