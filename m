From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] emacs: add elisp package override helper mkHome
Date: Mon, 16 Sep 2024 05:41:00 +0000
Message-ID: <342212.patch.e623501bd143@nixpkgs.nixlore.dev>
In-Reply-To: <342212@nixpkgs.nixlore.dev>
References: <342212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342212/commits/e623501bd1434334c124812557a35ac737105513
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some packages, such as auctex[1], need a writable $HOME when being
compiled.

[1]: https://hydra.nixos.org/build/271252219/nixlog/1
---
 .../emacs/elisp-packages/lib-override-helper.nix       | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/lib-override-helper.nix b/pkgs/applications/editors/emacs/elisp-packages/lib-override-helper.nix
index 74d185641e3d..fb1f412299f7 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/lib-override-helper.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/lib-override-helper.nix
@@ -25,4 +25,14 @@ rec {
         broken = true;
       };
     });
+
+  mkHome =
+    pkg:
+    pkg.overrideAttrs (previousAttrs: {
+      preInstall =
+        ''
+          HOME=$(mktemp -d)
+        ''
+        + previousAttrs.preInstall or "";
+    });
 }
