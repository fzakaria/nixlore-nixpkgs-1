From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] [wip] emacs.pkgs.yes-no: use writeMelpaRecipe
Date: Sat, 06 Jan 2024 16:57:32 +0000
Message-ID: <279195.patch.ac4afd6a613b@nixpkgs.nixlore.dev>
In-Reply-To: <279195@nixpkgs.nixlore.dev>
References: <279195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279195/commits/ac4afd6a613b467f2ed11c37709083beb63b4c1d
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/yes-no/default.nix          | 17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/yes-no/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/yes-no/default.nix
index a84f7dce71a4..7a2a6ad2d2f3 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/yes-no/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/yes-no/default.nix
@@ -1,12 +1,11 @@
 { lib
 , fetchFromGitHub
 , melpaBuild
-, writeText
+, writeMelpaRecipe
 }:
 
 let
   pname = "yes-no";
-  ename = "yes-no";
   version = "20240107.122";
   src = fetchFromGitHub {
     owner = "emacsmirror";
@@ -16,16 +15,16 @@ let
   };
 in
 melpaBuild {
-  inherit pname ename version src;
+  inherit pname version src;
 
   commit = src.rev;
 
-  recipe = writeText "recipe" ''
-    (yes-no
-     :repo "emacsmirror/emacswiki.org"
-     :fetcher github
-     :files ("yes-no.el"))
-  '';
+  recipe = writeMelpaRecipe {
+    package-name = "yes-no";
+    fetcher = "github";
+    repo = "emacsmirror/emacswiki.org";
+    files = ''("yes-no.el")'';
+  };
 
   meta = {
     description = "Specify use of `y-or-n-p' or `yes-or-no-p' on a case-by-case basis";
