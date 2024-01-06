From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] [wip] emacs.pkgs.sunrise-commander: use writeMelpaRecipe
Date: Sat, 06 Jan 2024 16:57:31 +0000
Message-ID: <279195.patch.3f49d3a66188@nixpkgs.nixlore.dev>
In-Reply-To: <279195@nixpkgs.nixlore.dev>
References: <279195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279195/commits/3f49d3a66188db32b398f76c66acfbb6401c61b3
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/sunrise-commander/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix
index 5ee4b82c170c..3af15c5d8f6b 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix
@@ -1,12 +1,11 @@
 { lib
 , fetchFromGitHub
 , melpaBuild
-, writeText
+, writeMelpaRecipe
 }:
 
 let
   pname = "sunrise-commander";
-  ename = "sunrise";
   version = "20210924.1620";
 
   src = fetchFromGitHub {
@@ -17,17 +16,17 @@ let
   };
 in
 melpaBuild {
-  inherit pname ename version src;
+  inherit pname version src;
 
   commit = src.rev;
 
   outputs = [ "out" "doc" ];
 
-  recipe = writeText "recipe" ''
-    (sunrise
-     :repo "sunrise-commander/sunrise-commander"
-     :fetcher github)
-  '';
+  recipe = writeMelpaRecipe {
+    package-name = "sunrise";
+    fetcher = "github";
+    repo = "sunrise-commander/sunrise-commander";
+  };
 
   postInstall = ''
     install -Dm644 ${src}/README.md -t $doc/share/doc/emacs-sunrise-${version}/
