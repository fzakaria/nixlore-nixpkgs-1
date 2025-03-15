From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/23] emacs.pkgs.consult-gh-with-pr-review: ignore compilation error
Date: Sat, 15 Mar 2025 15:01:20 +0000
Message-ID: <390155.patch.22ee2cd618c8@nixpkgs.nixlore.dev>
In-Reply-To: <390155@nixpkgs.nixlore.dev>
References: <390155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390155/commits/22ee2cd618c86a5c73f2fa32ceeec78e6edc1928
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It needs network during compilation.

https://hydra.nix-community.org/build/4177108
---
 .../editors/emacs/elisp-packages/melpa-packages.nix            | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 40a6f2f7aec3..274dd1ea59f7 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -972,6 +972,9 @@ let
         # needs network during compilation
         consult-gh-forge = ignoreCompilationError (buildWithGit super.consult-gh-forge);
 
+        # needs network during compilation
+        consult-gh-with-pr-review = ignoreCompilationError super.consult-gh-with-pr-review;
+
         counsel-gtags = ignoreCompilationError super.counsel-gtags; # elisp error
 
         # https://github.com/fuxialexander/counsel-notmuch/issues/3
