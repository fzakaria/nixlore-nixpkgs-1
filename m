From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] emacs.pkgs.consult-gh: update to new format
Date: Sat, 06 Jan 2024 16:57:30 +0000
Message-ID: <279195.patch.2dbb75f22b41@nixpkgs.nixlore.dev>
In-Reply-To: <279195@nixpkgs.nixlore.dev>
References: <279195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279195/commits/2dbb75f22b418f94a1a9552ce3189c8b9e8c36cd
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/consult-gh/default.nix    | 28 ++++++++-----------
 1 file changed, 11 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix
index 64addcf38893..1bfa019f9068 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/consult-gh/default.nix
@@ -4,45 +4,39 @@
 , consult
 , embark
 , forge
-, gh
 , markdown-mode
 , writeText
-, unstableGitUpdater
 }:
 
 let
-  commit = "1fe876d9552b6ec6af257a4299a34eca99b40539";
-in
-melpaBuild {
   pname = "consult-gh";
-  version = "20230706.438";
-
-  inherit commit;
-
+  ename = "consult-gh";
+  version = "20231206.1823";
   src = fetchFromGitHub {
     owner = "armindarvish";
     repo = "consult-gh";
-    rev = commit;
-    hash = "sha256-bi+qlNvNMXbS4cXbXt01txwD2NAyAqJGNKeOtdtj7tg=";
+    rev = "a035eac54a3be270168e86f32075e5f6f426c103";
+    hash = "sha256-qZ7ra8Q8kcBDfR832rquKn8fy0UrNhonHZcX1oCz3dI=";
   };
+in
+melpaBuild {
+  inherit pname ename version src;
+
+  commit = src.rev;
 
   packageRequires = [
     consult
     embark
     forge
-    gh
     markdown-mode
   ];
 
   recipe = writeText "recipe" ''
     (consult-gh
-      :repo "armindarvish/consult-gh"
-      :fetcher github
-      :files ("consult-gh-embark.el" "consult-gh-forge.el" "consult-gh.el"))
+     :repo "armindarvish/consult-gh"
+     :fetcher github)
   '';
 
-  passthru.updateScript = unstableGitUpdater { };
-
   meta = {
     homepage = "https://github.com/armindarvish/consult-gh";
     description = "A GitHub CLI client inside GNU Emacs using Consult";
