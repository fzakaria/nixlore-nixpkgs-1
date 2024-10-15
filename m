From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/15] emacsPackages.borg: fix build
Date: Tue, 15 Oct 2024 03:54:02 +0000
Message-ID: <348670.patch.e6c618c95df2@nixpkgs.nixlore.dev>
In-Reply-To: <348670@nixpkgs.nixlore.dev>
References: <348670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348670/commits/e6c618c95df22f4fee48cb40c806bcc704ef4af8
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/melpa-packages.nix            | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 85fc41f8cb06..a9d4e71178b2 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -809,6 +809,9 @@ let
         # https://github.com/boogie-org/boogie-friends/issues/42
         boogie-friends = ignoreCompilationError (addPackageRequires super.boogie-friends [ self.lsp-mode ]);
 
+        # this package probably should not be compiled in nix build sandbox
+        borg = ignoreCompilationError super.borg;
+
         bpr = super.bpr.overrideAttrs (
           finalAttrs: previousAttrs: {
             # https://github.com/melpa/melpa/pull/9181
