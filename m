From: "Javi Merino" <merino.jav@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.copilot: fix dependencies
Date: Fri, 19 Jul 2024 11:06:06 +0000
Message-ID: <328400.patch.084f9776e23a@nixpkgs.nixlore.dev>
In-Reply-To: <328400@nixpkgs.nixlore.dev>
References: <328400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328400/commits/084f9776e23a39f14535404e506d59ffef1e026c
X-GitHub-Login: JaviMerino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since f5380ca553a9 (emacsPackages.copilot: move nodejs to
propagatedUserEnvPkgs, 2024-07-17), copilot fails to load:

    nix-build -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/f5380ca553a9f988fe47b99e28ed6b9975a375fa.tar.gz --expr "(import <nixpkgs> {}).emacsPackages.emacsWithPackages (epkgs: [epkgs.copilot])" && result/bin/emacs -q --eval "(use-package copilot)"
    [...]
     ■  Error (use-package): copilot/:catch: Cannot open load file: No such file or directory, s

The required packages are not added to propagatedUserEnvPkgs.  Add
them manually until the genericBuild is fixed.
---
 .../emacs/elisp-packages/manual-packages/copilot/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/default.nix
index e5334e9563d2..ef9c602ef676 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/copilot/default.nix
@@ -7,7 +7,7 @@
   s,
   melpaBuild,
 }:
-melpaBuild {
+melpaBuild rec {
   pname = "copilot";
   version = "0-unstable-2023-12-26";
 
@@ -26,7 +26,7 @@ melpaBuild {
     s
   ];
 
-  propagatedUserEnvPkgs = [ nodejs ];
+  propagatedUserEnvPkgs = packageRequires ++ [ nodejs ];
 
   meta = {
     description = "Unofficial copilot plugin for Emacs";
