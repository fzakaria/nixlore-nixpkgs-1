From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvmPackages_16.llvm: actually enable libLLVMGold.so
Date: Tue, 30 Jan 2024 23:17:16 +0000
Message-ID: <285116.patch.1cad29a6903f@nixpkgs.nixlore.dev>
In-Reply-To: <285116@nixpkgs.nixlore.dev>
References: <285116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/285116/commits/1cad29a6903f06f07d25bb2663dca6822252ea04
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As noted in 3e8355df84c7352c908bfbe3ac0231c9d6ea24a2, this seems to be
unproblematic. If we keep this disabled, it is unfortunately not
possible to do PGO with the default clang stdenv on GNU platforms.
---
 pkgs/development/compilers/llvm/common/llvm/default.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/llvm/default.nix b/pkgs/development/compilers/llvm/common/llvm/default.nix
index c6ec154d865d..0716453c34c9 100644
--- a/pkgs/development/compilers/llvm/common/llvm/default.nix
+++ b/pkgs/development/compilers/llvm/common/llvm/default.nix
@@ -14,7 +14,9 @@
 , python3
 , python3Packages
 , libffi
-, enableGoldPlugin ? (lib.versions.major release_version != "16" && libbfd.hasPluginAPI)
+  # TODO: Can this memory corruption bug still occur?
+  # <https://github.com/llvm/llvm-project/issues/61350>
+, enableGoldPlugin ? libbfd.hasPluginAPI
 , libbfd
 , libpfm
 , libxml2
