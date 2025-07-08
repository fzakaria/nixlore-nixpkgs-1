From: "Katalin Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] releaseTools: remove binaryTarball
Date: Tue, 08 Jul 2025 01:26:28 +0000
Message-ID: <423355.patch.1d81a42257f1@nixpkgs.nixlore.dev>
In-Reply-To: <423355@nixpkgs.nixlore.dev>
References: <423355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/423355/commits/1d81a42257f1dd517e446901c8a84d23fab413e0
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Undocumented, unmaintained and unused.
---
 doc/release-notes/rl-2511.section.md          |  2 +-
 pkgs/build-support/release/binary-tarball.nix | 84 -------------------
 pkgs/build-support/release/default.nix        | 10 +--
 3 files changed, 2 insertions(+), 94 deletions(-)
 delete mode 100644 pkgs/build-support/release/binary-tarball.nix

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 9b278d0a3ffc..d9bf6da4436f 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -166,7 +166,7 @@
 
 - `deabbeef` no longer support `gtk2`.
 
-- `debBuild`, `rpmBuild` and `mvnBuild` in `releaseTools` have been removed.
+- `debBuild`, `rpmBuild`, `mvnBuild` and `binaryTarball` in `releaseTools` have been removed.
 
 - `tooling-language-server` has been renamed to `deputy` (both the package and binary), following the rename of the upstream project.
 
diff --git a/pkgs/build-support/release/binary-tarball.nix b/pkgs/build-support/release/binary-tarball.nix
deleted file mode 100644
index 35badccc36cb..000000000000
--- a/pkgs/build-support/release/binary-tarball.nix
+++ /dev/null
@@ -1,84 +0,0 @@
-/*
-  This function builds a binary tarball.  The resulting binaries are
-  usually only useful if they are don't have any runtime dependencies
-  on any paths in the Nix store, since those aren't distributed in
-  the tarball.  For instance, the binaries should be statically
-  linked: they can't depend on dynamic libraries in the store
-  (including Glibc).
-
-  The binaries are built and installed with a prefix of /usr/local by
-  default.  They are installed by setting DESTDIR to a temporary
-  directory, so the Makefile of the package should support DESTDIR.
-*/
-
-{
-  src,
-  lib,
-  stdenv,
-  name ? "binary-tarball",
-  ...
-}@args:
-
-stdenv.mkDerivation (
-
-  {
-    # Also run a `make check'.
-    doCheck = true;
-
-    showBuildStats = true;
-
-    prefix = "/usr/local";
-
-    postPhases = [ "finalPhase" ];
-  }
-
-  // args
-  //
-
-    {
-      name = name + (lib.optionalString (src ? version) "-${src.version}");
-
-      postHook = ''
-        mkdir -p $out/nix-support
-        echo "$system" > $out/nix-support/system
-        . ${./functions.sh}
-
-        origSrc=$src
-        src=$(findTarball $src)
-
-        if test -e $origSrc/nix-support/hydra-release-name; then
-            releaseName=$(cat $origSrc/nix-support/hydra-release-name)
-        fi
-
-        installFlagsArray=(DESTDIR=$TMPDIR/inst)
-
-        # Prefix hackery because of a bug in stdenv (it tries to `mkdir
-        # $prefix', which doesn't work due to the DESTDIR).
-        prependToVar configureFlags "--prefix=$prefix"
-        dontAddPrefix=1
-        prefix=$TMPDIR/inst$prefix
-      '';
-
-      doDist = true;
-
-      distPhase = ''
-        mkdir -p $out/tarballs
-        tar cvfj $out/tarballs/''${releaseName:-binary-dist}.tar.bz2 -C $TMPDIR/inst .
-      '';
-
-      finalPhase = ''
-        for i in $out/tarballs/*; do
-            echo "file binary-dist $i" >> $out/nix-support/hydra-build-products
-        done
-
-        # Propagate the release name of the source tarball.  This is
-        # to get nice package names in channels.
-        test -n "$releaseName" && (echo "$releaseName" >> $out/nix-support/hydra-release-name)
-      '';
-
-      meta = (lib.optionalAttrs (args ? meta) args.meta) // {
-        description = "Build of a generic binary distribution";
-      };
-
-    }
-)
diff --git a/pkgs/build-support/release/default.nix b/pkgs/build-support/release/default.nix
index 50b85fc50c2c..d84bb57da0dc 100644
--- a/pkgs/build-support/release/default.nix
+++ b/pkgs/build-support/release/default.nix
@@ -21,6 +21,7 @@ let
 in
 
 rec {
+  binaryTarball = throw "removed (8 Jul 2025)";
   debBuild = throw "removed (8 Jul 2025)";
   mvnBuild = throw "removed (8 Jul 2025)";
   rpmBuild = throw "removed (8 Jul 2025)";
@@ -42,15 +43,6 @@ rec {
 
   makeSourceTarball = sourceTarball; # compatibility
 
-  binaryTarball =
-    args:
-    import ./binary-tarball.nix (
-      {
-        inherit lib stdenv;
-      }
-      // args
-    );
-
   nixBuild =
     args:
     import ./nix-build.nix (
