From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.org-evil: fix build
Date: Sun, 13 Oct 2024 18:27:57 +0000
Message-ID: <348322.patch.e4a70484858a@nixpkgs.nixlore.dev>
In-Reply-To: <348322@nixpkgs.nixlore.dev>
References: <348322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348322/commits/e4a70484858ab877af1659fa280f6aa3b93445fe
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nixos.org/build/273863158/nixlog/1
https://github.com/GuiltyDolphin/org-evil/issues/24
---
 .../editors/emacs/elisp-packages/melpa-packages.nix          | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 0a12189bdb05..9f0aafe4fa5c 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1304,6 +1304,11 @@ let
 
         org-edit-latex = mkHome super.org-edit-latex;
 
+        # https://github.com/GuiltyDolphin/org-evil/issues/24
+        # hydra has that error: https://hydra.nixos.org/build/274852065
+        # but I cannot reproduce that locally
+        org-evil = ignoreCompilationError super.org-evil;
+
         org-gnome = ignoreCompilationError super.org-gnome; # elisp error
 
         org-gtd = ignoreCompilationError super.org-gtd; # elisp error
