From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] folly: disable tests on exotic platforms
Date: Tue, 06 May 2025 18:55:54 +0000
Message-ID: <404714.patch.9dbf4ac1cd83@nixpkgs.nixlore.dev>
In-Reply-To: <404714@nixpkgs.nixlore.dev>
References: <404714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/404714/commits/9dbf4ac1cd839018bb9ee8b392d0d70c503d001a
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/folly/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fo/folly/package.nix b/pkgs/by-name/fo/folly/package.nix
index 9f029393134f..22ba13014094 100644
--- a/pkgs/by-name/fo/folly/package.nix
+++ b/pkgs/by-name/fo/folly/package.nix
@@ -116,7 +116,13 @@ stdenv.mkDerivation (finalAttrs: {
     ]
   );
 
-  doCheck = true;
+  # https://github.com/facebook/folly/blob/main/folly/DiscriminatedPtr.h
+  # error: #error "DiscriminatedPtr is x64, arm64, ppc64 and riscv64 specific code."
+  doCheck =
+    stdenv.hostPlatform.isx86_64
+    || stdenv.hostPlatform.isAarch64
+    || stdenv.hostPlatform.isPower64
+    || stdenv.hostPlatform.isRiscV64;
 
   patches = [
     # The base template for std::char_traits has been removed in LLVM 19
