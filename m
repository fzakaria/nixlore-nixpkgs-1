From: "Alan Pearce" <alan@alanpearce.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.treemacs: replace python3 program
Date: Thu, 12 Dec 2024 15:24:29 +0000
Message-ID: <364623.patch.03d1fdee8757@nixpkgs.nixlore.dev>
In-Reply-To: <364623@nixpkgs.nixlore.dev>
References: <364623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/364623/commits/03d1fdee875732a6e6e43280f6330c2a12bb2815
X-GitHub-Login: alinnow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/melpa-packages.nix        | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 42e2340d7238..91abc49f4c2b 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -550,6 +550,13 @@ let
           '';
         });
 
+        treemacs = super.treemacs.overrideAttrs (attrs: {
+          postPatch = (attrs.postPatch or "") + ''
+            substituteInPlace src/elisp/treemacs-customization.el \
+              --replace 'treemacs-python-executable (treemacs--find-python3)' 'treemacs-python-executable "${lib.getExe pkgs.python3}"'
+          '';
+        });
+
         treemacs-magit = super.treemacs-magit.overrideAttrs (attrs: {
           # searches for Git at build time
           nativeBuildInputs =
