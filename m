From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/23] emacs.pkgs.origami-predef: ignore comilation error
Date: Sat, 15 Mar 2025 15:01:34 +0000
Message-ID: <390155.patch.aac8896d4772@nixpkgs.nixlore.dev>
In-Reply-To: <390155@nixpkgs.nixlore.dev>
References: <390155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390155/commits/aac8896d4772e84222cbb7b1d92e2dd8c9709b67
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nix-community.org/build/4179329
---
 .../editors/emacs/elisp-packages/melpa-packages.nix             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 0c3db76ff1d8..0cafdbe2da77 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1505,6 +1505,8 @@ let
         # https://github.com/colonelpanic8/org-project-capture/issues/66
         org-projectile-helm = addPackageRequires super.org-projectile-helm [ self.helm-org ];
 
+        origami-predef = ignoreCompilationError super.origami-predef; # elisp error
+
         # https://github.com/DarwinAwardWinner/mac-pseudo-daemon/issues/9
         osx-pseudo-daemon = addPackageRequiresIfOlder super.osx-pseudo-daemon [ self.mac-pseudo-daemon ] "20240922.2024";
 
