From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacsPackages.llvm-mode: use files to select needed files
Date: Tue, 16 Jul 2024 14:57:42 +0000
Message-ID: <327676.patch.e20bad2971fe@nixpkgs.nixlore.dev>
In-Reply-To: <327676@nixpkgs.nixlore.dev>
References: <327676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327676/commits/e20bad2971fed81e5257265de8eb9b75f16fc254
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old way does not work if src is not a directory.  The new way is
more robust.
---
 .../elisp-packages/manual-packages/llvm-mode/default.nix   | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/llvm-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/llvm-mode/default.nix
index 4938f2d98be1..9fef79b3312d 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/llvm-mode/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/llvm-mode/default.nix
@@ -2,9 +2,12 @@
 
 melpaBuild {
   pname = "llvm-mode";
-  inherit (llvmPackages.llvm) version;
+  inherit (llvmPackages.llvm) src version;
 
-  src = "${llvmPackages.llvm.src}/llvm/utils/emacs";
+  files = ''
+    ("llvm/utils/emacs/*.el"
+     "llvm/utils/emacs/README")
+  '';
 
   meta = {
     inherit (llvmPackages.llvm.meta) homepage license;
