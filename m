From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] emacs.pkgs.lsp-origami: ignore comilation error
Date: Sat, 15 Mar 2025 15:01:35 +0000
Message-ID: <390155.patch.b5848ed02dc1@nixpkgs.nixlore.dev>
In-Reply-To: <390155@nixpkgs.nixlore.dev>
References: <390155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390155/commits/b5848ed02dc1eb85748ee1fffcc6085dd944d7cb
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nix-community.org/build/4186301
---
 .../editors/emacs/elisp-packages/melpa-packages.nix             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 0cafdbe2da77..5a3f84fb50fe 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1334,6 +1334,8 @@ let
         # missing optional dependencies
         lispy = addPackageRequires (mkHome super.lispy) [ self.indium ];
 
+        lsp-origami = ignoreCompilationError super.lsp-origami; # elisp error
+
         # missing optional dependencies
         magik-mode = addPackageRequires super.magik-mode [
           self.auto-complete
