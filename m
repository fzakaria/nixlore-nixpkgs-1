From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/11] [wip] emacs.pkgs.writeMelpaRecipe: init
Date: Sat, 06 Jan 2024 16:57:25 +0000
Message-ID: <279195.patch.3eacca7fc881@nixpkgs.nixlore.dev>
In-Reply-To: <279195@nixpkgs.nixlore.dev>
References: <279195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279195/commits/3eacca7fc8813da8b6c9541fc4506a4f43566728
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A helper for writing MELPA-compatible recipes.
The argument names are exactly the same as the ones from MELPA documentation:
https://github.com/melpa/melpa#recipe-format
---
 .../emacs/elisp-packages/manual-packages.nix  |  2 +
 .../elisp-packages/write-melpa-recipe.nix     | 42 +++++++++++++++++++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/applications/editors/emacs/elisp-packages/write-melpa-recipe.nix

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
index dcbc4cc2a7bd..f195e0d4226e 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages.nix
@@ -5,6 +5,8 @@ let
   inherit (self) callPackage;
 in
 {
+  writeMelpaRecipe =  callPackage ./write-melpa-recipe.nix { };
+
   acm = callPackage ./manual-packages/acm { };
 
   acm-terminal = callPackage ./manual-packages/acm-terminal { };
diff --git a/pkgs/applications/editors/emacs/elisp-packages/write-melpa-recipe.nix b/pkgs/applications/editors/emacs/elisp-packages/write-melpa-recipe.nix
new file mode 100644
index 000000000000..b085e577a63e
--- /dev/null
+++ b/pkgs/applications/editors/emacs/elisp-packages/write-melpa-recipe.nix
@@ -0,0 +1,42 @@
+{ lib
+, writeText
+}:
+
+{ package-name
+, fetcher
+, url ? ""
+, repo ? ""
+, commit ? ""
+, branch ? ""
+, version-regexp ? ""
+, files ? ""
+, old-names ? ""
+}:
+
+let
+  recognizedForges = [ "codeberg" "github" "gitlab" "sourcehut" ];
+  recognizedVCSes = [ "git" "hg" ];
+  unlessEmpty = attr: tag:
+    lib.optionals (attr != "") [ '' :${tag} ${attr} '' ];
+  unlessEmptyStr = attr: tag:
+    lib.optionals (attr != "") [ '' :${tag} "${attr}" '' ];
+in
+assert package-name != "";
+assert fetcher != "";
+assert lib.subtractLists (recognizedForges ++ recognizedVCSes) [ fetcher ] == [];
+assert (lib.subtractLists recognizedVCSes [ fetcher ] == []) ->
+       (url != "" && repo == "");
+assert (lib.subtractLists recognizedForges [ fetcher ] == []) ->
+       (url == "" && repo != "");
+writeText "recipe"
+  (lib.concatStringsSep "\n"
+    ([ "(${package-name}" ] ++
+     (unlessEmpty fetcher "fetcher") ++
+     (unlessEmptyStr url "url") ++
+     (unlessEmptyStr repo "repo") ++
+     (unlessEmptyStr commit "commit") ++
+     (unlessEmptyStr branch "branch") ++
+     (unlessEmptyStr version-regexp "version-regexp") ++
+     (unlessEmpty files "files") ++
+     (unlessEmpty old-names "old-names") ++
+     [ ")" ]))
