From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linux: fix build error with llvm
Date: Fri, 26 Jul 2024 01:42:28 +0000
Message-ID: <330048.patch.b8861ebcb1c7@nixpkgs.nixlore.dev>
In-Reply-To: <330048@nixpkgs.nixlore.dev>
References: <330048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/330048/commits/b8861ebcb1c76784e7bb81c2b30f3525798401de
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/manual-config.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index 5f20d14137c4..568913c1d3b1 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -1,6 +1,6 @@
 { lib, stdenv, buildPackages, runCommand, nettools, bc, bison, flex, perl, rsync, gmp, libmpc, mpfr, openssl
 , cpio, elfutils, hexdump, zstd, python3Minimal, zlib, pahole, kmod, ubootTools
-, fetchpatch
+, fetchpatch, fetchurl
 , rustc, rust-bindgen, rustPlatform
 }:
 
@@ -178,6 +178,14 @@ let
           (fetchpatch {
             url = "https://git.kernel.org/pub/scm/linux/kernel/git/powerpc/linux.git/patch/?id=d9e5c3e9e75162f845880535957b7fd0b4637d23";
             hash = "sha256-bBOyJcP6jUvozFJU0SPTOf3cmnTQ6ZZ4PlHjiniHXLU=";
+          })
+        # Fix linker related errors when using LLVM on x86_64.
+        ++ optional (lib.versionAtLeast version "6.6" &&
+                    stdenv.cc.bintools.isLLVM &&
+                    stdenv.targetPlatform.isx86_64)
+          (fetchurl {
+            url = "https://lore.kernel.org/all/20240208012057.2754421-2-yshuiv7@gmail.com/t.mbox.gz";
+            hash = "sha256-Am8ayonHRhrWTqx0L8TEWw1VPQmSU57S7mjKFTn9Nu4=";
           });
 
       postPatch = ''
