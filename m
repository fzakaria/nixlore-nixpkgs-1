From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/23] emacs.pkgs.empv: fix build
Date: Sat, 15 Mar 2025 15:01:25 +0000
Message-ID: <390155.patch.8c216bce5507@nixpkgs.nixlore.dev>
In-Reply-To: <390155@nixpkgs.nixlore.dev>
References: <390155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390155/commits/8c216bce5507046de1c132e880ef1a151b874444
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://hydra.nix-community.org/build/4123198
https://github.com/isamert/empv.el/pull/96
---
 .../editors/emacs/elisp-packages/melpa-packages.nix           | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 06ecf9abf317..5ac82e625e81 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1079,6 +1079,10 @@ let
         emms-player-simple-mpv = ignoreCompilationError super.emms-player-simple-mpv;
         emms-player-mpv-jp-radios = ignoreCompilationError super.emms-player-mpv-jp-radios;
 
+        # missing optional dependencies
+        # https://github.com/isamert/empv.el/pull/96
+        empv = addPackageRequires super.empv [ self.hydra ];
+
         enotify = ignoreCompilationError super.enotify; # elisp error
 
         # https://github.com/leathekd/ercn/issues/6
