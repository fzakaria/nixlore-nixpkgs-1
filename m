From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/23] emacs.pkgs.javap-mode: ignore comilation error
Date: Sat, 15 Mar 2025 15:01:31 +0000
Message-ID: <390155.patch.d2623a12fe5a@nixpkgs.nixlore.dev>
In-Reply-To: <390155@nixpkgs.nixlore.dev>
References: <390155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390155/commits/d2623a12fe5a97b968c0edbb85b0f458dc7e346f
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nix-community.org/build/4124676
---
 .../editors/emacs/elisp-packages/melpa-packages.nix             | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index ff999ef427c3..17536c2cd5d0 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1284,6 +1284,8 @@ let
         # TODO report to upstream
         jack-connect = addPackageRequires super.jack-connect [ self.dash ];
 
+        javap-mode = ignoreCompilationError super.javap-mode; # elisp error
+
         jdee = ignoreCompilationError super.jdee; # elisp error
 
         # https://github.com/fred-o/jekyll-modes/issues/6
