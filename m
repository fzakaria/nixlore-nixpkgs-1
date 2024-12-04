From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] emacsPackages.auto-virtualenv: fix build
Date: Wed, 04 Dec 2024 23:57:37 +0000
Message-ID: <361913.patch.74d8fed4b5d2@nixpkgs.nixlore.dev>
In-Reply-To: <361913@nixpkgs.nixlore.dev>
References: <361913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361913/commits/74d8fed4b5d2eb5f49d61d954cd4a834cf45b32b
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/melpa-packages.nix  | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 42e2340d7238..455d8df7530a 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -793,6 +793,18 @@ let
         # depends on distel which is not on any ELPA https://github.com/massemanet/distel/issues/21
         auto-complete-distel = ignoreCompilationError super.auto-complete-distel;
 
+        auto-virtualenv = super.auto-virtualenv.overrideAttrs (
+          finalAttrs: previousAttrs: {
+            patches = previousAttrs.patches or [ ] ++ [
+              (pkgs.fetchpatch {
+                name = "do-not-error-if-the-optional-projectile-is-not-available.patch";
+                url = "https://github.com/marcwebbie/auto-virtualenv/pull/14/commits/9a068974a4e12958200c12c6a23372fa736523c1.patch";
+                hash = "sha256-bqrroFf5AD5SHx6uzBFdVwTv3SbFiO39T+0x03Ves/k=";
+              })
+            ];
+          }
+        );
+
         aws-ec2 = ignoreCompilationError super.aws-ec2; # elisp error
 
         badger-theme = ignoreCompilationError super.badger-theme; # elisp error
