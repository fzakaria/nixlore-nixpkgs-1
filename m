From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emacsPackages.gams-ac: ignore compilation error
Date: Fri, 14 Feb 2025 08:02:56 +0000
Message-ID: <381976.patch.16507bece0d5@nixpkgs.nixlore.dev>
In-Reply-To: <381976@nixpkgs.nixlore.dev>
References: <381976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381976/commits/16507bece0d5638cf6d2b5f8d4639a1797c7b9f5
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nix-community.org/build/3081096
---
 .../editors/emacs/elisp-packages/melpa-packages.nix             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 62f476dc5440..9c384a5d0812 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1150,6 +1150,8 @@ let
 
         fxrd-mode = ignoreCompilationError super.fxrd-mode; # elisp error
 
+        gams-ac = ignoreCompilationError super.gams-ac; # need gams in PATH during compilation
+
         # missing optional dependencies
         gap-mode = addPackageRequires super.gap-mode [
           self.company
