From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/16] gcc: do not reset ld flags when setting dynamic linker
Date: Sun, 26 May 2024 19:09:40 +0000
Message-ID: <314920.patch.c040cc9c5e06@nixpkgs.nixlore.dev>
In-Reply-To: <314920@nixpkgs.nixlore.dev>
References: <314920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/314920/commits/c040cc9c5e06c89c23513517009d0adbffc98cee
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change supresses error when
$bintools/nix-support/libc-ldflags-before file does not exist and also
avoids resetting ld flags when setting dynamic linker (this seems to be
the correct behavior and doesn’t look like it breaks anything else).
---
 pkgs/development/compilers/gcc/common/builder.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index 9a254ef59c02..854f27bdd901 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -63,9 +63,12 @@ originalAttrs: (stdenv.mkDerivation (finalAttrs: originalAttrs // {
             if [[ -e "''${!curBintools}/nix-support/orig-libc" ]]; then
                 # Figure out what extra flags when linking to pass to the gcc
                 # compilers being generated to make sure that they use our libc.
-                extraLDFlags=($(< "''${!curBintools}/nix-support/libc-ldflags") $(< "''${!curBintools}/nix-support/libc-ldflags-before" || true))
+                extraLDFlags=($(< "''${!curBintools}/nix-support/libc-ldflags"))
+                if [ -e "''${!curBintools}/nix-support/libc-ldflags-before" ]; then
+                    extraLDFlags+=($(< "''${!curBintools}/nix-support/libc-ldflags-before"))
+                fi
                 if [ -e ''${!curBintools}/nix-support/ld-set-dynamic-linker ]; then
-                    extraLDFlags=-dynamic-linker=$(< ''${!curBintools}/nix-support/dynamic-linker)
+                    extraLDFlags+=(-dynamic-linker=$(< ''${!curBintools}/nix-support/dynamic-linker))
                 fi
 
                 # The path to the Libc binaries such as `crti.o'.
