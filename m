From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] the x86->rv32 cross compile incorrectly used the x86 defconfig, doing the same on aarch64 breaks the build, but there is no rv32 defconfig
Date: Tue, 07 May 2024 17:20:21 +0000
Message-ID: <309896.patch.fb8d5026b74b@nixpkgs.nixlore.dev>
In-Reply-To: <309896@nixpkgs.nixlore.dev>
References: <309896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309896/commits/fb8d5026b74b12d7e6d517f816e819feda0c4fe9
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uc/uclibc-ng/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/uc/uclibc-ng/package.nix b/pkgs/by-name/uc/uclibc-ng/package.nix
index 620c24bcd9ad..94effa9513a0 100644
--- a/pkgs/by-name/uc/uclibc-ng/package.nix
+++ b/pkgs/by-name/uc/uclibc-ng/package.nix
@@ -105,7 +105,7 @@ stdenv.mkDerivation (finalAttrs: {
     cp libc/sysdeps/linux/riscv64/crt1.S libc/sysdeps/linux/riscv32/crt1.S
     #rm libc/sysdeps/linux/common/adjtimex.c
     #rm libc/sysdeps/linux/common/clock_adjtime.c
-    make defconfig
+    make defconfig ARCH=x86_64 # TODO, FIXME
     ${configParser}
     cat << EOF | parseconfig
     ${nixConfig}
