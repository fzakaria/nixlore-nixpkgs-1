From: "stove" <stove@rivosinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] clang: set passthru langC and langCC
Date: Fri, 21 Mar 2025 20:33:27 +0000
Message-ID: <391942.patch.50efc3056c26@nixpkgs.nixlore.dev>
In-Reply-To: <391942@nixpkgs.nixlore.dev>
References: <391942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391942/commits/50efc3056c26d94928bfa21a2087d3cd08d53f35
X-GitHub-Login: picostove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/clang/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index 60ae8661471e..cbd41850972d 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -212,6 +212,8 @@ let
     passthru = {
       inherit libllvm;
       isClang = true;
+      langC = true;
+      langCC = true;
       hardeningUnsupportedFlagsByTargetPlatform = targetPlatform:
         [ "fortify3" ]
         ++ lib.optional (
