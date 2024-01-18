From: "Tony Zorman" <soliditsallgood@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.lsp-mode: Add option to compile with plist support
Date: Thu, 18 Jan 2024 07:28:11 +0000
Message-ID: <281707.patch.48571a90f557@nixpkgs.nixlore.dev>
In-Reply-To: <281707@nixpkgs.nixlore.dev>
References: <281707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/281707/commits/48571a90f55701e54bf825ca8e973cae74dd7e99
X-GitHub-Login: slotThe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/melpa-packages.nix    | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index bb45c383487c..e79861be54d3 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -730,6 +730,16 @@ let
             '';
           })
           else super.osx-dictionary;
+
+        # Lsp-mode may be built with plists instead of hash-tables for
+        # deserialisation. For this to work, however, the appropriate
+        # environment variable needs to be set at byte-compile-time.
+        lsp-mode = pkgs.callPackage ({ withPlists ? false }:
+          super.lsp-mode.overrideAttrs(old: {
+            buildPhase = (if withPlists then ''
+              export LSP_USE_PLISTS=true
+            '' else "") + (old.buildPhase or "");
+          })) { };
       };
 
     in lib.mapAttrs (n: v: if lib.hasAttr n overrides then overrides.${n} else v) super);
