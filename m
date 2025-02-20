From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] emacsPackages.cask: remove strictDeps
Date: Thu, 20 Feb 2025 03:45:06 +0000
Message-ID: <383547.patch.596efc83794a@nixpkgs.nixlore.dev>
In-Reply-To: <383547@nixpkgs.nixlore.dev>
References: <383547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/383547/commits/596efc83794acb0fcf2204365ace8b84a112f298
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is true by default[1] now.

[1]: https://github.com/NixOS/nixpkgs/pull/379256
---
 .../emacs/elisp-packages/manual-packages/cask/package.nix       | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
index 1ec482d5d794..a344978ebf33 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
@@ -45,8 +45,6 @@ melpaBuild (finalAttrs: {
     shut-up
   ];
 
-  strictDeps = true;
-
   # use melpaVersion so that it works for unstable releases too
   postPatch = ''
     lispdir=$out/share/emacs/site-lisp/elpa/cask-${finalAttrs.melpaVersion} \
