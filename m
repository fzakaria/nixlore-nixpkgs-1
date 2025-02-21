From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zlib-ng: fix build on FreeBSD
Date: Fri, 21 Feb 2025 19:09:51 +0000
Message-ID: <384014.patch.2561e37d0e04@nixpkgs.nixlore.dev>
In-Reply-To: <384014@nixpkgs.nixlore.dev>
References: <384014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384014/commits/2561e37d0e043735cfe54d6c3574c010e445e8a2
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zl/zlib-ng/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/zl/zlib-ng/package.nix b/pkgs/by-name/zl/zlib-ng/package.nix
index 70935d20f519..86c6ccd48e8a 100644
--- a/pkgs/by-name/zl/zlib-ng/package.nix
+++ b/pkgs/by-name/zl/zlib-ng/package.nix
@@ -32,6 +32,12 @@ stdenv.mkDerivation rec {
     pkg-config
   ];
 
+  env = lib.optionalAttrs stdenv.hostPlatform.isFreeBSD {
+    # This can be removed when we switch to libcxx from llvm 20
+    # https://github.com/llvm/llvm-project/pull/122361
+    NIX_CFLAGS_COMPILE = "-D_XOPEN_SOURCE=700";
+  };
+
   buildInputs = [ gtest ];
 
   cmakeFlags = [
