From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/40] haskellPackages.llvm-codegen: provide LLVM 17
Date: Fri, 25 Oct 2024 12:12:55 +0000
Message-ID: <351154.patch.c079b152c1f5@nixpkgs.nixlore.dev>
In-Reply-To: <351154@nixpkgs.nixlore.dev>
References: <351154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/351154/commits/c079b152c1f50b767da8b5d488f2e0b3d37a7710
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-nix.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index f6e2ad0755c1..3480076bb178 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -185,6 +185,11 @@ self: super: builtins.intersectAttrs super {
     '';
   }) super.nvvm;
 
+  # Doesn't declare LLVM dependency, needs llvm-config
+  llvm-codegen = addBuildTools [
+    pkgs.llvmPackages_17.llvm.dev # for native llvm-config
+  ] super.llvm-codegen;
+
   # hledger* overrides
   inherit (
     let
