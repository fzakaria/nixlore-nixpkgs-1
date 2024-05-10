From: "Coutinho de Souza" <dev@onemoresuza.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] hare: fix x86_64 make flags and remove `CC`
Date: Fri, 10 May 2024 21:54:17 +0000
Message-ID: <310688.patch.3809df22336e@nixpkgs.nixlore.dev>
In-Reply-To: <310688@nixpkgs.nixlore.dev>
References: <310688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/310688/commits/3809df22336e8d6adc5ca6447d3f512199333c01
X-GitHub-Login: onemoresuza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove `CC` since it is not used.

Capitalize x86_64 (from `x86_64` to `X86_64`) to embed their values on
the binary.

Patch the `hare` command so that it has the `-v` option for the
`version` subcommand. With it, is much easier to check the paths of the
toolchains, since we do not need to rely on:
`strings <path-to-hare-binary> | grep <toolchain-path>`
---
 pkgs/by-name/ha/hare/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ha/hare/package.nix b/pkgs/by-name/ha/hare/package.nix
index 53067ef37885..a798cc46819c 100644
--- a/pkgs/by-name/ha/hare/package.nix
+++ b/pkgs/by-name/ha/hare/package.nix
@@ -99,6 +99,11 @@ stdenv.mkDerivation (finalAttrs: {
     # Don't build haredoc since it uses the build `hare` bin, which breaks
     # cross-compilation.
     ./002-dont-build-haredoc.patch
+    # Display toolchains when using `hare version -v`.
+    (fetchpatch {
+      url = "https://git.sr.ht/~sircmpwn/hare/commit/e35f2284774436f422e06f0e8d290b173ced1677.patch";
+      hash = "sha256-A59bGO/9tOghV8/MomTxd8xRExkHVdoMom2d+HTfQGg=";
+    })
   ];
 
   nativeBuildInputs = [
@@ -122,7 +127,6 @@ stdenv.mkDerivation (finalAttrs: {
       "ARCH=${arch}"
       "VERSION=${finalAttrs.version}-nixpkgs"
       "QBEFLAGS=-t${qbePlatform}"
-      "CC=${stdenv.cc.targetPrefix}cc"
       "AS=${stdenv.cc.targetPrefix}as"
       "LD=${stdenv.cc.targetPrefix}ld"
       # Strip the variable of an empty $(SRCDIR)/hare/third-party, since nix does
@@ -136,9 +140,9 @@ stdenv.mkDerivation (finalAttrs: {
       "AARCH64_AS=${embeddedOnBinaryTools.aarch64.as}"
       "AARCH64_CC=${embeddedOnBinaryTools.aarch64.cc}"
       "AARCH64_LD=${embeddedOnBinaryTools.aarch64.ld}"
-      "x86_64_AS=${embeddedOnBinaryTools.x86_64.as}"
-      "x86_64_CC=${embeddedOnBinaryTools.x86_64.cc}"
-      "x86_64_LD=${embeddedOnBinaryTools.x86_64.ld}"
+      "X86_64_AS=${embeddedOnBinaryTools.x86_64.as}"
+      "X86_64_CC=${embeddedOnBinaryTools.x86_64.cc}"
+      "X86_64_LD=${embeddedOnBinaryTools.x86_64.ld}"
     ];
 
   enableParallelBuilding = true;
