From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] darwin.copyfile: remove old bootstrap tools workaround
Date: Fri, 07 Mar 2025 20:18:12 +0000
Message-ID: <388016.patch.83ee31f34864@nixpkgs.nixlore.dev>
In-Reply-To: <388016@nixpkgs.nixlore.dev>
References: <388016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/388016/commits/83ee31f348641cc2526fe8952fa1794d65afb639
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version of `clang` in the bootstrap tools now supports C23 empty
initializers.
---
 .../darwin/apple-source-releases/copyfile/package.nix         | 4 ----
 1 file changed, 4 deletions(-)

diff --git a/pkgs/os-specific/darwin/apple-source-releases/copyfile/package.nix b/pkgs/os-specific/darwin/apple-source-releases/copyfile/package.nix
index 1edde5a1d8c6..b2c02c05e624 100644
--- a/pkgs/os-specific/darwin/apple-source-releases/copyfile/package.nix
+++ b/pkgs/os-specific/darwin/apple-source-releases/copyfile/package.nix
@@ -78,10 +78,6 @@ mkAppleDerivation {
         --replace-fail '__ptrcheck_abi_assume_single()' "" \
         --replace-fail '__unsafe_indexable' ""
     done
-
-    # clang 16 does not support C23 empty initializers. This can be removed once the bootstrap tools are updated.
-    substituteInPlace copyfile.c \
-      --replace-fail 'filesec_t fsec_tmp = {};' 'filesec_t fsec_tmp = {0};'
   '';
 
   env.NIX_CFLAGS_COMPILE = "-I${privateHeaders}/include";
