From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreboot-toolchain: Move package definition into by-name structure
Date: Sun, 26 Jan 2025 00:42:20 +0000
Message-ID: <376844.patch.db0198c767ba@nixpkgs.nixlore.dev>
In-Reply-To: <376844@nixpkgs.nixlore.dev>
References: <376844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/376844/commits/db0198c767ba59bd4da1ecb5e4bbb77ccb283c8e
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 .../by-name/co/coreboot-toolchain/package.nix | 106 ++++++++++++++++++
 pkgs/by-name/co/coreboot-toolchain/stable.nix |  52 +++++++++
 pkgs/by-name/co/coreboot-toolchain/update.sh  |  38 +++++++
 .../tools/misc/coreboot-toolchain/default.nix | 106 ------------------
 .../tools/misc/coreboot-toolchain/stable.nix  |  52 ---------
 .../tools/misc/coreboot-toolchain/update.sh   |  38 -------
 pkgs/top-level/all-packages.nix               |   2 +-
 7 files changed, 197 insertions(+), 197 deletions(-)
 create mode 100644 pkgs/by-name/co/coreboot-toolchain/package.nix
 create mode 100644 pkgs/by-name/co/coreboot-toolchain/stable.nix
 create mode 100755 pkgs/by-name/co/coreboot-toolchain/update.sh
 delete mode 100644 pkgs/development/tools/misc/coreboot-toolchain/default.nix
 delete mode 100644 pkgs/development/tools/misc/coreboot-toolchain/stable.nix
 delete mode 100755 pkgs/development/tools/misc/coreboot-toolchain/update.sh

diff --git a/pkgs/by-name/co/coreboot-toolchain/package.nix b/pkgs/by-name/co/coreboot-toolchain/package.nix
new file mode 100644
index 000000000000..6ca15bf142d8
--- /dev/null
+++ b/pkgs/by-name/co/coreboot-toolchain/package.nix
@@ -0,0 +1,106 @@
+{
+  stdenv,
+  lib,
+  callPackage,
+}:
+let
+  common =
+    arch:
+    callPackage (
+      {
+        bison,
+        callPackage,
+        curl,
+        fetchgit,
+        flex,
+        getopt,
+        git,
+        gnat,
+        gcc,
+        lib,
+        perl,
+        stdenvNoCC,
+        zlib,
+        withAda ? true,
+      }:
+
+      stdenvNoCC.mkDerivation (finalAttrs: {
+        pname = "coreboot-toolchain-${arch}";
+        version = "24.12";
+
+        src = fetchgit {
+          url = "https://review.coreboot.org/coreboot";
+          rev = finalAttrs.version;
+          hash = "sha256-vK2kxLJZFz7QqWYRF6JIGrM2Hobmzp31HtQMpb1mx9M=";
+          fetchSubmodules = false;
+          leaveDotGit = true;
+          postFetch = ''
+            PATH=${lib.makeBinPath [ getopt ]}:$PATH ${stdenv.shell} $out/util/crossgcc/buildgcc -W > $out/.crossgcc_version
+            rm -rf $out/.git
+          '';
+          allowedRequisites = [ ];
+        };
+
+        nativeBuildInputs = [
+          bison
+          curl
+          git
+          perl
+        ];
+        buildInputs = [
+          flex
+          zlib
+          (if withAda then gnat else gcc)
+        ];
+
+        enableParallelBuilding = true;
+        dontConfigure = true;
+        dontInstall = true;
+
+        postPatch = ''
+          patchShebangs util/crossgcc/buildgcc
+
+          mkdir -p util/crossgcc/tarballs
+
+          ${lib.concatMapStringsSep "\n" (file: "ln -s ${file.archive} util/crossgcc/tarballs/${file.name}") (
+            callPackage ./stable.nix { }
+          )}
+
+          patchShebangs util/genbuild_h/genbuild_h.sh
+        '';
+
+        buildPhase = ''
+          export CROSSGCC_VERSION=$(cat .crossgcc_version)
+          make crossgcc-${arch} CPUS=$NIX_BUILD_CORES DEST=$out
+        '';
+
+        meta = with lib; {
+          homepage = "https://www.coreboot.org";
+          description = "coreboot toolchain for ${arch} targets";
+          license = with licenses; [
+            bsd2
+            bsd3
+            gpl2
+            lgpl2Plus
+            gpl3Plus
+          ];
+          maintainers = with maintainers; [
+            felixsinger
+            jmbaur
+          ];
+          platforms = platforms.linux;
+        };
+      })
+    );
+in
+
+lib.listToAttrs (
+  map (arch: lib.nameValuePair arch (common arch { })) [
+    "i386"
+    "x64"
+    "arm"
+    "aarch64"
+    "riscv"
+    "ppc64"
+  ]
+)
diff --git a/pkgs/by-name/co/coreboot-toolchain/stable.nix b/pkgs/by-name/co/coreboot-toolchain/stable.nix
new file mode 100644
index 000000000000..a2cbc3c57de0
--- /dev/null
+++ b/pkgs/by-name/co/coreboot-toolchain/stable.nix
@@ -0,0 +1,52 @@
+{ fetchurl }:
+[
+  {
+    name = "gmp-6.3.0.tar.xz";
+    archive = fetchurl {
+      sha256 = "1648ad1mr7c1r8lkkqshrv1jfjgfdb30plsadxhni7mq041bihm3";
+      url = "mirror://gnu/gmp/gmp-6.3.0.tar.xz";
+    };
+  }
+  {
+    name = "mpfr-4.2.1.tar.xz";
+    archive = fetchurl {
+      sha256 = "1cnb3y7y351qg6r7ynwsgaykm7l2a8zg2nlljs4rf9k778shfy17";
+      url = "mirror://gnu/mpfr/mpfr-4.2.1.tar.xz";
+    };
+  }
+  {
+    name = "mpc-1.3.1.tar.gz";
+    archive = fetchurl {
+      sha256 = "1f2rqz0hdrrhx4y1i5f8pv6yv08a876k1dqcm9s2p26gyn928r5b";
+      url = "mirror://gnu/mpc/mpc-1.3.1.tar.gz";
+    };
+  }
+  {
+    name = "gcc-14.2.0.tar.xz";
+    archive = fetchurl {
+      sha256 = "1j9wdznsp772q15w1kl5ip0gf0bh8wkanq2sdj12b7mzkk39pcx7";
+      url = "mirror://gnu/gcc/gcc-14.2.0/gcc-14.2.0.tar.xz";
+    };
+  }
+  {
+    name = "binutils-2.43.1.tar.xz";
+    archive = fetchurl {
+      sha256 = "1z9d2f0894xvjlfnvni4wbxnqgqd42j9x8wpnwc13if4lc145xqk";
+      url = "mirror://gnu/binutils/binutils-2.43.1.tar.xz";
+    };
+  }
+  {
+    name = "acpica-unix-20230628.tar.gz";
+    archive = fetchurl {
+      sha256 = "1kjwzyfrmw0fhawjvpqib3l5jxdlcpj3vv92sb7ls8ixbrs6m1w6";
+      url = "https://downloadmirror.intel.com/783534/acpica-unix-20230628.tar.gz";
+    };
+  }
+  {
+    name = "nasm-2.16.03.tar.bz2";
+    archive = fetchurl {
+      sha256 = "0mwynbnn7c4ay4rpcsyp99j49sa6j3p8gk5pigwssqfdkcaxxwxy";
+      url = "https://www.nasm.us/pub/nasm/releasebuilds/2.16.03/nasm-2.16.03.tar.bz2";
+    };
+  }
+]
diff --git a/pkgs/by-name/co/coreboot-toolchain/update.sh b/pkgs/by-name/co/coreboot-toolchain/update.sh
new file mode 100755
index 000000000000..ca59f795c0b7
--- /dev/null
+++ b/pkgs/by-name/co/coreboot-toolchain/update.sh
@@ -0,0 +1,38 @@
+#!/usr/bin/env nix-shell
+#!nix-shell --pure -i bash -p nix cacert git getopt
+
+# shellcheck shell=bash
+
+if [ ! -d .git ]; then
+    echo "This script needs to be run from the root directory of nixpkgs. Exiting."
+    exit 1
+fi
+
+pkg_dir="$(dirname "$0")"
+
+src="$(nix-build . --no-out-link -A coreboot-toolchain.i386.src)"
+urls=$("${src}/util/crossgcc/buildgcc" -u)
+
+tmp=$(mktemp)
+echo '{ fetchurl }: [' >"$tmp"
+
+for url in $urls; do
+    name="$(basename "$url")"
+    hash="$(nix-prefetch-url "$url")"
+
+    cat <<EOF >>"$tmp"
+  {
+    name = "$name";
+    archive = fetchurl {
+      sha256 = "$hash";
+      url = "$url";
+    };
+  }
+EOF
+done
+
+echo ']' >>"$tmp"
+
+sed -i -e 's/https\:\/\/ftpmirror\.gnu\.org/mirror\:\/\/gnu/g' "$tmp"
+
+mv "$tmp" "${pkg_dir}/sources.nix"
diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
deleted file mode 100644
index 6ca15bf142d8..000000000000
--- a/pkgs/development/tools/misc/coreboot-toolchain/default.nix
+++ /dev/null
@@ -1,106 +0,0 @@
-{
-  stdenv,
-  lib,
-  callPackage,
-}:
-let
-  common =
-    arch:
-    callPackage (
-      {
-        bison,
-        callPackage,
-        curl,
-        fetchgit,
-        flex,
-        getopt,
-        git,
-        gnat,
-        gcc,
-        lib,
-        perl,
-        stdenvNoCC,
-        zlib,
-        withAda ? true,
-      }:
-
-      stdenvNoCC.mkDerivation (finalAttrs: {
-        pname = "coreboot-toolchain-${arch}";
-        version = "24.12";
-
-        src = fetchgit {
-          url = "https://review.coreboot.org/coreboot";
-          rev = finalAttrs.version;
-          hash = "sha256-vK2kxLJZFz7QqWYRF6JIGrM2Hobmzp31HtQMpb1mx9M=";
-          fetchSubmodules = false;
-          leaveDotGit = true;
-          postFetch = ''
-            PATH=${lib.makeBinPath [ getopt ]}:$PATH ${stdenv.shell} $out/util/crossgcc/buildgcc -W > $out/.crossgcc_version
-            rm -rf $out/.git
-          '';
-          allowedRequisites = [ ];
-        };
-
-        nativeBuildInputs = [
-          bison
-          curl
-          git
-          perl
-        ];
-        buildInputs = [
-          flex
-          zlib
-          (if withAda then gnat else gcc)
-        ];
-
-        enableParallelBuilding = true;
-        dontConfigure = true;
-        dontInstall = true;
-
-        postPatch = ''
-          patchShebangs util/crossgcc/buildgcc
-
-          mkdir -p util/crossgcc/tarballs
-
-          ${lib.concatMapStringsSep "\n" (file: "ln -s ${file.archive} util/crossgcc/tarballs/${file.name}") (
-            callPackage ./stable.nix { }
-          )}
-
-          patchShebangs util/genbuild_h/genbuild_h.sh
-        '';
-
-        buildPhase = ''
-          export CROSSGCC_VERSION=$(cat .crossgcc_version)
-          make crossgcc-${arch} CPUS=$NIX_BUILD_CORES DEST=$out
-        '';
-
-        meta = with lib; {
-          homepage = "https://www.coreboot.org";
-          description = "coreboot toolchain for ${arch} targets";
-          license = with licenses; [
-            bsd2
-            bsd3
-            gpl2
-            lgpl2Plus
-            gpl3Plus
-          ];
-          maintainers = with maintainers; [
-            felixsinger
-            jmbaur
-          ];
-          platforms = platforms.linux;
-        };
-      })
-    );
-in
-
-lib.listToAttrs (
-  map (arch: lib.nameValuePair arch (common arch { })) [
-    "i386"
-    "x64"
-    "arm"
-    "aarch64"
-    "riscv"
-    "ppc64"
-  ]
-)
diff --git a/pkgs/development/tools/misc/coreboot-toolchain/stable.nix b/pkgs/development/tools/misc/coreboot-toolchain/stable.nix
deleted file mode 100644
index a2cbc3c57de0..000000000000
--- a/pkgs/development/tools/misc/coreboot-toolchain/stable.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ fetchurl }:
-[
-  {
-    name = "gmp-6.3.0.tar.xz";
-    archive = fetchurl {
-      sha256 = "1648ad1mr7c1r8lkkqshrv1jfjgfdb30plsadxhni7mq041bihm3";
-      url = "mirror://gnu/gmp/gmp-6.3.0.tar.xz";
-    };
-  }
-  {
-    name = "mpfr-4.2.1.tar.xz";
-    archive = fetchurl {
-      sha256 = "1cnb3y7y351qg6r7ynwsgaykm7l2a8zg2nlljs4rf9k778shfy17";
-      url = "mirror://gnu/mpfr/mpfr-4.2.1.tar.xz";
-    };
-  }
-  {
-    name = "mpc-1.3.1.tar.gz";
-    archive = fetchurl {
-      sha256 = "1f2rqz0hdrrhx4y1i5f8pv6yv08a876k1dqcm9s2p26gyn928r5b";
-      url = "mirror://gnu/mpc/mpc-1.3.1.tar.gz";
-    };
-  }
-  {
-    name = "gcc-14.2.0.tar.xz";
-    archive = fetchurl {
-      sha256 = "1j9wdznsp772q15w1kl5ip0gf0bh8wkanq2sdj12b7mzkk39pcx7";
-      url = "mirror://gnu/gcc/gcc-14.2.0/gcc-14.2.0.tar.xz";
-    };
-  }
-  {
-    name = "binutils-2.43.1.tar.xz";
-    archive = fetchurl {
-      sha256 = "1z9d2f0894xvjlfnvni4wbxnqgqd42j9x8wpnwc13if4lc145xqk";
-      url = "mirror://gnu/binutils/binutils-2.43.1.tar.xz";
-    };
-  }
-  {
-    name = "acpica-unix-20230628.tar.gz";
-    archive = fetchurl {
-      sha256 = "1kjwzyfrmw0fhawjvpqib3l5jxdlcpj3vv92sb7ls8ixbrs6m1w6";
-      url = "https://downloadmirror.intel.com/783534/acpica-unix-20230628.tar.gz";
-    };
-  }
-  {
-    name = "nasm-2.16.03.tar.bz2";
-    archive = fetchurl {
-      sha256 = "0mwynbnn7c4ay4rpcsyp99j49sa6j3p8gk5pigwssqfdkcaxxwxy";
-      url = "https://www.nasm.us/pub/nasm/releasebuilds/2.16.03/nasm-2.16.03.tar.bz2";
-    };
-  }
-]
diff --git a/pkgs/development/tools/misc/coreboot-toolchain/update.sh b/pkgs/development/tools/misc/coreboot-toolchain/update.sh
deleted file mode 100755
index ca59f795c0b7..000000000000
--- a/pkgs/development/tools/misc/coreboot-toolchain/update.sh
+++ /dev/null
@@ -1,38 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell --pure -i bash -p nix cacert git getopt
-
-# shellcheck shell=bash
-
-if [ ! -d .git ]; then
-    echo "This script needs to be run from the root directory of nixpkgs. Exiting."
-    exit 1
-fi
-
-pkg_dir="$(dirname "$0")"
-
-src="$(nix-build . --no-out-link -A coreboot-toolchain.i386.src)"
-urls=$("${src}/util/crossgcc/buildgcc" -u)
-
-tmp=$(mktemp)
-echo '{ fetchurl }: [' >"$tmp"
-
-for url in $urls; do
-    name="$(basename "$url")"
-    hash="$(nix-prefetch-url "$url")"
-
-    cat <<EOF >>"$tmp"
-  {
-    name = "$name";
-    archive = fetchurl {
-      sha256 = "$hash";
-      url = "$url";
-    };
-  }
-EOF
-done
-
-echo ']' >>"$tmp"
-
-sed -i -e 's/https\:\/\/ftpmirror\.gnu\.org/mirror\:\/\/gnu/g' "$tmp"
-
-mv "$tmp" "${pkg_dir}/sources.nix"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7cb482bc375f..a16d0c1508ef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6221,7 +6221,7 @@ with pkgs;
 
   pscid = nodePackages.pscid;
 
-  coreboot-toolchain = recurseIntoAttrs (callPackage ../development/tools/misc/coreboot-toolchain { });
+  coreboot-toolchain = recurseIntoAttrs (callPackage ../by-name/co/coreboot-toolchain/package.nix { });
 
   spicedb     = callPackage ../servers/spicedb { };
   spicedb-zed = callPackage ../servers/spicedb/zed.nix { };
