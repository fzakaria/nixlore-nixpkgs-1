From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxManualConfig: add rustfmt to avoid warnings during build
Date: Mon, 10 Feb 2025 12:14:40 +0000
Message-ID: <380880.patch.2cbed8d213c7@nixpkgs.nixlore.dev>
In-Reply-To: <380880@nixpkgs.nixlore.dev>
References: <380880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380880/commits/2cbed8d213c7e4c8fdb5fda2ce2b1af86c57d836
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The kernel build apparently uses rustfmt during build, causing warnings
when it cannot find it. Adding rustfmt to the deps avoids these
warnings.
---
 pkgs/os-specific/linux/kernel/manual-config.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/manual-config.nix b/pkgs/os-specific/linux/kernel/manual-config.nix
index e7f9f38537b2..fb7871b44952 100644
--- a/pkgs/os-specific/linux/kernel/manual-config.nix
+++ b/pkgs/os-specific/linux/kernel/manual-config.nix
@@ -1,7 +1,7 @@
 { lib, stdenv, buildPackages, runCommand, nettools, bc, bison, flex, perl, rsync, gmp, libmpc, mpfr, openssl
 , cpio, elfutils, hexdump, zstd, python3Minimal, zlib, pahole, kmod, ubootTools
 , fetchpatch
-, rustc, rust-bindgen, rustPlatform
+, rustc, rust-bindgen, rustPlatform, rustfmt,
 }:
 
 let
@@ -125,7 +125,7 @@ let
         (buildPackages.deterministic-uname.override { inherit modDirVersion; })
       ]
       ++ optional (lib.versionAtLeast version "5.13") zstd
-      ++ optionals withRust [ rustc rust-bindgen ]
+      ++ optionals withRust [ rustc rust-bindgen rustfmt ]
       ;
 
     in (optionalAttrs isModular { outputs = [ "out" "dev" ]; }) // {
@@ -160,7 +160,7 @@ let
         hexdump
       ] ++ optional  needsUbootTools ubootTools
         ++ optionals (lib.versionAtLeast version "5.2")  [ cpio pahole zlib ]
-        ++ optionals withRust [ rustc rust-bindgen ];
+        ++ optionals withRust [ rustc rust-bindgen rustfmt ];
 
       RUST_LIB_SRC = lib.optionalString withRust rustPlatform.rustLibSrc;
 
