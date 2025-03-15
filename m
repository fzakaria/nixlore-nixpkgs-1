From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/23] emacs.pkgs.sx: ignore comilation error
Date: Sat, 15 Mar 2025 15:01:37 +0000
Message-ID: <390155.patch.a69aee22c5d4@nixpkgs.nixlore.dev>
In-Reply-To: <390155@nixpkgs.nixlore.dev>
References: <390155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390155/commits/a69aee22c5d4a639c8a70fc4b5647b87412e34fa
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nix-community.org/build/4136790
---
 .../editors/emacs/elisp-packages/melpa-packages.nix             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 3819435be1df..3a5cf163e57e 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1633,6 +1633,8 @@ let
         # missing optional dependencies
         suggest = addPackageRequires super.suggest [ self.shut-up ];
 
+        sx = ignoreCompilationError super.sx; # elisp error
+
         symex = ignoreCompilationError super.symex; # elisp error
 
         term-alert = mkHome super.term-alert;
