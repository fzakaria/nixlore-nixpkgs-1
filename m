From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] llvm: add loongarch64 to supported architectures
Date: Sun, 01 Sep 2024 20:44:29 +0000
Message-ID: <338889.patch.b9f422b95aa9@nixpkgs.nixlore.dev>
In-Reply-To: <338889@nixpkgs.nixlore.dev>
References: <338889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338889/commits/b9f422b95aa93c170e2f4f4b7fd97c141cd4c4dd
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/llvm/common/common-let.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/llvm/common/common-let.nix b/pkgs/development/compilers/llvm/common/common-let.nix
index 6ee05b80c446..f87af997361c 100644
--- a/pkgs/development/compilers/llvm/common/common-let.nix
+++ b/pkgs/development/compilers/llvm/common/common-let.nix
@@ -22,7 +22,8 @@ rec {
       lib.platforms.wasi ++
       lib.platforms.x86 ++
       lib.optionals (lib.versionAtLeast release_version "7") lib.platforms.riscv ++
-      lib.optionals (lib.versionAtLeast release_version "14") lib.platforms.m68k;
+      lib.optionals (lib.versionAtLeast release_version "14") lib.platforms.m68k ++
+      lib.optionals (lib.versionAtLeast release_version "16") lib.platforms.loongarch64;
   };
 
   releaseInfo =
