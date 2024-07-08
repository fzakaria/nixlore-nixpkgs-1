From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.org-xlatex: apply patch removing the usage of polyfill.io
Date: Mon, 08 Jul 2024 17:24:46 +0000
Message-ID: <325592.patch.9b7b0a25d511@nixpkgs.nixlore.dev>
In-Reply-To: <325592@nixpkgs.nixlore.dev>
References: <325592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325592/commits/9b7b0a25d511bce823fba0ed0373394f5c3820cc
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://sansec.io/research/polyfill-supply-chain-attack
---
 .../editors/emacs/elisp-packages/melpa-packages.nix    | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 00646b6d81b3..08f908b30f76 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -750,6 +750,16 @@ let
             '';
           })
           else super.osx-dictionary;
+
+        org-xlatex = super.org-xlatex.overrideAttrs (attrs: {
+          patches = (attrs.patches or []) ++ [
+            (pkgs.fetchpatch {
+              name = "drop-usage-known-bad-actor-cdn.patch";
+              url = "https://github.com/ksqsf/org-xlatex/commit/8f25ba5e4784b3f12f5ac5c69b1a1d0695c53b8e.patch";
+              hash = "sha256-N8VDjMMqvIy0pYzyW/oSm3CIVUbxvWEHW1V01sHs6jA=";
+            })
+          ];
+        });
       };
 
     in lib.mapAttrs (n: v: if lib.hasAttr n overrides then overrides.${n} else v) super);
