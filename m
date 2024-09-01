From: "Jared Baur" <jaredbaur@fastmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] coreboot-toolchain: format nix files
Date: Sun, 01 Sep 2024 14:25:37 +0000
Message-ID: <338819.patch.dfd6da9083c8@nixpkgs.nixlore.dev>
In-Reply-To: <338819@nixpkgs.nixlore.dev>
References: <338819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/338819/commits/dfd6da9083c87123287d3a0b60cd7287ceeb0479
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../tools/misc/coreboot-toolchain/default.nix | 163 ++++++++++--------
 .../tools/misc/coreboot-toolchain/stable.nix  |   3 +-
 2 files changed, 97 insertions(+), 69 deletions(-)

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
index d1860dbc6bb5..29e90c031cb7 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/default.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
@@ -1,81 +1,108 @@
-{ stdenv, lib, callPackage }:
+{
+  stdenv,
+  lib,
+  callPackage,
+}:
 let
-  common = arch: callPackage (
-    { bison
-    , callPackage
-    , curl
-    , fetchgit
-    , flex
-    , getopt
-    , git
-    , gnat
-    , gcc
-    , lib
-    , perl
-    , stdenvNoCC
-    , zlib
-    , withAda ? true
-    }:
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
 
-    stdenvNoCC.mkDerivation (finalAttrs: {
-      pname = "coreboot-toolchain-${arch}";
-      version = "24.08";
+      stdenvNoCC.mkDerivation (finalAttrs: {
+        pname = "coreboot-toolchain-${arch}";
+        version = "24.08";
 
-      src = fetchgit {
-        url = "https://review.coreboot.org/coreboot";
-        rev = finalAttrs.version;
-        hash = "sha256-G/O8wN7moawiG4nAWsYSfiU3gpYxMvPtyvkgkrTL62E=";
-        fetchSubmodules = false;
-        leaveDotGit = true;
-        postFetch = ''
-          PATH=${lib.makeBinPath [ getopt ]}:$PATH ${stdenv.shell} $out/util/crossgcc/buildgcc -W > $out/.crossgcc_version
-          rm -rf $out/.git
-        '';
-        allowedRequisites = [ ];
-      };
+        src = fetchgit {
+          url = "https://review.coreboot.org/coreboot";
+          rev = finalAttrs.version;
+          hash = "sha256-G/O8wN7moawiG4nAWsYSfiU3gpYxMvPtyvkgkrTL62E=";
+          fetchSubmodules = false;
+          leaveDotGit = true;
+          postFetch = ''
+            PATH=${lib.makeBinPath [ getopt ]}:$PATH ${stdenv.shell} $out/util/crossgcc/buildgcc -W > $out/.crossgcc_version
+            rm -rf $out/.git
+          '';
+          allowedRequisites = [ ];
+        };
 
-      nativeBuildInputs = [ bison curl git perl ];
-      buildInputs = [ flex zlib (if withAda then gnat else gcc) ];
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
 
-      enableParallelBuilding = true;
-      dontConfigure = true;
-      dontInstall = true;
+        enableParallelBuilding = true;
+        dontConfigure = true;
+        dontInstall = true;
 
-      postPatch = ''
-        patchShebangs util/crossgcc/buildgcc
+        postPatch = ''
+          patchShebangs util/crossgcc/buildgcc
 
-        mkdir -p util/crossgcc/tarballs
+          mkdir -p util/crossgcc/tarballs
 
-        ${lib.concatMapStringsSep "\n" (
-          file: "ln -s ${file.archive} util/crossgcc/tarballs/${file.name}"
-          ) (callPackage ./stable.nix { })
-        }
+          ${lib.concatMapStringsSep "\n" (file: "ln -s ${file.archive} util/crossgcc/tarballs/${file.name}") (
+            callPackage ./stable.nix { }
+          )}
 
-        patchShebangs util/genbuild_h/genbuild_h.sh
-      '';
+          patchShebangs util/genbuild_h/genbuild_h.sh
+        '';
 
-      buildPhase = ''
-        export CROSSGCC_VERSION=$(cat .crossgcc_version)
-        make crossgcc-${arch} CPUS=$NIX_BUILD_CORES DEST=$out
-      '';
+        buildPhase = ''
+          export CROSSGCC_VERSION=$(cat .crossgcc_version)
+          make crossgcc-${arch} CPUS=$NIX_BUILD_CORES DEST=$out
+        '';
 
-      meta = with lib; {
-        homepage = "https://www.coreboot.org";
-        description = "coreboot toolchain for ${arch} targets";
-        license = with licenses; [ bsd2 bsd3 gpl2 lgpl2Plus gpl3Plus ];
-        maintainers = with maintainers; [ felixsinger jmbaur ];
-        platforms = platforms.linux;
-      };
-    })
-  );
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
 in
 
-lib.listToAttrs (map (arch: lib.nameValuePair arch (common arch { })) [
-  "i386"
-  "x64"
-  "arm"
-  "aarch64"
-  "riscv"
-  "ppc64"
-  "nds32le"
-])
+lib.listToAttrs (
+  map (arch: lib.nameValuePair arch (common arch { })) [
+    "i386"
+    "x64"
+    "arm"
+    "aarch64"
+    "riscv"
+    "ppc64"
+    "nds32le"
+  ]
+)
+
diff --git a/pkgs/development/tools/misc/coreboot-toolchain/stable.nix b/pkgs/development/tools/misc/coreboot-toolchain/stable.nix
index 12759b03d9a2..fc20a1a3e7f8 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/stable.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/stable.nix
@@ -1,4 +1,5 @@
-{ fetchurl }: [
+{ fetchurl }:
+[
   {
     name = "gmp-6.3.0.tar.xz";
     archive = fetchurl {
