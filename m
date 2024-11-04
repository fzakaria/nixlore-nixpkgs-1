From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages: Don't add nix to melpa updater shell
Date: Mon, 04 Nov 2024 06:39:29 +0000
Message-ID: <353586.patch.15e07bd8205e@nixpkgs.nixlore.dev>
In-Reply-To: <353586@nixpkgs.nixlore.dev>
References: <353586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353586/commits/15e07bd8205e174b42acb8db510246be6fa738ed
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix 2.24 has regressions stopping the Melpa updater from working.
We already know the host has Nix installed, and is hopefully less broken than `pkgs.nix`.
---
 pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix b/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix
index f527e64f0885..824567318f22 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/updater-emacs.nix
@@ -36,7 +36,6 @@ let
 in pkgs.mkShell {
   packages = [
     pkgs.git
-    pkgs.nix
     pkgs.bash
     pkgs.nix-prefetch-git
     pkgs.nix-prefetch-hg
