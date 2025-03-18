From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs.pkgs.ercn: only override when necessary
Date: Tue, 18 Mar 2025 14:53:24 +0000
Message-ID: <390980.patch.b8fe7de522ef@nixpkgs.nixlore.dev>
In-Reply-To: <390980@nixpkgs.nixlore.dev>
References: <390980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/390980/commits/b8fe7de522ef395c124df8035c84293b346b778c
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/emacs/elisp-packages/melpa-packages.nix             | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
index 3a5cf163e57e..dc2a8eb631b1 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/melpa-packages.nix
@@ -1093,7 +1093,7 @@ let
         enotify = ignoreCompilationError super.enotify; # elisp error
 
         # https://github.com/leathekd/ercn/issues/6
-        ercn = addPackageRequires super.ercn [ self.dash ];
+        ercn = addPackageRequiresIfOlder super.ercn [ self.dash ] "20250317.2338";
 
         # missing optional dependencies
         eval-in-repl = addPackageRequires super.eval-in-repl (
