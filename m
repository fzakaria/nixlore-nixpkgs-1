From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs.pkgs.llvm-mode: replace trivialBuild with melpaBuild
Date: Tue, 16 Jul 2024 02:58:38 +0000
Message-ID: <327526.patch.0ffc09a73eff@nixpkgs.nixlore.dev>
In-Reply-To: <327526@nixpkgs.nixlore.dev>
References: <327526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/327526/commits/0ffc09a73eff3a3c725c77e6223fceed288fbd07
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Related: https://github.com/NixOS/nixpkgs/issues/278925

There are three major modes inside this package.  Ideally, we should
split it into three packages.  However, to keep backward
compatibility, it is not split.
---
 .../manual-packages/llvm-mode/default.nix            | 12 ++++--------
 1 file changed, 4 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/llvm-mode/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/llvm-mode/default.nix
index 02fec5ef7f72..4938f2d98be1 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/llvm-mode/default.nix
+++ b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/llvm-mode/default.nix
@@ -1,14 +1,10 @@
-{ trivialBuild
-, llvmPackages
-}:
+{ melpaBuild, llvmPackages }:
 
-trivialBuild {
+melpaBuild {
   pname = "llvm-mode";
-  inherit (llvmPackages.llvm) src version;
+  inherit (llvmPackages.llvm) version;
 
-  postUnpack = ''
-    sourceRoot="$sourceRoot/llvm/utils/emacs"
-  '';
+  src = "${llvmPackages.llvm.src}/llvm/utils/emacs";
 
   meta = {
     inherit (llvmPackages.llvm.meta) homepage license;
