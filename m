From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "emacs: disable __structuredAttrs for elisp packages for now"
Date: Tue, 15 Apr 2025 21:14:11 +0000
Message-ID: <398988.patch.52bd64efbf97@nixpkgs.nixlore.dev>
In-Reply-To: <398988@nixpkgs.nixlore.dev>
References: <398988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/398988/commits/52bd64efbf97ad3649fcf46ec654096a097e0bf7
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 0e1c769aa536813ec186c91c28f433a2956928dc.

The proper fix #392928 is on master now so this temp workaround is not
needed any more.
---
 pkgs/applications/editors/emacs/build-support/generic.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/build-support/generic.nix b/pkgs/applications/editors/emacs/build-support/generic.nix
index 167f0fcb86b4..b4e96f6490fb 100644
--- a/pkgs/applications/editors/emacs/build-support/generic.nix
+++ b/pkgs/applications/editors/emacs/build-support/generic.nix
@@ -61,8 +61,7 @@ lib.extendMkDerivation {
       propagatedUserEnvPkgs = finalAttrs.packageRequires ++ propagatedUserEnvPkgs;
 
       strictDeps = args.strictDeps or true;
-      # TODO re-enable after #392928 reaches master
-      # __structuredAttrs = args.__structuredAttrs or true;
+      __structuredAttrs = args.__structuredAttrs or true;
 
       inherit turnCompilationWarningToError ignoreCompilationError;
 
