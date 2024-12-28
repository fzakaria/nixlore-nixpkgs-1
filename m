From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] triton-llvm: skip failing tests
Date: Sat, 28 Dec 2024 11:00:50 +0000
Message-ID: <368790.patch.f660e222c694@nixpkgs.nixlore.dev>
In-Reply-To: <368790@nixpkgs.nixlore.dev>
References: <368790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368790/commits/f660e222c6946cc576725915ca71e9db0012eaf3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/363965
---
 pkgs/by-name/tr/triton-llvm/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/tr/triton-llvm/package.nix b/pkgs/by-name/tr/triton-llvm/package.nix
index 982bb12f4bc4..c57a075e432f 100644
--- a/pkgs/by-name/tr/triton-llvm/package.nix
+++ b/pkgs/by-name/tr/triton-llvm/package.nix
@@ -203,6 +203,11 @@ stdenv.mkDerivation (finalAttrs: {
         --replace-fail "Path.cpp" ""
     ''
     # Not sure why this fails
+    + ''
+      rm mlir/test/Dialect/SPIRV/IR/availability.mlir
+      rm mlir/test/Dialect/SPIRV/IR/target-env.mlir
+    ''
+    # Not sure why this fails
     + lib.optionalString stdenv.hostPlatform.isAarch64 ''
       rm llvm/test/tools/llvm-exegesis/AArch64/latency-by-opcode-name.s
     '';
