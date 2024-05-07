From: "Michael Bishop" <cleverca22@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] fix a recent bug, and switch to rv32ima
Date: Tue, 07 May 2024 17:20:11 +0000
Message-ID: <309896.patch.05e622c5cce7@nixpkgs.nixlore.dev>
In-Reply-To: <309896@nixpkgs.nixlore.dev>
References: <309896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/309896/commits/05e622c5cce743b1a80b2a3ca9d019225cadd986
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix              | 7 +++++++
 pkgs/by-name/uc/uclibc-ng/package.nix | 1 +
 2 files changed, 8 insertions(+)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 69ccd705e558..3924af3152f9 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -137,6 +137,13 @@ rec {
   riscv32-nommu = {
     config = "riscv32-unknown-linux-uclibc";
     libc = "uclibc";
+    gcc.arch = "rv32ima";
+    gcc.abi = "ilp32";
+  };
+
+  riscv32-nommu-musl = {
+    config = "riscv32-unknown-linux-musl";
+    libc = "musl";
   };
 
   mips64-embedded = {
diff --git a/pkgs/by-name/uc/uclibc-ng/package.nix b/pkgs/by-name/uc/uclibc-ng/package.nix
index b7573f511cdf..ca5ea0a3459e 100644
--- a/pkgs/by-name/uc/uclibc-ng/package.nix
+++ b/pkgs/by-name/uc/uclibc-ng/package.nix
@@ -102,6 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # 'ftw' needed to build acl, a coreutils dependency
   configurePhase = ''
+    cp libc/sysdeps/linux/riscv64/crt1.S libc/sysdeps/linux/riscv32/crt1.S
     #rm libc/sysdeps/linux/common/adjtimex.c
     #rm libc/sysdeps/linux/common/clock_adjtime.c
     make defconfig
