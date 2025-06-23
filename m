From: "Peter Collingbourne" <peter@pcc.me.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnat-bootstrap: remove ld binaries
Date: Mon, 23 Jun 2025 05:06:38 +0000
Message-ID: <419162.patch.9498fb083ca2@nixpkgs.nixlore.dev>
In-Reply-To: <419162@nixpkgs.nixlore.dev>
References: <419162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/419162/commits/9498fb083ca2248aeb80cceb70fdf516f6c77190
X-GitHub-Login: pcc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After #400734 the path to the binutils wrapper is no longer passed via
-B and is instead passed via $PATH. This had the following consequences
for gnat-bootstrap:

- GCC appends $prefix/$triple/bin to collect2's $COMPILER_PATH, which
  is where gnat-bootstrap's bundled linker binary is installed. For
  normal gcc packages, this has no impact on linker selection because
  binutils and gcc are installed to separate prefixes.
- -B paths are also added to $COMPILER_PATH but they appear before
  $prefix/$triple/bin. This meant that gnat-bootstrap's collect2 would
  find the binutils wrapper before #400734.
- collect2 searches for the linker on $PATH but only after failing to
  find it on $COMPILER_PATH. Because #400734 caused the binutils wrapper
  path to be removed from $COMPILER_PATH while the bundled linker on
  $prefix/$triple/bin was still present, gnat-bootstrap started finding
  the bundled linker on $COMPILER_PATH after #400734.

The bundled ld binaries should not be used by builds utilizing
gnat-bootstrap because we need our binutils wrappers to be used so that
RPATH is set correctly. The ld binaries are unused as far as I'm aware,
so remove them from the package so that collect2 finds the binutils
wrapper on $PATH.
---
 pkgs/development/compilers/gnat-bootstrap/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/gnat-bootstrap/default.nix b/pkgs/development/compilers/gnat-bootstrap/default.nix
index 4e54e78ba904..09e0b82dd398 100644
--- a/pkgs/development/compilers/gnat-bootstrap/default.nix
+++ b/pkgs/development/compilers/gnat-bootstrap/default.nix
@@ -185,6 +185,10 @@ stdenv.mkDerivation (
       # other bytes.
       + ''
         sed -i "s,/usr/bin/sed,sed\x00\x00\x00\x00\x00\x00\x00\x00\x00," libexec/gcc/${upstreamTriplet}/${gccVersion}/install-tools/fixincl
+      ''
+      # Make sure that collect2 finds binutils-wrapper instead of the included ld binary.
+      + ''
+        rm -f bin/ld ${upstreamTriplet}/bin/ld
       '';
 
     installPhase =
