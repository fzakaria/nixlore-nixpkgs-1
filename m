From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/17] emacs.pkgs.graphviz-dot-mode: fix build
Date: Wed, 09 Jul 2025 14:29:42 +0000
Message-ID: <423799.patch.ceeb43349b33@nixpkgs.nixlore.dev>
In-Reply-To: <423799@nixpkgs.nixlore.dev>
References: <423799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423799/commits/ceeb43349b33ee930b6bbde8e077f35ce5760aa2
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nix-community.org/build/6420632
---
 .../editors/emacs/elisp-packages/melpa-packages.nix            | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 803fd7ba3ed4..906b11b77eaf 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1284,6 +1284,9 @@ let
 
           graphene = ignoreCompilationError super.graphene; # elisp error
 
+          # https://github.com/ppareit/graphviz-dot-mode/issues/85
+          graphviz-dot-mode = addPackageRequires super.graphviz-dot-mode [ self.flycheck ];
+
           greader = ignoreCompilationError super.greader; # elisp error
 
           # TODO report to upstream
