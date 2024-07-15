From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emacsPackages.ess-R-object-popup: use melpaBuild
Date: Mon, 15 Jul 2024 23:21:26 +0000
Message-ID: <327507.patch.a5b62475d74d@nixpkgs.nixlore.dev>
In-Reply-To: <327507@nixpkgs.nixlore.dev>
References: <327507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327507/commits/a5b62475d74dc8bb664888cf5a83bfa9ca54faf4
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual-packages/ess-R-object-popup/default.nix  | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ess-R-object-popup/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ess-R-object-popup/default.nix
index 7809dcd73566..54852385f927 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ess-R-object-popup/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ess-R-object-popup/default.nix
@@ -1,11 +1,11 @@
-{ trivialBuild
-, fetchFromGitHub
-, emacs
-, popup
-, ess
+{
+  ess,
+  fetchFromGitHub,
+  melpaBuild,
+  popup,
 }:
 
-trivialBuild rec {
+melpaBuild rec {
   pname = "ess-R-object-popup";
   version = "1.0";
 
@@ -24,6 +24,5 @@ trivialBuild rec {
   meta = {
     homepage = "https://github.com/myuhe/ess-R-object-popup.el";
     description = "Popup descriptions of R objects";
-    inherit (emacs.meta) platforms;
   };
 }
