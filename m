From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/23] emacs.pkgs.org-timeblock: mark broken
Date: Sat, 15 Mar 2025 15:01:23 +0000
Message-ID: <390155.patch.bf1ec6599d69@nixpkgs.nixlore.dev>
In-Reply-To: <390155@nixpkgs.nixlore.dev>
References: <390155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390155/commits/bf1ec6599d69ec639c3734f243751c42822400f4
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nix-community.org/build/4135510
https://github.com/ichernyshovvv/org-timeblock/issues/65
---
 .../editors/emacs/elisp-packages/melpa-packages.nix            | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 81a498d0439c..06ecf9abf317 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1425,6 +1425,9 @@ let
 
         org-special-block-extras = ignoreCompilationError super.org-special-block-extras; # elisp error
 
+        # https://github.com/ichernyshovvv/org-timeblock/issues/65
+        org-timeblock = markBroken super.org-timeblock;
+
         org-trello = ignoreCompilationError super.org-trello; # elisp error
 
         # Requires xwidgets compiled into emacs, so mark this package
