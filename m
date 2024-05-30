From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs.pkgs.sunrise-commander: convert to melpaBuild
Date: Thu, 30 May 2024 15:24:25 +0000
Message-ID: <315923.patch.51f3b65f705d@nixpkgs.nixlore.dev>
In-Reply-To: <315923@nixpkgs.nixlore.dev>
References: <315923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315923/commits/51f3b65f705df8c42b77a9fa2cd61e1f0cdfec6c
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, a refactor.
---
 .../sunrise-commander/default.nix             | 55 ++++++++++++-------
 1 file changed, 34 insertions(+), 21 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix
index 035f17d6415a..88506961cf54 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/sunrise-commander/default.nix
@@ -1,29 +1,42 @@
 { lib
-, trivialBuild
 , fetchFromGitHub
-, emacs
+, melpaBuild
+, writeText
 }:
 
-trivialBuild {
-  pname = "sunrise-commander";
-  version = "unstable=2021-09-27";
+let
+  argset = {
+    pname = "sunrise-commander";
+    ename = "sunrise";
+    version = "20210924.1620";
 
-  src = fetchFromGitHub {
-    owner = "sunrise-commander";
-    repo = "sunrise-commander";
-    rev = "16e6df7e86c7a383fb4400fae94af32baf9cb24e";
-    hash = "sha256-D36qiRi5OTZrBtJ/bD/javAWizZ8NLlC/YP4rdLCSsw=";
-  };
+    src = fetchFromGitHub {
+      owner = "sunrise-commander";
+      repo = "sunrise-commander";
+      rev = "16e6df7e86c7a383fb4400fae94af32baf9cb24e";
+      hash = "sha256-D36qiRi5OTZrBtJ/bD/javAWizZ8NLlC/YP4rdLCSsw=";
+    };
+
+    commit = argset.src.rev;
+
+    outputs = [ "out" "doc" ];
+
+    recipe = writeText "recipe" ''
+      (sunrise
+       :repo "sunrise-commander/sunrise-commander"
+       :fetcher github)
+    '';
 
-  buildInputs = [
-    emacs
-  ];
+    postInstall = ''
+      install -Dm644 ${argset.src}/README.md -t $doc/share/doc/emacs-sunrise-${argset.version}/
+    '';
 
-  meta = {
-    homepage = "https://github.com/sunrise-commander/sunrise-commander/";
-    description = "Orthodox (two-pane) file manager for Emacs";
-    license = lib.licenses.gpl3Plus;
-    maintainers = [ lib.maintainers.AndersonTorres ];
-    platforms = lib.platforms.all;
+    meta = {
+      homepage = "https://github.com/sunrise-commander/sunrise-commander/";
+      description = "Orthodox (two-pane) file manager for Emacs";
+      license = lib.licenses.gpl3Plus;
+      maintainers = [ lib.maintainers.AndersonTorres ];
+    };
   };
-}
+in
+melpaBuld argset
