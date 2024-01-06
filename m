From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] [wip] emacs.pkgs.consult-gh: use writeMelpaRecipe
Date: Sat, 06 Jan 2024 16:57:35 +0000
Message-ID: <279195.patch.9bbe8f50f1ba@nixpkgs.nixlore.dev>
In-Reply-To: <279195@nixpkgs.nixlore.dev>
References: <279195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279195/commits/9bbe8f50f1bab4e3558231c3958d4e5521d412c7
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/consult-gh/default.nix        | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix
index 1bfa019f9068..c643c86a0f12 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix
@@ -5,12 +5,11 @@
 , embark
 , forge
 , markdown-mode
-, writeText
+, writeMelpaRecipe
 }:
 
 let
   pname = "consult-gh";
-  ename = "consult-gh";
   version = "20231206.1823";
   src = fetchFromGitHub {
     owner = "armindarvish";
@@ -20,7 +19,7 @@ let
   };
 in
 melpaBuild {
-  inherit pname ename version src;
+  inherit pname version src;
 
   commit = src.rev;
 
@@ -31,11 +30,11 @@ melpaBuild {
     markdown-mode
   ];
 
-  recipe = writeText "recipe" ''
-    (consult-gh
-     :repo "armindarvish/consult-gh"
-     :fetcher github)
-  '';
+  recipe = writeMelpaRecipe {
+    package-name = "consult-gh";
+    fetcher = "github";
+    repo = "armindarvish/consult-gh";
+  };
 
   meta = {
     homepage = "https://github.com/armindarvish/consult-gh";
