From: "stove" <stove@rivosinc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gcc: don't use --with-cpu on riscv targets
Date: Tue, 14 May 2024 23:44:35 +0000
Message-ID: <311792.patch.3b12d88b4e5a@nixpkgs.nixlore.dev>
In-Reply-To: <311792@nixpkgs.nixlore.dev>
References: <311792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311792/commits/3b12d88b4e5a2299da70cda35bd56f0e75643879
X-GitHub-Login: picostove
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

--with-cpu isn't supported on riscv-* targets, and causes an error
at configure time:

 > This target does not support --with-cpu.
 > Valid --with options are: abi arch tune riscv_attribute isa_spec

Note that gcc.cpu is still valid as an argument to -mcpu at runtime.

Tested with:

{
  nixpkgs ? import ./default.nix,
}: let
  pkgs = nixpkgs {
    crossSystem = {
      config = "riscv64-unknown-linux-gnu";
      gcc.cpu = "sifive-u54";
    };
  };
in
  pkgs.hello
---
 pkgs/development/compilers/gcc/common/platform-flags.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/gcc/common/platform-flags.nix b/pkgs/development/compilers/gcc/common/platform-flags.nix
index cc6a67d64057..266cf53efbc5 100644
--- a/pkgs/development/compilers/gcc/common/platform-flags.nix
+++ b/pkgs/development/compilers/gcc/common/platform-flags.nix
@@ -9,7 +9,7 @@ in lib.concatLists [
   # --with-arch= is unknown flag on x86_64 and aarch64-darwin.
   (lib.optional (!targetPlatform.isx86_64 && !isAarch64Darwin && p ? arch) "--with-arch=${p.arch}")
   # --with-cpu on aarch64-darwin fails with "Unknown cpu used in --with-cpu=apple-a13".
-  (lib.optional (!isAarch64Darwin && p ? cpu) "--with-cpu=${p.cpu}")
+  (lib.optional (!isAarch64Darwin && !targetPlatform.isRiscV && p ? cpu) "--with-cpu=${p.cpu}")
   (lib.optional (p ? abi) "--with-abi=${p.abi}")
   (lib.optional (p ? fpu) "--with-fpu=${p.fpu}")
   (lib.optional (p ? float) "--with-float=${p.float}")
