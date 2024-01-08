From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.clang_complete, vimPlugins.clighter8: use default `llvmPackages`
Date: Mon, 08 Jan 2024 10:28:32 +0000
Message-ID: <279576.patch.daa39ba17bb4@nixpkgs.nixlore.dev>
In-Reply-To: <279576@nixpkgs.nixlore.dev>
References: <279576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/279576/commits/daa39ba17bb41a6842df5aa9db450f79898e738d
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Old `llvmPackages_6` has only two users in `nixpkgs`. It has a few
issues like incomplete support for building `pkgsLLVM.clang_6`. It would
be nice to remove `llvmPackages_6` frm `nixpkgs`.

Let's switch `vimPlugins` to a default `llvmPackages`. `clang_complete`
should work as is. Don't know about `clighter8`.
---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d2a0095f6243..fb2a1e68f476 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -41266,7 +41266,6 @@ with pkgs;
   vimUtils = callPackage ../applications/editors/vim/plugins/vim-utils.nix { };
 
   vimPlugins = recurseIntoAttrs (callPackage ../applications/editors/vim/plugins {
-    llvmPackages = llvmPackages_6;
     luaPackages = lua51Packages;
   });
 
