From: "thielema" <git@henning-thielemann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update configuration-common.nix - llvm-ffi should use LLVM-16
Date: Wed, 27 Dec 2023 09:36:57 +0000
Message-ID: <277069.patch.d02bc872d98e@nixpkgs.nixlore.dev>
In-Reply-To: <277069@nixpkgs.nixlore.dev>
References: <277069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277069/commits/d02bc872d98e4ddb35346d61ccf8ec1d03513e20
X-GitHub-Login: thielema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 7c3e26c96528..b33ebe142084 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2739,7 +2739,7 @@ self: super: {
   tomland = doJailbreak super.tomland;
 
   llvm-ffi = super.llvm-ffi.override {
-    LLVM = pkgs.llvmPackages_13.libllvm;
+    LLVM = pkgs.llvmPackages_16.libllvm;
   };
 
   # libfuse3 fails to mount fuse file systems within the build environment
