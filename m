From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] emacsPackages.mu4e: add linj to maintainers
Date: Sun, 15 Sep 2024 21:18:48 +0000
Message-ID: <342147.patch.8acaf55d0aca@nixpkgs.nixlore.dev>
In-Reply-To: <342147@nixpkgs.nixlore.dev>
References: <342147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342147/commits/8acaf55d0aca15edf7ba210cd057e5d053e75cca
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../emacs/elisp-packages/manual-packages/mu4e/package.nix  | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/package.nix
index 5fed9635536e..b1c378cf31c4 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/mu4e/package.nix
@@ -1,4 +1,8 @@
-{ elpaBuild, mu }:
+{
+  lib,
+  elpaBuild,
+  mu,
+}:
 
 elpaBuild {
   pname = "mu4e";
@@ -26,5 +30,6 @@ elpaBuild {
 
   meta = removeAttrs mu.meta [ "mainProgram" ] // {
     description = "Full-featured e-mail client";
+    maintainers = mu.meta.maintainers ++ (with lib.maintainers; [ linj ]);
   };
 }
