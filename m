From: "Daniel Nagy" <danielnagy@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.age: replace program
Date: Sat, 21 Sep 2024 20:32:25 +0000
Message-ID: <343569.patch.8027f6cfd562@nixpkgs.nixlore.dev>
In-Reply-To: <343569@nixpkgs.nixlore.dev>
References: <343569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343569/commits/8027f6cfd5625a970949d2465ea9721f1eac8cf0
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/melpa-packages.nix        | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index faf9aded966d..34604efcc055 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -133,6 +133,13 @@ let
         # Expects bash to be at /bin/bash
         ac-rtags = fix-rtags super.ac-rtags;
 
+        age = super.age.overrideAttrs (attrs: {
+          postPatch = attrs.postPatch or "" + ''
+            substituteInPlace age.el \
+              --replace-fail 'age-program (executable-find "age")' 'age-program "${lib.getExe pkgs.age}"'
+          '';
+        });
+
         airline-themes = super.airline-themes.override {
           inherit (self.melpaPackages) powerline;
         };
