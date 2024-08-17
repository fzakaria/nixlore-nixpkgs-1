From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] emacsPackages.session-management-for-emacs: clean
Date: Sat, 17 Aug 2024 16:48:44 +0000
Message-ID: <335420.patch.3e784edeed34@nixpkgs.nixlore.dev>
In-Reply-To: <335420@nixpkgs.nixlore.dev>
References: <335420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335420/commits/3e784edeed34c0b3467737d9520b7fcfbfec4440
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- remove with lib;
- remove empty meta.maintainers
---
 .../manual-packages/session-management-for-emacs/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/package.nix
index 5d6b413434dc..b020d158f3e3 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/session-management-for-emacs/package.nix
@@ -14,7 +14,7 @@ melpaBuild rec {
     hash = "sha256-lc6NIX+lx97qCs5JqG7x0iVE6ki09Gy7DEQuPW2c+7s=";
   };
 
-  meta = with lib; {
+  meta = {
     /*
       installation: add to your ~/.emacs
       (require 'session)
@@ -22,7 +22,6 @@ melpaBuild rec {
     */
     description = "Small session management for emacs";
     homepage = "https://emacs-session.sourceforge.net/";
-    license = licenses.gpl2;
-    maintainers = [ ];
+    license = lib.licenses.gpl2;
   };
 }
