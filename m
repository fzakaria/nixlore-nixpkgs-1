From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/23] emacs.pkgs.iregister: fix build for Emacs 30
Date: Sat, 15 Mar 2025 15:01:26 +0000
Message-ID: <390155.patch.936ed92d2df3@nixpkgs.nixlore.dev>
In-Reply-To: <390155@nixpkgs.nixlore.dev>
References: <390155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390155/commits/936ed92d2df3397ac14c779ebfe349a56955e96d
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nix-community.org/build/4124597
---
 .../editors/emacs/elisp-packages/melpa-packages.nix          | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 5ac82e625e81..b132adef4855 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1270,6 +1270,11 @@ let
         # https://github.com/duelinmarkers/insfactor.el/issues/7
         insfactor = addPackageRequires super.insfactor [ self.cider ];
 
+        iregister = super.iregister.overrideAttrs (old: {
+          recipe = "";
+          files = ''(:defaults (:exclude ".bump-version.el"))'';
+        });
+
         # https://github.com/wandersoncferreira/ivy-clojuredocs/issues/5
         ivy-clojuredocs = addPackageRequires super.ivy-clojuredocs [ self.parseedn ];
 
