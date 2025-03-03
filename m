From: "Brian Leung" <leungbk@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] emacs: handle specially-named tree-sitter grammars
Date: Mon, 03 Mar 2025 09:18:41 +0000
Message-ID: <386652.patch.e3745713d325@nixpkgs.nixlore.dev>
In-Reply-To: <386652@nixpkgs.nixlore.dev>
References: <386652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386652/commits/e3745713d32580797fa504543cc303ba015cd186
X-GitHub-Login: bluesheeptoken
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3f5ceb251e7725fc9e521ef67a901c6de49421e5)
---
 .../manual-packages/treesit-grammars/package.nix            | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/treesit-grammars/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/treesit-grammars/package.nix
index 30a536e3d4e5..d38046fe571a 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/treesit-grammars/package.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/treesit-grammars/package.nix
@@ -3,7 +3,11 @@
 let
   libExt = pkgs.stdenv.hostPlatform.extensions.sharedLibrary;
   grammarToAttrSet = drv: {
-    name = "lib/lib${lib.strings.removeSuffix "-grammar" (lib.strings.getName drv)}${libExt}";
+    name = "lib/lib${
+      lib.strings.replaceStrings [ "_" ] [ "-" ] (
+        lib.strings.removeSuffix "-grammar" (lib.strings.getName drv)
+      )
+    }${libExt}";
     path = "${drv}/parser";
   };
 
