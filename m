From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.jq-mode: patch in jq program
Date: Fri, 21 Mar 2025 10:41:03 +0000
Message-ID: <391808.patch.088be2478c98@nixpkgs.nixlore.dev>
In-Reply-To: <391808@nixpkgs.nixlore.dev>
References: <391808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391808/commits/088be2478c984baffac5b1bedbbc3fea7fdd9591
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/melpa-packages.nix      | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index dc2a8eb631b1..6ca71b336bb0 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1295,6 +1295,15 @@ let
         # https://github.com/fred-o/jekyll-modes/issues/6
         jekyll-modes = addPackageRequires super.jekyll-modes [ self.poly-markdown ];
 
+        jq-mode = super.jq-mode.overrideAttrs (attrs: {
+          postPatch = attrs.postPatch or "" + ''
+            substituteInPlace jq-mode.el \
+              --replace-fail 'jq-interactive-command "jq"' 'jq-interactive-command "${lib.getExe pkgs.jq}"'
+            substituteInPlace ob-jq.el \
+              --replace-fail 'org-babel-jq-command "jq"' 'org-babel-jq-command "${lib.getExe pkgs.jq}"'
+          '';
+        });
+
         jss = ignoreCompilationError super.jss; # elisp error
 
         # missing optional dependencies: vterm or eat
