From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/23] emacs.pkgs.rustic: add missing optional dep flycheck
Date: Sat, 15 Mar 2025 15:01:22 +0000
Message-ID: <390155.patch.07a31bcc612c@nixpkgs.nixlore.dev>
In-Reply-To: <390155@nixpkgs.nixlore.dev>
References: <390155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390155/commits/07a31bcc612cb577ac31a71df8be2380ce1e7fc1
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/emacs-rustic/rustic/pull/93
https://hydra.nix-community.org/build/4179423
---
 .../editors/emacs/elisp-packages/melpa-packages.nix           | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 274dd1ea59f7..81a498d0439c 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1535,6 +1535,10 @@ let
 
         rpm-spec-mode = ignoreCompilationError super.rpm-spec-mode; # elisp error
 
+        # missing optional dependencies
+        # https://github.com/emacs-rustic/rustic/pull/93
+        rustic = addPackageRequires super.rustic [ self.flycheck ];
+
         # https://github.com/emacsfodder/emacs-theme-sakura/issues/1
         sakura-theme = addPackageRequiresIfOlder super.sakura-theme [ self.autothemer ] "20240921.1028";
 
