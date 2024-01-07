From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emacs.pkgs.color-theme-solarized: convert to melpaBuild
Date: Sun, 07 Jan 2024 23:00:35 +0000
Message-ID: <279472.patch.acdd53ce8201@nixpkgs.nixlore.dev>
In-Reply-To: <279472@nixpkgs.nixlore.dev>
References: <279472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279472/commits/acdd53ce8201eff5f7f0488595e071bb3c793334
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, gets rid of rec via lazy, explicitly-recursive set!
---
 .../color-theme-solarized/default.nix         | 51 ++++++++++++-------
 1 file changed, 33 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix
index 07322879b5be..1ad8093e44a6 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/color-theme-solarized/default.nix
@@ -1,26 +1,41 @@
 { lib
-, trivialBuild
-, fetchFromGitHub
 , color-theme
+, fetchFromGitHub
+, melpaBuild
+, writeText
 }:
 
-trivialBuild {
-  pname = "color-theme-solarized";
-  version = "0.pre+unstable=2017-10-24";
+let
+  argset = {
+    pname = "color-theme-solarized";
+    ename = "color-theme-solarized";
+    version = "20230209.837";
 
-  src = fetchFromGitHub {
-    owner = "sellout";
-    repo = "emacs-color-theme-solarized";
-    rev = "f3ca8902ea056fb8e46cb09f09c96294e31cd4ee";
-    hash = "sha256-oxX0lo6sxotEiR3nPrKPE9H01HKB3ohB/p8eEHFTp5k=";
-  };
+    src = fetchFromGitHub {
+      owner = "sellout";
+      repo = "emacs-color-theme-solarized";
+      rev = "b186e5d62d0b83cbf5cf38f7eb7a199dea9a3ee3";
+      hash = "sha256-7E8r56dzfD06tsQEnqU5mWSbwz9x9QPbzken2J/fhlg=";
+    };
+
+    packageRequires = [
+      color-theme
+    ];
+
+    commit = argset.src.rev;
 
-  packageRequires = [ color-theme ];
+    recipe = writeText "recipe" ''
+      (color-theme-solarized
+       :repo "sellout/emacs-color-theme-solarized"
+       :fetcher github)
+    '';
 
-  meta = with lib; {
-    homepage = "http://ethanschoonover.com/solarized";
-    description = "Precision colors for machines and people; Emacs implementation";
-    license = licenses.mit;
-    maintainers = with maintainers; [ samuelrivas AndersonTorres ];
+    meta =  {
+      homepage = "http://ethanschoonover.com/solarized";
+      description = "Precision colors for machines and people; Emacs implementation";
+      license = lib.licenses.mit;
+      maintainers = with lib.maintainers; [ samuelrivas AndersonTorres ];
+    };
   };
-}
+in
+melpaBuild argset
