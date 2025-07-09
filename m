From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/17] emacs.pkgs.vc-jj: fix build
Date: Wed, 09 Jul 2025 14:29:43 +0000
Message-ID: <423799.patch.9d56c6c9c693@nixpkgs.nixlore.dev>
In-Reply-To: <423799@nixpkgs.nixlore.dev>
References: <423799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423799/commits/9d56c6c9c6936adc916bfc0e05a7887aed9af58d
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nix-community.org/build/6297036
---
 .../editors/emacs/elisp-packages/elpa-packages.nix             | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
index b3c1b771cd75..4eba6f033c51 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/elpa-packages.nix
@@ -30,6 +30,7 @@ self:
 let
 
   inherit (import ./lib-override-helper.nix pkgs lib)
+    ignoreCompilationError
     markBroken
     ;
 
@@ -67,6 +68,8 @@ let
             super.org-transclusion;
 
         rcirc-menu = markBroken super.rcirc-menu; # Missing file header
+
+        vc-jj = ignoreCompilationError super.vc-jj; # native-ice
         # keep-sorted end
       };
 
