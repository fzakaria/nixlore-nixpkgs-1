From: "Shahar \"Dawn\" Or" <mightyiampresence@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stage0-posix: move to top-level
Date: Tue, 25 Jun 2024 14:07:37 +0000
Message-ID: <322422.patch.64c42e4e9b6d@nixpkgs.nixlore.dev>
In-Reply-To: <322422@nixpkgs.nixlore.dev>
References: <322422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/322422/commits/64c42e4e9b6d7018f24da05a5f113a28756ea1db
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Towards https://github.com/ngi-nix/ngipkgs/issues/304

Co-authored-by: Yifei Sun <ysun@hey.com>
Co-authored-by: Ali Jamadi <jamadi1377@gmail.com>
Co-authored-by: yakampe <yanis.kampe.cv@gmail.com>
Co-authored-by: GetPsyched <priyanshu@getpsyched.dev>
Co-authored-by: Adrien Faure <adrien.faure@protonmail.com>
Co-authored-by: Robert James Hernandez <rob@sarcasticadmin.com>
Co-authored-by: Shahar "Dawn" Or <mightyiampresence@gmail.com>
---
 .../linux/minimal-bootstrap/bash/2.nix        |   9 +-
 .../minimal-bootstrap/coreutils/default.nix   |   4 +-
 .../linux/minimal-bootstrap/default.nix       |   9 +-
 .../minimal-bootstrap/gnumake/default.nix     |   4 +-
 .../minimal-bootstrap/gnupatch/default.nix    |   4 +-
 .../heirloom-devtools/default.nix             |   4 +-
 .../minimal-bootstrap/ln-boot/default.nix     |   4 +-
 .../linux/minimal-bootstrap/mes/default.nix   |  23 +-
 .../linux/minimal-bootstrap/mes/libc.nix      |   4 +-
 .../linux/minimal-bootstrap/mes/nyacc.nix     |   4 +-
 .../stage0-posix/bootstrap-sources.nix        |  96 -----
 .../stage0-posix/default.nix                  |  27 --
 .../minimal-bootstrap/stage0-posix/hex0.nix   |  49 ---
 .../stage0-posix/kaem/default.nix             |  52 ---
 .../stage0-posix/kaem/minimal.nix             |  26 --
 .../stage0-posix/make-bootstrap-sources.nix   |  58 ---
 .../stage0-posix/mescc-tools-boot.nix         | 358 ------------------
 .../stage0-posix/mescc-tools-extra/build.kaem |  39 --
 .../mescc-tools-extra/default.nix             |  29 --
 .../stage0-posix/mescc-tools/build.kaem       | 204 ----------
 .../stage0-posix/mescc-tools/default.nix      |  90 -----
 .../stage0-posix/platforms.nix                |  32 --
 .../tinycc/bootstrappable.nix                 |   8 +-
 .../linux/minimal-bootstrap/tinycc/common.nix |  14 +-
 .../linux/minimal-bootstrap/tinycc/mes.nix    |   6 +-
 .../linux/minimal-bootstrap/utils.nix         |   7 +-
 .../linux/stage0-posix/bootstrap-sources.nix  |  96 +++++
 .../linux/stage0-posix/default.nix            |  27 ++
 pkgs/os-specific/linux/stage0-posix/hex0.nix  |  49 +++
 .../linux/stage0-posix/kaem/default.nix       |  52 +++
 .../linux/stage0-posix/kaem/minimal.nix       |  26 ++
 .../stage0-posix/make-bootstrap-sources.nix   |  58 +++
 .../linux/stage0-posix/mescc-tools-boot.nix   | 358 ++++++++++++++++++
 .../stage0-posix/mescc-tools-extra/build.kaem |  39 ++
 .../mescc-tools-extra/default.nix             |  29 ++
 .../linux/stage0-posix/mescc-tools/build.kaem | 204 ++++++++++
 .../stage0-posix/mescc-tools/default.nix      |  90 +++++
 .../linux/stage0-posix/platforms.nix          |  32 ++
 pkgs/top-level/all-packages.nix               |   8 +-
 39 files changed, 1114 insertions(+), 1118 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix
 delete mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
 delete mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/hex0.nix
 delete mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix
 delete mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/minimal.nix
 delete mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix
 delete mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-boot.nix
 delete mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-extra/build.kaem
 delete mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-extra/default.nix
 delete mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools/build.kaem
 delete mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools/default.nix
 delete mode 100644 pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/platforms.nix
 create mode 100644 pkgs/os-specific/linux/stage0-posix/bootstrap-sources.nix
 create mode 100644 pkgs/os-specific/linux/stage0-posix/default.nix
 create mode 100644 pkgs/os-specific/linux/stage0-posix/hex0.nix
 create mode 100644 pkgs/os-specific/linux/stage0-posix/kaem/default.nix
 create mode 100644 pkgs/os-specific/linux/stage0-posix/kaem/minimal.nix
 create mode 100644 pkgs/os-specific/linux/stage0-posix/make-bootstrap-sources.nix
 create mode 100644 pkgs/os-specific/linux/stage0-posix/mescc-tools-boot.nix
 create mode 100644 pkgs/os-specific/linux/stage0-posix/mescc-tools-extra/build.kaem
 create mode 100644 pkgs/os-specific/linux/stage0-posix/mescc-tools-extra/default.nix
 create mode 100644 pkgs/os-specific/linux/stage0-posix/mescc-tools/build.kaem
 create mode 100644 pkgs/os-specific/linux/stage0-posix/mescc-tools/default.nix
 create mode 100644 pkgs/os-specific/linux/stage0-posix/platforms.nix

diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix
index 5eea877803a5..1669793a3c73 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bash/2.nix
@@ -1,12 +1,11 @@
 { lib
 , derivationWithMeta
 , fetchurl
-, kaem
+, stage0-posix
 , tinycc
 , gnumake
 , gnupatch
 , coreutils
-, mescc-tools-extra
 , bash_2_05
 }:
 let
@@ -66,7 +65,7 @@ let
     })
   ];
 in
-kaem.runCommand "${pname}-${version}" {
+stage0-posix.kaem.runCommand "${pname}-${version}" {
   inherit pname version;
 
   nativeBuildInputs = [
@@ -105,12 +104,12 @@ kaem.runCommand "${pname}-${version}" {
         bash_2_05
         coreutils
         # provides untar, ungz, and unbz2
-        mescc-tools-extra
+        stage0-posix.mescc-tools-extra
       ]);
     } // (builtins.removeAttrs env [ "nativeBuildInputs" ]));
 
   passthru.tests.get-version = result:
-    kaem.runCommand "${pname}-get-version-${version}" {} ''
+    stage0-posix.kaem.runCommand "${pname}-get-version-${version}" {} ''
       ${result}/bin/bash --version
       mkdir ''${out}
     '';
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/default.nix
index 1748c908e1a5..0024aa2fc91d 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/coreutils/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/coreutils/default.nix
@@ -1,6 +1,6 @@
 { lib
 , fetchurl
-, kaem
+, stage0-posix
 , tinycc
 , gnumake
 , gnupatch
@@ -70,7 +70,7 @@ let
     })
   ];
 in
-kaem.runCommand "${pname}-${version}" {
+stage0-posix.kaem.runCommand "${pname}-${version}" {
   inherit pname version;
 
   nativeBuildInputs = [
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
index d344b85a4d64..f41a926390f8 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/default.nix
@@ -4,13 +4,14 @@
 , hostPlatform
 , fetchurl
 , checkMeta
+, stage0-posix
 }:
 
 lib.makeScope
   # Prevent using top-level attrs to protect against introducing dependency on
   # non-bootstrap packages by mistake. Any top-level inputs must be explicitly
   # declared here.
-  (extra: lib.callPackageWith ({ inherit lib config buildPlatform hostPlatform fetchurl checkMeta; } // extra))
+  (extra: lib.callPackageWith ({ inherit lib config buildPlatform hostPlatform fetchurl checkMeta stage0-posix; } // extra))
   (self: with self; {
 
     bash_2_05 = callPackage ./bash/2.nix { tinycc = tinycc-mes; };
@@ -177,10 +178,6 @@ lib.makeScope
       gnumake = gnumake-musl;
     };
 
-    stage0-posix = callPackage ./stage0-posix { };
-
-    inherit (self.stage0-posix) kaem m2libc mescc-tools mescc-tools-extra;
-
     tinycc-bootstrappable = lib.recurseIntoAttrs (callPackage ./tinycc/bootstrappable.nix { });
     tinycc-mes = lib.recurseIntoAttrs (callPackage ./tinycc/mes.nix { });
     tinycc-musl = lib.recurseIntoAttrs (callPackage ./tinycc/musl.nix {
@@ -197,7 +194,7 @@ lib.makeScope
 
     inherit (callPackage ./utils.nix { }) derivationWithMeta writeTextFile writeText;
 
-    test = kaem.runCommand "minimal-bootstrap-test" {} ''
+    test = stage0-posix.kaem.runCommand "minimal-bootstrap-test" {} ''
       echo ${bash.tests.get-version}
       echo ${bash_2_05.tests.get-version}
       echo ${binutils.tests.get-version}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnumake/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnumake/default.nix
index 270d4e36c788..2c5b7e6c59af 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnumake/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnumake/default.nix
@@ -1,6 +1,6 @@
 { lib
 , fetchurl
-, kaem
+, stage0-posix
 , tinycc
 , gnupatch
 }:
@@ -145,7 +145,7 @@ let
 
   objects = map (x: lib.replaceStrings [".c"] [".o"] (builtins.baseNameOf x)) sources;
 in
-kaem.runCommand "${pname}-${version}" {
+stage0-posix.kaem.runCommand "${pname}-${version}" {
   inherit pname version;
 
   nativeBuildInputs = [ tinycc.compiler gnupatch ];
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/default.nix
index 8e6f6696c68c..f29db558b42b 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/gnupatch/default.nix
@@ -1,6 +1,6 @@
 { lib
 , fetchurl
-, kaem
+, stage0-posix
 , tinycc
 }:
 let
@@ -67,7 +67,7 @@ let
 
   objects = map (x: lib.replaceStrings [".c"] [".o"] (builtins.baseNameOf x)) sources;
 in
-kaem.runCommand "${pname}-${version}" {
+stage0-posix.kaem.runCommand "${pname}-${version}" {
   inherit pname version;
 
   nativeBuildInputs = [ tinycc.compiler ];
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/heirloom-devtools/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/heirloom-devtools/default.nix
index 88637811b953..1b220ad663cd 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/heirloom-devtools/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/heirloom-devtools/default.nix
@@ -1,6 +1,6 @@
 { lib
 , fetchurl
-, kaem
+, stage0-posix
 , tinycc
 , gnumake
 , gnupatch
@@ -32,7 +32,7 @@ let
     })
   ];
 in
-kaem.runCommand "${pname}-${version}" {
+stage0-posix.kaem.runCommand "${pname}-${version}" {
   inherit pname version;
 
   nativeBuildInputs = [
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/ln-boot/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/ln-boot/default.nix
index c24504ec00a0..7d0acc17f41c 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/ln-boot/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/ln-boot/default.nix
@@ -1,5 +1,5 @@
 { lib
-, kaem
+, stage0-posix
 , mes
 }:
 let
@@ -8,7 +8,7 @@ let
 
   src = ./ln.c;
 in
-kaem.runCommand "${pname}-${version}" {
+stage0-posix.kaem.runCommand "${pname}-${version}" {
   inherit pname version;
 
   meta = with lib; {
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
index 03ce9300f316..3a59860d92e3 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/mes/default.nix
@@ -1,8 +1,7 @@
 { lib
 , fetchurl
 , callPackage
-, kaem
-, mescc-tools
+, stage0-posix
 }:
 
 # Maintenance note:
@@ -40,7 +39,7 @@ let
     platforms = [ "i686-linux" ];
   };
 
-  srcPost = kaem.runCommand "${pname}-src-${version}" {
+  srcPost = stage0-posix.kaem.runCommand "${pname}-src-${version}" {
     outputs = [ "out" "bin" ];
     inherit meta;
   } ''
@@ -75,9 +74,9 @@ let
     replace --file ''${guile_mes} --output ''${guile_mes} --match-on "(getenv \"GUILE_LOAD_PATH\")" --replace-with ''${__GUILE_LOAD_PATH}
 
     module_mescc_scm=module/mescc/mescc.scm
-    replace --file ''${module_mescc_scm} --output ''${module_mescc_scm} --match-on "(getenv \"M1\")" --replace-with "\"${mescc-tools}/bin/M1\""
-    replace --file ''${module_mescc_scm} --output ''${module_mescc_scm} --match-on "(getenv \"HEX2\")" --replace-with "\"${mescc-tools}/bin/hex2\""
-    replace --file ''${module_mescc_scm} --output ''${module_mescc_scm} --match-on "(getenv \"BLOOD_ELF\")" --replace-with "\"${mescc-tools}/bin/blood-elf\""
+    replace --file ''${module_mescc_scm} --output ''${module_mescc_scm} --match-on "(getenv \"M1\")" --replace-with "\"${stage0-posix.mescc-tools}/bin/M1\""
+    replace --file ''${module_mescc_scm} --output ''${module_mescc_scm} --match-on "(getenv \"HEX2\")" --replace-with "\"${stage0-posix.mescc-tools}/bin/hex2\""
+    replace --file ''${module_mescc_scm} --output ''${module_mescc_scm} --match-on "(getenv \"BLOOD_ELF\")" --replace-with "\"${stage0-posix.mescc-tools}/bin/blood-elf\""
     replace --file ''${module_mescc_scm} --output ''${module_mescc_scm} --match-on "(getenv \"srcdest\")" --replace-with "\"''${MES_PREFIX}\""
 
     mes_c=src/mes.c
@@ -128,7 +127,7 @@ let
       [ "" ]
       (builtins.baseNameOf source);
 
-  compile = source: kaem.runCommand (stripExt source) {} ''
+  compile = source: stage0-posix.kaem.runCommand (stripExt source) {} ''
     mkdir ''${out}
     cd ''${out}
     ${CC} -c ${srcPrefix}/${source}
@@ -145,7 +144,7 @@ let
 
   mkLib = libname: sources: let
     os = map compile sources;
-  in kaem.runCommand "${pname}-${libname}-${version}" {
+  in stage0-posix.kaem.runCommand "${pname}-${libname}-${version}" {
     inherit meta;
   } ''
     LIBDIR=''${out}/lib
@@ -162,10 +161,10 @@ let
   libc_tcc = mkLib "libc+tcc" libc_tcc_SOURCES;
 
   # Recompile Mes and Mes C library using mes-m2 bootstrapped Mes
-  libs = kaem.runCommand "${pname}-m2-libs-${version}" {
+  libs = stage0-posix.kaem.runCommand "${pname}-m2-libs-${version}" {
     inherit pname version;
 
-    passthru.tests.get-version = result: kaem.runCommand "${pname}-get-version-${version}" {} ''
+    passthru.tests.get-version = result: stage0-posix.kaem.runCommand "${pname}-get-version-${version}" {} ''
       ${result}/bin/mes --version
       mkdir ''${out}
     '';
@@ -200,10 +199,10 @@ let
   '';
 
   # Build mes itself
-  compiler = kaem.runCommand "${pname}-${version}" {
+  compiler = stage0-posix.kaem.runCommand "${pname}-${version}" {
     inherit pname version;
 
-    passthru.tests.get-version = result: kaem.runCommand "${pname}-get-version-${version}" {} ''
+    passthru.tests.get-version = result: stage0-posix.kaem.runCommand "${pname}-get-version-${version}" {} ''
       ${result}/bin/mes --version
       mkdir ''${out}
     '';
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/libc.nix b/pkgs/os-specific/linux/minimal-bootstrap/mes/libc.nix
index c6c89b98a270..43a1f72967bf 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/mes/libc.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/mes/libc.nix
@@ -1,8 +1,8 @@
 { lib
-, kaem
 , ln-boot
 , mes
 , mes-libc
+, stage0-posix
 }:
 let
   pname = "mes-libc";
@@ -20,7 +20,7 @@ let
   firstLibc = lib.take 100 libc_gnu_SOURCES;
   lastLibc = lib.drop 100 libc_gnu_SOURCES;
 in
-kaem.runCommand "${pname}-${version}" {
+stage0-posix.kaem.runCommand "${pname}-${version}" {
   inherit pname version;
 
   nativeBuildInputs = [ ln-boot ];
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/mes/nyacc.nix b/pkgs/os-specific/linux/minimal-bootstrap/mes/nyacc.nix
index c384b4a4c0b4..ee6803804257 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/mes/nyacc.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/mes/nyacc.nix
@@ -1,6 +1,6 @@
 { lib
 , fetchurl
-, kaem
+, stage0-posix
 , nyacc
 }:
 let
@@ -15,7 +15,7 @@ let
     sha256 = "065ksalfllbdrzl12dz9d9dcxrv97wqxblslngsc6kajvnvlyvpk";
   };
 in
-kaem.runCommand "${pname}-${version}" {
+stage0-posix.kaem.runCommand "${pname}-${version}" {
   inherit pname version;
 
   passthru.guilePath = "${nyacc}/share/${pname}-${version}/module";
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix
deleted file mode 100644
index 7f2e8ab81a39..000000000000
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix
+++ /dev/null
@@ -1,96 +0,0 @@
-{ hostPlatform
-}:
-
-rec {
-  name = "stage0-posix-${version}-source";
-  version = "1.6.0";
-  rev = "Release_${version}";
-  outputHashAlgo = "sha256";
-  outputHash = "sha256-epUaShjKiAd749ICvc6rS6WhUkS8R4heKuPdwUjEtsQ=";
-
-  /*
-  Since `make-minimal-bootstrap-sources` requires nixpkgs and nix it
-  will create a circular dependency if it is used in place of the
-  binary bootstrap-files.  To break the circular dependency,
-  `minimal-bootstrap-sources` extends `make-minimal-bootstrap-sources`
-  by adding Fixed Output Derivation (FOD) attributes.  These cause
-  the builder to be skipped if the expected output is found (by
-  its hash) in the store or on a substituter.
-
-  # How do I update the hash?
-
-  Run the following command:
-  ```
-  nix hash path $(nix build --print-out-paths -f '<nixpkgs>' make-minimal-bootstrap-sources)
-  ```
-
-  # Why do we need this `.nar` archive?
-
-  This archive exists only because of a quirk/limitation of Nix: in
-  restricted mode the builtin fetchers can download only single
-  files; they have no way to unpack multi-file archives except for
-  NAR archives:
-
-  https://github.com/NixOS/nixpkgs/pull/232576#issuecomment-1592415619
-
-  # Why don't we have to upload this to tarballs.nixos.org like the binary bootstrap-files did?
-
-  Unlike this archive, the binary bootstrap-files contained binaries,
-  which meant that we had to:
-
-  1. Make sure they came from a trusted builder (Hydra)
-  2. Keep careful track of exactly what toolchain (i.e. nixpkgs
-     commit) that builder used to create them.
-  3. Keep copies of the built binaries, in case the toolchains that
-     produced them failed to be perfectly deterministic.
-
-  The curated archives at tarballs.nixos.org exist in order to
-  satisfy these requirements.
-
-  The second point created a significant burden: since the nixpkgs
-  toolchain used to build a given copy of the binary bootstrap-files
-  itself used a *previous* copy of the bootstrap-files, this meant
-  we had to track the provenance of all bootstrap-files tarballs
-  ever used, for all eternity.  There was no explanation of where
-  the "original" bootstrap-files came from: turtles all the way
-  down.  In spite of all this effort we still can't be sure of our
-  ability to reproduce the binary bootstrap-files, since the
-  compilers that built them don't always produce exactly bit-for-bit
-  deterministic results.
-
-  Since this archive contains no binaries and uses a format (NAR)
-  specifically designed for bit-exact reproducibility, none of the
-  requirements above apply to `minimal-bootstrap-sources`.
-  */
-  minimal-bootstrap-sources = derivation {
-    inherit name;
-    system = hostPlatform.system;
-    outputHashMode = "recursive";
-    inherit outputHashAlgo outputHash;
-
-    # This builder always fails, but fortunately Nix will print the
-    # "builder", which is really the error message that we want the
-    # user to see.
-    builder = ''
-      #
-      #
-      # Neither your store nor your substituters seems to have:
-      #
-      #  ${builtins.placeholder "out"}
-      #
-      # You can create this path from an already-bootstrapped nixpkgs
-      # using the following command:
-      #
-      #   nix-build '<nixpkgs>' -A make-minimal-bootstrap-sources
-      #
-      # Or, if you prefer, you can create this file using only `git`,
-      # `nix`, and `xz`.  For the commands needed in order to do this,
-      # see `make-bootstrap-sources.nix`.  Once you have the manual
-      # result, do:
-      #
-      #   nix-store --add-fixed --recursive ${outputHashAlgo} ./${name}
-      #
-      # to add it to your store.
-    '';
-  };
-}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
deleted file mode 100644
index 9f3d61b92bc9..000000000000
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/default.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{ lib
-, newScope
-}:
-
-lib.makeScope newScope (self: with self; {
-  inherit (callPackage ./platforms.nix { }) platforms stage0Arch m2libcArch m2libcOS baseAddress;
-
-  inherit (self.callPackage ./bootstrap-sources.nix {}) version minimal-bootstrap-sources;
-
-  src = minimal-bootstrap-sources;
-
-  m2libc = src + "/M2libc";
-
-  hex0 = callPackage ./hex0.nix { };
-  inherit (self.hex0) hex0-seed;
-
-  kaem = callPackage ./kaem { };
-  kaem-minimal = callPackage ./kaem/minimal.nix { };
-
-  mescc-tools-boot = callPackage ./mescc-tools-boot.nix { };
-
-  inherit (self.mescc-tools-boot) blood-elf-0 hex2 kaem-unwrapped M1 M2;
-
-  mescc-tools = callPackage ./mescc-tools { };
-
-  mescc-tools-extra = callPackage ./mescc-tools-extra { };
-})
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/hex0.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/hex0.nix
deleted file mode 100644
index 9808e25711c1..000000000000
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/hex0.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{ lib
-, derivationWithMeta
-, hostPlatform
-, src
-, version
-, platforms
-, stage0Arch
-}:
-
-let
-  hash = {
-    "AArch64" = "sha256-XTPsoKeI6wTZAF0UwEJPzuHelWOJe//wXg4HYO0dEJo=";
-    "AMD64"   = "sha256-RCgK9oZRDQUiWLVkcIBSR2HeoB+Bh0czthrpjFEkCaY=";
-    "x86"     = "sha256-QU3RPGy51W7M2xnfFY1IqruKzusrSLU+L190ztN6JW8=";
-  }.${stage0Arch} or (throw "Unsupported system: ${hostPlatform.system}");
-
-  # Pinned from https://github.com/oriansj/stage0-posix/commit/3189b5f325b7ef8b88e3edec7c1cde4fce73c76c
-  # This 256 byte seed is the only pre-compiled binary in the bootstrap chain.
-  hex0-seed = import <nix/fetchurl.nix> {
-    name = "hex0-seed";
-    url = "https://github.com/oriansj/bootstrap-seeds/raw/b1263ff14a17835f4d12539226208c426ced4fba/POSIX/${stage0Arch}/hex0-seed";
-    executable = true;
-    inherit hash;
-  };
-in
-derivationWithMeta {
-  inherit version;
-  pname = "hex0";
-  builder = hex0-seed;
-  args = [
-    "${src}/${stage0Arch}/hex0_${stage0Arch}.hex0"
-    (placeholder "out")
-  ];
-
-  meta = with lib; {
-    description = "Minimal assembler for bootstrapping";
-    homepage = "https://github.com/oriansj/stage0-posix";
-    license = licenses.gpl3Plus;
-    maintainers = teams.minimal-bootstrap.members;
-    inherit platforms;
-  };
-
-  passthru = { inherit hex0-seed; };
-
-  # Ensure the untrusted hex0-seed binary produces a known-good hex0
-  outputHashMode = "recursive";
-  outputHashAlgo = "sha256";
-  outputHash = hash;
-}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix
deleted file mode 100644
index 547790835c5d..000000000000
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/default.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{ lib
-, derivationWithMeta
-, writeText
-, kaem
-, kaem-unwrapped
-, mescc-tools
-, mescc-tools-extra
-, version
-, platforms
-}:
-
-# Once mescc-tools-extra is available we can install kaem at /bin/kaem
-# to make it findable in environments
-derivationWithMeta {
-  inherit version kaem-unwrapped;
-  pname = "kaem";
-  builder = kaem-unwrapped;
-  args = [
-    "--verbose"
-    "--strict"
-    "--file"
-    (builtins.toFile "kaem-wrapper.kaem" ''
-      mkdir -p ''${out}/bin
-      cp ''${kaem-unwrapped} ''${out}/bin/kaem
-      chmod 555 ''${out}/bin/kaem
-    '')
-  ];
-  PATH = lib.makeBinPath [ mescc-tools-extra ];
-
-  passthru.runCommand = name: env: buildCommand:
-    derivationWithMeta ({
-      inherit name;
-
-      builder = "${kaem}/bin/kaem";
-      args = [
-        "--verbose"
-        "--strict"
-        "--file"
-        (writeText "${name}-builder" buildCommand)
-      ];
-
-      PATH = lib.makeBinPath ((env.nativeBuildInputs or []) ++ [ kaem mescc-tools mescc-tools-extra ]);
-    } // (builtins.removeAttrs env [ "nativeBuildInputs" ]));
-
-  meta = with lib; {
-    description = "Minimal build tool for running scripts on systems that lack any shell";
-    homepage = "https://github.com/oriansj/mescc-tools";
-    license = licenses.gpl3Plus;
-    maintainers = teams.minimal-bootstrap.members;
-    inherit platforms;
-  };
-}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/minimal.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/minimal.nix
deleted file mode 100644
index ae31302894aa..000000000000
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/kaem/minimal.nix
+++ /dev/null
@@ -1,26 +0,0 @@
-{ lib
-, derivationWithMeta
-, src
-, hex0
-, version
-, platforms
-, stage0Arch
-}:
-derivationWithMeta {
-  inherit version;
-  pname = "kaem-minimal";
-  builder = hex0;
-  args = [
-    "${src}/${stage0Arch}/kaem-minimal.hex0"
-    (placeholder "out")
-  ];
-
-  meta = with lib; {
-    description = "First stage minimal scriptable build tool for bootstrapping";
-    homepage = "https://github.com/oriansj/stage0-posix";
-    license = licenses.gpl3Plus;
-    maintainers = teams.minimal-bootstrap.members;
-    inherit platforms;
-  };
-}
-
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix
deleted file mode 100644
index 6cc7cddb82af..000000000000
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-# Packaged source files for the first bootstrapping stage.
-#
-# We don't have access to utilities such as fetchgit and fetchzip since this
-# is this is part of the bootstrap process and would introduce a circular
-# dependency. The only tool we have to fetch source trees is `import <nix/fetchurl.nix>`
-# with the unpack option, taking a NAR file as input. This requires source
-# tarballs to be repackaged.
-#
-# To build:
-#
-#   nix-build '<nixpkgs>' -A make-minimal-bootstrap-sources
-#
-
-{ lib
-, hostPlatform
-, fetchFromGitHub
-, fetchpatch
-}:
-
-let
-  expected = import ./bootstrap-sources.nix { inherit hostPlatform; };
-in
-
-fetchFromGitHub {
-  inherit (expected) name rev;
-  owner = "oriansj";
-  repo = "stage0-posix";
-  sha256 = expected.outputHash;
-  fetchSubmodules = true;
-  postFetch = ''
-    # Seed binaries will be fetched separately
-    echo "Removing seed binaries"
-    rm -rf $out/bootstrap-seeds/*
-
-    # Remove vendored/duplicate M2libc's
-    echo "Removing duplicate M2libc"
-    rm -rf \
-      $out/M2-Mesoplanet/M2libc \
-      $out/M2-Planet/M2libc \
-      $out/mescc-tools/M2libc \
-      $out/mescc-tools-extra/M2libc
-
-    # aarch64: syscall: mkdir -> mkdirat
-    # https://github.com/oriansj/M2libc/pull/17
-    patch -Np1 -d $out/M2libc -i ${(fetchpatch {
-      url = "https://github.com/oriansj/M2libc/commit/ff7c3023b3ab6cfcffc5364620b25f8d0279e96b.patch";
-      hash = "sha256-QAKddv4TixIQHpFa9SVu9fAkeKbzhQaxjaWzW2yJy7A=";
-    })}
-  '';
-
-  meta = with lib; {
-    description = "Packaged sources for the first bootstrapping stage";
-    homepage = "https://github.com/oriansj/stage0-posix";
-    license = licenses.gpl3Plus;
-    maintainers = teams.minimal-bootstrap.members;
-    platforms = platforms.all;
-  };
-}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-boot.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-boot.nix
deleted file mode 100644
index 2114ffc707b1..000000000000
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-boot.nix
+++ /dev/null
@@ -1,358 +0,0 @@
-# Mes --- Maxwell Equations of Software
-# Copyright © 2017,2019 Jan Nieuwenhuizen <janneke@gnu.org>
-# Copyright © 2017,2019 Jeremiah Orians
-#
-# This file is part of Mes.
-#
-# Mes is free software; you can redistribute it and/or modify it
-# under the terms of the GNU General Public License as published by
-# the Free Software Foundation; either version 3 of the License, or (at
-# your option) any later version.
-#
-# Mes is distributed in the hope that it will be useful, but
-# WITHOUT ANY WARRANTY; without even the implied warranty of
-# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
-# GNU General Public License for more details.
-#
-# You should have received a copy of the GNU General Public License
-# along with Mes.  If not, see <http://www.gnu.org/licenses/>.
-
-# This is a translation of stage0-posix/stage0-posix/x86/mescc-tools-mini-kaem.kaem to nix
-# https://github.com/oriansj/stage0-posix-x86/blob/56e6b8df3e95f4bc04f8b420a4cd8c82c70b9efa/mescc-tools-mini-kaem.kaem
-#
-# We have access to mini-kaem at this point but it doesn't support substituting
-# environment variables. Without variables there's no way of passing in store inputs,
-# or the $out path, other than as command line arguments directly
-
-# Warning all binaries prior to the use of blood-elf will not be readable by
-# Objdump, you may need to use ndism or gdb to view the assembly in the binary.
-
-{ lib
-, derivationWithMeta
-, hostPlatform
-, hex0
-, m2libc
-, src
-, version
-, platforms
-, stage0Arch
-, m2libcArch
-, baseAddress
-}:
-rec {
-  out = placeholder "out";
-
-  endianFlag = if hostPlatform.isLittleEndian then "--little-endian" else "--big-endian";
-
-  bloodFlags = lib.optional hostPlatform.is64bit "--64";
-
-  run = pname: builder: args:
-    derivationWithMeta {
-      inherit pname version builder args;
-
-      meta = with lib; {
-        description = "Collection of tools written for use in bootstrapping";
-        homepage = "https://github.com/oriansj/stage0-posix";
-        license = licenses.gpl3Plus;
-        maintainers = teams.minimal-bootstrap.members;
-        inherit platforms;
-      };
-    };
-
-  ################################
-  # Phase-1 Build hex1 from hex0 #
-  ################################
-
-  hex1 = run "hex1" hex0 ["${src}/${stage0Arch}/hex1_${stage0Arch}.hex0" out];
-
-  # hex1 adds support for single character labels and is available in various forms
-  # in mescc-tools/x86_bootstrap to allow you various ways to verify correctness
-
-  ################################
-  # Phase-2 Build hex2 from hex1 #
-  ################################
-
-  hex2-0 = run "hex2" hex1 ["${src}/${stage0Arch}/hex2_${stage0Arch}.hex1" out];
-
-  # hex2 adds support for long labels and absolute addresses thus allowing it
-  # to function as an effective linker for later stages of the bootstrap
-  # This is a minimal version which will be used to bootstrap a much more advanced
-  # version in a later stage.
-
-  #################################
-  # Phase-2b Build catm from hex2 #
-  #################################
-
-  catm =
-    if hostPlatform.isAarch64 then
-      run "catm" hex1 ["${src}/${stage0Arch}/catm_${stage0Arch}.hex1" out]
-    else
-      run "catm" hex2-0 ["${src}/${stage0Arch}/catm_${stage0Arch}.hex2" out];
-
-  # catm removes the need for cat or shell support for redirection by providing
-  # equivalent functionality via catm output_file input1 input2 ... inputN
-
-  ##############################
-  # Phase-3 Build M0 from hex2 #
-  ##############################
-
-  M0_hex2 = run "M0.hex2" catm [out "${m2libc}/${m2libcArch}/ELF-${m2libcArch}.hex2" "${src}/${stage0Arch}/M0_${stage0Arch}.hex2"];
-  M0 = run "M0" hex2-0 [M0_hex2 out];
-
-  # M0 is the architecture specific version of M1 and is by design single
-  # architecture only and will be replaced by the C code version of M1
-
-  ################################
-  # Phase-4 Build cc_arch from M0 #
-  ################################
-
-  cc_arch-0_hex2 = run "cc_arch-0.hex2" M0 ["${src}/${stage0Arch}/cc_${m2libcArch}.M1" out];
-  cc_arch-1_hex2 = run "cc_arch-1.hex2" catm [out "${m2libc}/${m2libcArch}/ELF-${m2libcArch}.hex2" cc_arch-0_hex2];
-  cc_arch = run "cc_arch" hex2-0 [cc_arch-1_hex2 out];
-
-  ########################################
-  # Phase-5 Build M2-Planet from cc_arch #
-  ########################################
-
-  M2-0_c = run "M2-0.c" catm [
-    out
-    "${m2libc}/${m2libcArch}/linux/bootstrap.c"
-    "${src}/M2-Planet/cc.h"
-    "${m2libc}/bootstrappable.c"
-    "${src}/M2-Planet/cc_globals.c"
-    "${src}/M2-Planet/cc_reader.c"
-    "${src}/M2-Planet/cc_strings.c"
-    "${src}/M2-Planet/cc_types.c"
-    "${src}/M2-Planet/cc_core.c"
-    "${src}/M2-Planet/cc_macro.c"
-    "${src}/M2-Planet/cc.c"
-  ];
-  M2-0_M1 = run "M2-0.M1" cc_arch [M2-0_c out];
-  M2-0-0_M1 = run "M2-0-0.M1" catm [out "${m2libc}/${m2libcArch}/${m2libcArch}_defs.M1" "${m2libc}/${m2libcArch}/libc-core.M1" M2-0_M1];
-  M2-0_hex2 = run "M2-0.hex2" M0 [M2-0-0_M1 out];
-  M2-0-0_hex2 = run "M2-0-0.hex2" catm [out "${m2libc}/${m2libcArch}/ELF-${m2libcArch}.hex2" M2-0_hex2];
-  M2 = run "M2" hex2-0 [M2-0-0_hex2 out];
-
-  ############################################
-  # Phase-6 Build blood-elf-0 from C sources #
-  ############################################
-
-  blood-elf-0_M1 = run "blood-elf-0.M1" M2 [
-    "--architecture" m2libcArch
-    "-f" "${m2libc}/${m2libcArch}/linux/bootstrap.c"
-    "-f" "${m2libc}/bootstrappable.c"
-    "-f" "${src}/mescc-tools/stringify.c"
-    "-f" "${src}/mescc-tools/blood-elf.c"
-    "--bootstrap-mode"
-    "-o" out
-  ];
-
-  blood-elf-0-0_M1 = run "blood-elf-0-0.M1" catm [out "${m2libc}/${m2libcArch}/${m2libcArch}_defs.M1" "${m2libc}/${m2libcArch}/libc-core.M1" blood-elf-0_M1];
-  blood-elf-0_hex2 = run "blood-elf-0.hex2" M0 [blood-elf-0-0_M1 out];
-  blood-elf-0-0_hex2 = run "blood-elf-0-0.hex2" catm [out "${m2libc}/${m2libcArch}/ELF-${m2libcArch}.hex2" blood-elf-0_hex2];
-  blood-elf-0 = run "blood-elf-0" hex2-0 [blood-elf-0-0_hex2 out];
-
-  # This is the last stage where the binaries will not have debug info
-  # and the last piece built that isn't part of the output binaries
-
-  #####################################
-  # Phase-7 Build M1-0 from C sources #
-  #####################################
-
-  M1-macro-0_M1 = run "M1-macro-0.M1" M2 [
-    "--architecture" m2libcArch
-    "-f" "${m2libc}/${m2libcArch}/linux/bootstrap.c"
-    "-f" "${m2libc}/bootstrappable.c"
-    "-f" "${src}/mescc-tools/stringify.c"
-    "-f" "${src}/mescc-tools/M1-macro.c"
-    "--bootstrap-mode"
-    "--debug"
-    "-o" out
-  ];
-
-  M1-macro-0-footer_M1 = run "M1-macro-0-footer.M1" blood-elf-0 (bloodFlags ++ ["-f" M1-macro-0_M1 endianFlag "-o" out]);
-  M1-macro-0-0_M1 = run "M1-macro-0-0.M1" catm [out "${m2libc}/${m2libcArch}/${m2libcArch}_defs.M1" "${m2libc}/${m2libcArch}/libc-core.M1" M1-macro-0_M1 M1-macro-0-footer_M1];
-  M1-macro-0_hex2 = run "M1-macro-0.hex2" M0 [M1-macro-0-0_M1 out];
-  M1-macro-0-0_hex2 = run "M1-macro-0-0.hex2" catm [out "${m2libc}/${m2libcArch}/ELF-${m2libcArch}-debug.hex2" M1-macro-0_hex2];
-  M1-0 = run "M1-0" hex2-0 [M1-macro-0-0_hex2 out];
-
-  # This is the last stage where catm will need to be used and the last stage where
-  # M0 is used, as we will being using it's much more powerful and cross-platform
-  # version with a bunch of extra goodies.
-
-  #######################################
-  # Phase-8 Build hex2-1 from C sources #
-  #######################################
-
-  hex2_linker-0_M1 = run "hex2_linker-0.M1" M2 [
-    "--architecture" m2libcArch
-    "-f" "${m2libc}/sys/types.h"
-    "-f" "${m2libc}/stddef.h"
-    "-f" "${m2libc}/${m2libcArch}/linux/unistd.c"
-    "-f" "${m2libc}/${m2libcArch}/linux/fcntl.c"
-    "-f" "${m2libc}/fcntl.c"
-    "-f" "${m2libc}/${m2libcArch}/linux/sys/stat.c"
-    "-f" "${m2libc}/stdlib.c"
-    "-f" "${m2libc}/stdio.h"
-    "-f" "${m2libc}/stdio.c"
-    "-f" "${m2libc}/bootstrappable.c"
-    "-f" "${src}/mescc-tools/hex2.h"
-    "-f" "${src}/mescc-tools/hex2_linker.c"
-    "-f" "${src}/mescc-tools/hex2_word.c"
-    "-f" "${src}/mescc-tools/hex2.c"
-    "--debug"
-    "-o" out
-  ];
-
-  hex2_linker-0-footer_M1 = run "hex2_linker-0-footer.M1" blood-elf-0 (bloodFlags ++ ["-f" hex2_linker-0_M1 endianFlag "-o" out]);
-
-  hex2_linker-0_hex2 = run "hex2_linker-0.hex2" M1-0 [
-    "--architecture" m2libcArch
-    endianFlag
-    "-f" "${m2libc}/${m2libcArch}/${m2libcArch}_defs.M1"
-    "-f" "${m2libc}/${m2libcArch}/libc-full.M1"
-    "-f" hex2_linker-0_M1
-    "-f" hex2_linker-0-footer_M1
-    "-o" out
-  ];
-
-  hex2_linker-0-0_hex2 = run "hex2_linker-0-0.hex2" catm [out "${m2libc}/${m2libcArch}/ELF-${m2libcArch}-debug.hex2" hex2_linker-0_hex2];
-
-  hex2-1 = run "hex2-1" hex2-0 [hex2_linker-0-0_hex2 out];
-
-  # This is the last stage where we will be using the handwritten hex2 and instead
-  # be using the far more powerful, cross-platform version with a bunch more goodies
-
-  ###################################
-  # Phase-9 Build M1 from C sources #
-  ###################################
-
-  M1-macro-1_M1 = run "M1-macro-1.M1" M2 [
-    "--architecture" m2libcArch
-    "-f" "${m2libc}/sys/types.h"
-    "-f" "${m2libc}/stddef.h"
-    "-f" "${m2libc}/${m2libcArch}/linux/fcntl.c"
-    "-f" "${m2libc}/fcntl.c"
-    "-f" "${m2libc}/${m2libcArch}/linux/unistd.c"
-    "-f" "${m2libc}/string.c"
-    "-f" "${m2libc}/stdlib.c"
-    "-f" "${m2libc}/stdio.h"
-    "-f" "${m2libc}/stdio.c"
-    "-f" "${m2libc}/bootstrappable.c"
-    "-f" "${src}/mescc-tools/stringify.c"
-    "-f" "${src}/mescc-tools/M1-macro.c"
-    "--debug"
-    "-o" out
-  ];
-
-  M1-macro-1-footer_M1 = run "M1-macro-1-footer.M1" blood-elf-0 (bloodFlags ++ ["-f" M1-macro-1_M1 endianFlag "-o" out]);
-
-  M1-macro-1_hex2 = run "M1-macro-1.hex2" M1-0 [
-    "--architecture" m2libcArch
-    endianFlag
-    "-f" "${m2libc}/${m2libcArch}/${m2libcArch}_defs.M1"
-    "-f" "${m2libc}/${m2libcArch}/libc-full.M1"
-    "-f" M1-macro-1_M1
-    "-f" M1-macro-1-footer_M1
-    "-o" out
-  ];
-
-  M1 = run "M1" hex2-1 [
-    "--architecture" m2libcArch
-    endianFlag
-    "--base-address" baseAddress
-    "-f" "${m2libc}/${m2libcArch}/ELF-${m2libcArch}-debug.hex2"
-    "-f" M1-macro-1_hex2
-    "-o" out
-  ];
-
-  ######################################
-  # Phase-10 Build hex2 from C sources #
-  ######################################
-
-  hex2_linker-2_M1 = run "hex2_linker-2.M1" M2 [
-    "--architecture" m2libcArch
-    "-f" "${m2libc}/sys/types.h"
-    "-f" "${m2libc}/stddef.h"
-    "-f" "${m2libc}/${m2libcArch}/linux/unistd.c"
-    "-f" "${m2libc}/${m2libcArch}/linux/fcntl.c"
-    "-f" "${m2libc}/fcntl.c"
-    "-f" "${m2libc}/${m2libcArch}/linux/sys/stat.c"
-    "-f" "${m2libc}/stdlib.c"
-    "-f" "${m2libc}/stdio.h"
-    "-f" "${m2libc}/stdio.c"
-    "-f" "${m2libc}/bootstrappable.c"
-    "-f" "${src}/mescc-tools/hex2.h"
-    "-f" "${src}/mescc-tools/hex2_linker.c"
-    "-f" "${src}/mescc-tools/hex2_word.c"
-    "-f" "${src}/mescc-tools/hex2.c"
-    "--debug"
-    "-o" out
-  ];
-
-  hex2_linker-2-footer_M1 = run "hex2_linker-2-footer.M1" blood-elf-0 (bloodFlags ++ ["-f" hex2_linker-2_M1 endianFlag "-o" out]);
-
-  hex2_linker-2_hex2 = run "hex2_linker-2.hex2" M1 [
-    "--architecture" m2libcArch
-    endianFlag
-    "-f" "${m2libc}/${m2libcArch}/${m2libcArch}_defs.M1"
-    "-f" "${m2libc}/${m2libcArch}/libc-full.M1"
-    "-f" hex2_linker-2_M1
-    "-f" hex2_linker-2-footer_M1
-    "-o" out
-  ];
-
-  hex2 = run "hex2" hex2-1 [
-    "--architecture" m2libcArch
-    endianFlag
-    "--base-address" baseAddress
-    "-f" "${m2libc}/${m2libcArch}/ELF-${m2libcArch}-debug.hex2"
-    "-f" hex2_linker-2_hex2
-    "-o" out
-  ];
-
-  ######################################
-  # Phase-11 Build kaem from C sources #
-  ######################################
-
-  kaem_M1 = run "kaem.M1" M2 [
-    "--architecture" m2libcArch
-    "-f" "${m2libc}/sys/types.h"
-    "-f" "${m2libc}/stddef.h"
-    "-f" "${m2libc}/string.c"
-    "-f" "${m2libc}/${m2libcArch}/linux/unistd.c"
-    "-f" "${m2libc}/${m2libcArch}/linux/fcntl.c"
-    "-f" "${m2libc}/fcntl.c"
-    "-f" "${m2libc}/stdlib.c"
-    "-f" "${m2libc}/stdio.h"
-    "-f" "${m2libc}/stdio.c"
-    "-f" "${m2libc}/bootstrappable.c"
-    "-f" "${src}/mescc-tools/Kaem/kaem.h"
-    "-f" "${src}/mescc-tools/Kaem/variable.c"
-    "-f" "${src}/mescc-tools/Kaem/kaem_globals.c"
-    "-f" "${src}/mescc-tools/Kaem/kaem.c"
-    "--debug"
-    "-o" out
-  ];
-
-  kaem-footer_M1 = run "kaem-footer.M1" blood-elf-0 (bloodFlags ++ ["-f" kaem_M1 endianFlag "-o" out]);
-
-  kaem_hex2 = run "kaem.hex2" M1 [
-    "--architecture" m2libcArch
-    endianFlag
-    "-f" "${m2libc}/${m2libcArch}/${m2libcArch}_defs.M1"
-    "-f" "${m2libc}/${m2libcArch}/libc-full.M1"
-    "-f" kaem_M1
-    "-f" kaem-footer_M1
-    "-o" out
-  ];
-
-  kaem-unwrapped = run "kaem-unwrapped" hex2 [
-    "--architecture" m2libcArch
-    endianFlag
-    "-f" "${m2libc}/${m2libcArch}/ELF-${m2libcArch}-debug.hex2"
-    "-f" kaem_hex2
-    "--base-address" baseAddress
-    "-o" out
-  ];
-}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-extra/build.kaem b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-extra/build.kaem
deleted file mode 100644
index fb27eccab830..000000000000
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-extra/build.kaem
+++ /dev/null
@@ -1,39 +0,0 @@
-# This is a modified version of mescc-tools-extra/mescc-tools-extra.kaem
-# https://github.com/oriansj/mescc-tools-extra/blob/ec53af69d6d2119b47b369cd0ec37ac806e7ad60/mescc-tools-extra.kaem
-# - Paths to build inputs have been changed for nix
-# - Added additional step to create $out directory
-
-## Copyright (C) 2017 Jeremiah Orians
-## This file is part of mescc-tools.
-##
-## mescc-tools is free software: you can redistribute it and/or modify
-## it under the terms of the GNU General Public License as published by
-## the Free Software Foundation, either version 3 of the License, or
-## (at your option) any later version.
-##
-## mescc-tools is distributed in the hope that it will be useful,
-## but WITHOUT ANY WARRANTY; without even the implied warranty of
-## MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
-## GNU General Public License for more details.
-##
-## You should have received a copy of the GNU General Public License
-## along with mescc-tools.  If not, see <http://www.gnu.org/licenses/>.
-
-alias CC="${mescc-tools}/bin/M2-Mesoplanet --operating-system ${m2libcOS} --architecture ${m2libcArch} -f"
-cd ${src}/mescc-tools-extra
-
-# Create output folder
-CC mkdir.c -o ${TMP}/mkdir
-${TMP}/mkdir -p ${out}/bin
-
-CC sha256sum.c -o ${out}/bin/sha256sum
-CC match.c -o ${out}/bin/match
-CC mkdir.c -o ${out}/bin/mkdir
-CC untar.c -o ${out}/bin/untar
-CC ungz.c -o ${out}/bin/ungz
-CC unbz2.c -o ${out}/bin/unbz2
-CC catm.c -o ${out}/bin/catm
-CC cp.c -o ${out}/bin/cp
-CC chmod.c -o ${out}/bin/chmod
-CC rm.c -o ${out}/bin/rm
-CC replace.c -o ${out}/bin/replace
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-extra/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-extra/default.nix
deleted file mode 100644
index eee00491c446..000000000000
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools-extra/default.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{ lib
-, derivationWithMeta
-, kaem-unwrapped
-, mescc-tools
-, src
-, version
-, platforms
-, m2libcArch
-, m2libcOS
-}:
-derivationWithMeta {
-  inherit version src mescc-tools m2libcArch m2libcOS;
-  pname = "mescc-tools-extra";
-  builder = kaem-unwrapped;
-  args = [
-    "--verbose"
-    "--strict"
-    "--file"
-    ./build.kaem
-  ];
-
-  meta = with lib; {
-    description = "Collection of tools written for use in bootstrapping";
-    homepage = "https://github.com/oriansj/mescc-tools-extra";
-    license = licenses.gpl3Plus;
-    maintainers = teams.minimal-bootstrap.members;
-    inherit platforms;
-  };
-}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools/build.kaem b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools/build.kaem
deleted file mode 100644
index 128ff360fd2c..000000000000
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools/build.kaem
+++ /dev/null
@@ -1,204 +0,0 @@
-# This is a modified version of stage0-posix/x86/mescc-tools-full-kaem.kaem
-# https://github.com/oriansj/stage0-posix-x86/blob/56e6b8df3e95f4bc04f8b420a4cd8c82c70b9efa/mescc-tools-full-kaem.kaem
-# - Paths to build inputs have been changed for nix
-
-# Mes --- Maxwell Equations of Software
-# Copyright © 2017,2019 Jan Nieuwenhuizen <janneke@gnu.org>
-# Copyright © 2017,2019 Jeremiah Orians
-#
-# This file is part of Mes.
-#
-# Mes is free software; you can redistribute it and/or modify it
-# under the terms of the GNU General Public License as published by
-# the Free Software Foundation; either version 3 of the License, or (at
-# your option) any later version.
-#
-# Mes is distributed in the hope that it will be useful, but
-# WITHOUT ANY WARRANTY; without even the implied warranty of
-# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
-# GNU General Public License for more details.
-#
-# You should have received a copy of the GNU General Public License
-# along with Mes.  If not, see <http://www.gnu.org/licenses/>.
-
-${mkdir} -p ${out}/bin
-${cp} ${M2} ${out}/bin/M2
-${chmod} 0555 ${out}/bin/M2
-${cp} ${M1} ${out}/bin/M1
-${chmod} 0555 ${out}/bin/M1
-${cp} ${hex2} ${out}/bin/hex2
-${chmod} 0555 ${out}/bin/hex2
-
-# M2-Mesoplanet searches for runtime dependencies in environment variables
-# We can hardcode them with the "replace" utility from mescc-tools-extra
-${replace} \
-	--file ${src}/M2-Mesoplanet/cc.c \
-	--output ./cc_patched.c \
-	--match-on "env_lookup(\"M2LIBC_PATH\")" \
-	--replace-with "\"${m2libc}\""
-${replace} \
-	--file ${src}/M2-Mesoplanet/cc_spawn.c \
-	--output ./cc_spawn_patched.c \
-	--match-on "env_lookup(\"PATH\")" \
-	--replace-with "\"${out}/bin:\""
-
-###############################################
-# Phase-12 Build M2-Mesoplanet from M2-Planet #
-###############################################
-
-${M2} --architecture ${m2libcArch} \
-  -f ${m2libc}/sys/types.h \
-  -f ${m2libc}/stddef.h \
-  -f ${m2libc}/${m2libcArch}/linux/fcntl.c \
-  -f ${m2libc}/fcntl.c \
-  -f ${m2libc}/${m2libcArch}/linux/unistd.c \
-  -f ${m2libc}/${m2libcArch}/linux/sys/stat.c \
-  -f ${m2libc}/stdlib.c \
-  -f ${m2libc}/stdio.h \
-  -f ${m2libc}/stdio.c \
-  -f ${m2libc}/string.c \
-  -f ${m2libc}/bootstrappable.c \
-  -f ${src}/M2-Mesoplanet/cc.h \
-  -f ${src}/M2-Mesoplanet/cc_globals.c \
-  -f ${src}/M2-Mesoplanet/cc_env.c \
-  -f ${src}/M2-Mesoplanet/cc_reader.c \
-  -f ./cc_spawn_patched.c \
-  -f ${src}/M2-Mesoplanet/cc_core.c \
-  -f ${src}/M2-Mesoplanet/cc_macro.c \
-  -f ./cc_patched.c \
-  --debug \
-  -o ./M2-Mesoplanet-1.M1
-
-${blood-elf-0} ${endianFlag} ${bloodFlag} -f ./M2-Mesoplanet-1.M1 -o ./M2-Mesoplanet-1-footer.M1
-
-${M1} --architecture ${m2libcArch} \
-  ${endianFlag} \
-  -f ${m2libc}/${m2libcArch}/${m2libcArch}_defs.M1 \
-  -f ${m2libc}/${m2libcArch}/libc-full.M1 \
-  -f ./M2-Mesoplanet-1.M1 \
-  -f ./M2-Mesoplanet-1-footer.M1 \
-  -o ./M2-Mesoplanet-1.hex2
-
-${hex2} --architecture ${m2libcArch} \
-  ${endianFlag} \
-  --base-address ${baseAddress} \
-  -f ${m2libc}/${m2libcArch}/ELF-${m2libcArch}-debug.hex2 \
-  -f ./M2-Mesoplanet-1.hex2 \
-  -o ${out}/bin/M2-Mesoplanet
-
-#################################################
-# Phase-13 Build final blood-elf from C sources #
-#################################################
-
-${M2} --architecture ${m2libcArch} \
-	-f ${m2libc}/sys/types.h \
-	-f ${m2libc}/stddef.h \
-	-f ${m2libc}/${m2libcArch}/linux/fcntl.c \
-	-f ${m2libc}/fcntl.c \
-	-f ${m2libc}/${m2libcArch}/linux/unistd.c \
-	-f ${m2libc}/stdlib.c \
-	-f ${m2libc}/stdio.h \
-	-f ${m2libc}/stdio.c \
-	-f ${m2libc}/bootstrappable.c \
-	-f ${src}/mescc-tools/stringify.c \
-	-f ${src}/mescc-tools/blood-elf.c \
-	--debug \
-	-o ./blood-elf-1.M1
-
-${blood-elf-0} ${endianFlag} ${bloodFlag} -f ./blood-elf-1.M1 -o ./blood-elf-1-footer.M1
-
-${M1} --architecture ${m2libcArch} \
-	${endianFlag} \
-	-f ${m2libc}/${m2libcArch}/${m2libcArch}_defs.M1 \
-	-f ${m2libc}/${m2libcArch}/libc-full.M1 \
-	-f ./blood-elf-1.M1 \
-	-f ./blood-elf-1-footer.M1 \
-	-o ./blood-elf-1.hex2
-
-${hex2} --architecture ${m2libcArch} \
-	${endianFlag} \
-	--base-address ${baseAddress} \
-	-f ${m2libc}/${m2libcArch}/ELF-${m2libcArch}-debug.hex2 \
-	-f ./blood-elf-1.hex2 \
-	-o ${out}/bin/blood-elf
-
-# Now we have our shipping debuggable blood-elf, the rest will be down hill from
-# here as we have ALL of the core pieces of compiling and assembling debuggable
-# programs in a debuggable form with corresponding C source code.
-
-#############################################
-# Phase-14 Build get_machine from C sources #
-#############################################
-
-${M2} --architecture ${m2libcArch} \
-	-f ${m2libc}/sys/types.h \
-	-f ${m2libc}/stddef.h \
-	-f ${m2libc}/${m2libcArch}/linux/unistd.c \
-	-f ${m2libc}/${m2libcArch}/linux/fcntl.c \
-	-f ${m2libc}/fcntl.c \
-	-f ${m2libc}/stdlib.c \
-	-f ${m2libc}/stdio.h \
-	-f ${m2libc}/stdio.c \
-	-f ${m2libc}/bootstrappable.c \
-	-f ${src}/mescc-tools/get_machine.c \
-	--debug \
-	-o get_machine.M1
-
-${out}/bin/blood-elf ${endianFlag} ${bloodFlag} -f ./get_machine.M1 -o ./get_machine-footer.M1
-
-${M1} --architecture ${m2libcArch} \
-	${endianFlag} \
-	-f ${m2libc}/${m2libcArch}/${m2libcArch}_defs.M1 \
-	-f ${m2libc}/${m2libcArch}/libc-full.M1 \
-	-f ./get_machine.M1 \
-	-f ./get_machine-footer.M1 \
-	-o ./get_machine.hex2
-
-${hex2} --architecture ${m2libcArch} \
-	${endianFlag} \
-	--base-address ${baseAddress} \
-	-f ${m2libc}/${m2libcArch}/ELF-${m2libcArch}-debug.hex2 \
-	-f ./get_machine.hex2 \
-	-o ${out}/bin/get_machine
-
-############################################
-# Phase-15 Build M2-Planet from M2-Planet  #
-############################################
-
-${M2} --architecture ${m2libcArch} \
-	-f ${m2libc}/sys/types.h \
-	-f ${m2libc}/stddef.h \
-	-f ${m2libc}/${m2libcArch}/linux/unistd.c \
-	-f ${m2libc}/${m2libcArch}/linux/fcntl.c \
-	-f ${m2libc}/fcntl.c \
-	-f ${m2libc}/stdlib.c \
-	-f ${m2libc}/stdio.h \
-	-f ${m2libc}/stdio.c \
-	-f ${m2libc}/bootstrappable.c \
-	-f ${src}/M2-Planet/cc.h \
-	-f ${src}/M2-Planet/cc_globals.c \
-	-f ${src}/M2-Planet/cc_reader.c \
-	-f ${src}/M2-Planet/cc_strings.c \
-	-f ${src}/M2-Planet/cc_types.c \
-	-f ${src}/M2-Planet/cc_core.c \
-	-f ${src}/M2-Planet/cc_macro.c \
-	-f ${src}/M2-Planet/cc.c \
-	--debug \
-	-o ./M2-1.M1
-
-${out}/bin/blood-elf ${endianFlag} ${bloodFlag} -f ./M2-1.M1 -o ./M2-1-footer.M1
-
-${M1} --architecture ${m2libcArch} \
-	${endianFlag} \
-	-f ${m2libc}/${m2libcArch}/${m2libcArch}_defs.M1 \
-	-f ${m2libc}/${m2libcArch}/libc-full.M1 \
-	-f ./M2-1.M1 \
-	-f ./M2-1-footer.M1 \
-	-o ./M2-1.hex2
-
-${hex2} --architecture ${m2libcArch} \
-	${endianFlag} \
-	--base-address ${baseAddress} \
-	-f ${m2libc}/${m2libcArch}/ELF-${m2libcArch}-debug.hex2 \
-	-f ./M2-1.hex2 \
-	-o ${out}/bin/M2-Planet
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools/default.nix
deleted file mode 100644
index 4a9c734981e2..000000000000
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/mescc-tools/default.nix
+++ /dev/null
@@ -1,90 +0,0 @@
-{ lib
-, derivationWithMeta
-, hostPlatform
-, kaem-unwrapped
-, M1
-, M2
-, blood-elf-0
-, hex2
-, m2libc
-, src
-, version
-, platforms
-, m2libcArch
-, baseAddress
-}:
-
-let
-  endianFlag = if hostPlatform.isLittleEndian then "--little-endian" else "--big-endian";
-  bloodFlag = if hostPlatform.is64bit then "--64" else " ";
-
-  # We need a few tools from mescc-tools-extra to assemble the output folder
-  buildMesccToolsExtraUtil = name:
-    derivationWithMeta {
-      pname = "mescc-tools-extra-${name}";
-      builder = kaem-unwrapped;
-      args = [
-        "--verbose"
-        "--strict"
-        "--file"
-        (builtins.toFile "build-${name}.kaem" ''
-          ''${M2} --architecture ${m2libcArch} \
-            -f ''${m2libc}/sys/types.h \
-            -f ''${m2libc}/stddef.h \
-            -f ''${m2libc}/${m2libcArch}/linux/fcntl.c \
-            -f ''${m2libc}/fcntl.c \
-            -f ''${m2libc}/${m2libcArch}/linux/unistd.c \
-            -f ''${m2libc}/${m2libcArch}/linux/sys/stat.c \
-            -f ''${m2libc}/stdlib.c \
-            -f ''${m2libc}/stdio.h \
-            -f ''${m2libc}/stdio.c \
-            -f ''${m2libc}/string.c \
-            -f ''${m2libc}/bootstrappable.c \
-            -f ''${src}/mescc-tools-extra/${name}.c \
-            --debug \
-            -o ${name}.M1
-
-          ''${blood-elf-0} ${endianFlag} ${bloodFlag} -f ${name}.M1 -o ${name}-footer.M1
-
-          ''${M1} --architecture ${m2libcArch} \
-            ${endianFlag} \
-            -f ''${m2libc}/${m2libcArch}/${m2libcArch}_defs.M1 \
-            -f ''${m2libc}/${m2libcArch}/libc-full.M1 \
-            -f ${name}.M1 \
-            -f ${name}-footer.M1 \
-            -o ${name}.hex2
-
-          ''${hex2} --architecture ${m2libcArch} \
-            ${endianFlag} \
-            -f ''${m2libc}/${m2libcArch}/ELF-${m2libcArch}-debug.hex2 \
-            -f ${name}.hex2 \
-            --base-address ${baseAddress} \
-            -o ''${out}
-        '')
-      ];
-      inherit version M1 M2 blood-elf-0 hex2 m2libc src;
-    };
-  mkdir = buildMesccToolsExtraUtil "mkdir";
-  cp = buildMesccToolsExtraUtil "cp";
-  chmod = buildMesccToolsExtraUtil "chmod";
-  replace = buildMesccToolsExtraUtil "replace";
-in
-derivationWithMeta {
-  pname = "mescc-tools";
-  builder = kaem-unwrapped;
-  args = [
-    "--verbose"
-    "--strict"
-    "--file"
-    ./build.kaem
-  ];
-  inherit version M1 M2 blood-elf-0 hex2 mkdir cp chmod replace m2libc src m2libcArch baseAddress bloodFlag endianFlag;
-
-  meta = with lib; {
-    description = "Collection of tools written for use in bootstrapping";
-    homepage = "https://github.com/oriansj/mescc-tools";
-    license = licenses.gpl3Plus;
-    maintainers = teams.minimal-bootstrap.members;
-    inherit platforms;
-  };
-}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/platforms.nix b/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/platforms.nix
deleted file mode 100644
index 53147df33444..000000000000
--- a/pkgs/os-specific/linux/minimal-bootstrap/stage0-posix/platforms.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-# Platform specific constants
-{ lib
-, hostPlatform
-}:
-
-rec {
-  # meta.platforms
-  platforms = [
-    "aarch64-linux"
-    "i686-linux"
-    "x86_64-linux"
-  ];
-
-  # system arch as used within the stage0 project
-  stage0Arch = {
-    "aarch64-linux" = "AArch64";
-    "i686-linux"    = "x86";
-    "x86_64-linux"  = "AMD64";
-  }.${hostPlatform.system} or (throw "Unsupported system: ${hostPlatform.system}");
-
-  # lower-case form is widely used by m2libc
-  m2libcArch = lib.toLower stage0Arch;
-
-  # Passed to M2-Mesoplanet as --operating-system
-  m2libcOS = if hostPlatform.isLinux then "linux" else throw "Unsupported system: ${hostPlatform.system}";
-
-  baseAddress = {
-    "aarch64-linux" = "0x00600000";
-    "i686-linux"    = "0x08048000";
-    "x86_64-linux"  = "0x00600000";
-  }.${hostPlatform.system} or (throw "Unsupported system: ${hostPlatform.system}");
-}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/bootstrappable.nix b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/bootstrappable.nix
index 83d89012b0fc..b0a6fdd417b9 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/bootstrappable.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/bootstrappable.nix
@@ -10,7 +10,7 @@
 { lib
 , callPackage
 , fetchurl
-, kaem
+, stage0-posix
 , mes
 , mes-libc
 }:
@@ -24,7 +24,7 @@ let
     url = "https://gitlab.com/janneke/tinycc/-/archive/${rev}/tinycc-${rev}.tar.gz";
     sha256 = "1a0cw9a62qc76qqn5sjmp3xrbbvsz2dxrw21lrnx9q0s74mwaxbq";
   };
-  src = (kaem.runCommand "tinycc-bootstrappable-${version}-source" {} ''
+  src = (stage0-posix.kaem.runCommand "tinycc-bootstrappable-${version}-source" {} ''
     ungz --file ${tarball} --output tinycc.tar
     mkdir -p ''${out}
     cd ''${out}
@@ -47,8 +47,8 @@ let
   pname = "tinycc-boot-mes";
 
   tinycc-boot-mes = rec {
-    compiler = kaem.runCommand "${pname}-${version}" {
-      passthru.tests.get-version = result: kaem.runCommand "${pname}-get-version-${version}" {} ''
+    compiler = stage0-posix.kaem.runCommand "${pname}-${version}" {
+      passthru.tests.get-version = result: stage0-posix.kaem.runCommand "${pname}-get-version-${version}" {} ''
         ${result}/bin/tcc -version
         mkdir ''${out}
       '';
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/common.nix b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/common.nix
index 28dde3298767..972823a813a9 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/common.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/common.nix
@@ -1,5 +1,5 @@
 { lib
-, kaem
+, stage0-posix
 , mes-libc
 }:
 
@@ -15,14 +15,14 @@ rec {
     }:
     let
 
-    crt = kaem.runCommand "crt" {} ''
+    crt = stage0-posix.kaem.runCommand "crt" {} ''
       mkdir -p ''${out}/lib
       ${tcc}/bin/tcc ${mes-libc.CFLAGS} -c -o ''${out}/lib/crt1.o ${mes-libc}/lib/crt1.c
       ${tcc}/bin/tcc ${mes-libc.CFLAGS} -c -o ''${out}/lib/crtn.o ${mes-libc}/lib/crtn.c
       ${tcc}/bin/tcc ${mes-libc.CFLAGS} -c -o ''${out}/lib/crti.o ${mes-libc}/lib/crti.c
     '';
 
-    library = lib: options: source: kaem.runCommand "${lib}.a" {} ''
+    library = lib: options: source: stage0-posix.kaem.runCommand "${lib}.a" {} ''
       ${tcc}/bin/tcc ${options} -c -o ${lib}.o ${source}
       ${tcc}/bin/tcc -ar cr ''${out} ${lib}.o
     '';
@@ -31,7 +31,7 @@ rec {
     libc = library "libc" mes-libc.CFLAGS "${mes-libc}/lib/libc.c";
     libgetopt = library "libgetopt" mes-libc.CFLAGS "${mes-libc}/lib/libgetopt.c";
   in
-  kaem.runCommand "${pname}-libs-${version}" {} ''
+  stage0-posix.kaem.runCommand "${pname}-libs-${version}" {} ''
     mkdir -p ''${out}/lib
     cp ${crt}/lib/crt1.o ''${out}/lib
     cp ${crt}/lib/crtn.o ''${out}/lib
@@ -54,14 +54,14 @@ rec {
       options = lib.strings.concatStringsSep " " buildOptions;
       libtccOptions = lib.strings.concatStringsSep " "
         (["-c" "-D" "TCC_TARGET_I386=1" ] ++ libtccBuildOptions);
-      compiler =  kaem.runCommand "${pname}-${version}" {
+      compiler =  stage0-posix.kaem.runCommand "${pname}-${version}" {
         inherit pname version meta;
         passthru.tests = rec {
-          get-version = result: kaem.runCommand "${pname}-get-version-${version}" {} ''
+          get-version = result: stage0-posix.kaem.runCommand "${pname}-get-version-${version}" {} ''
             ${result}/bin/tcc -version
             mkdir ''${out}
           '';
-          chain = result: kaem.runCommand "${pname}-chain-${version}" {} ''
+          chain = result: stage0-posix.kaem.runCommand "${pname}-chain-${version}" {} ''
             echo ${prev.compiler.tests.chain or prev.compiler.tests.get-version};
             ${result}/bin/tcc -version
             mkdir ''${out}
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/mes.nix b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/mes.nix
index 55f6321412db..93c6fe9a3c04 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/mes.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/mes.nix
@@ -7,7 +7,7 @@
 { lib
 , fetchurl
 , callPackage
-, kaem
+, stage0-posix
 , tinycc-bootstrappable
 }:
 let
@@ -20,7 +20,7 @@ let
     url = "https://repo.or.cz/tinycc.git/snapshot/${rev}.tar.gz";
     sha256 = "11idrvbwfgj1d03crv994mpbbbyg63j1k64lw1gjy7mkiifw2xap";
   };
-  src = (kaem.runCommand "tinycc-${version}-source" {} ''
+  src = (stage0-posix.kaem.runCommand "tinycc-${version}-source" {} ''
     ungz --file ${tarball} --output tinycc.tar
     mkdir -p ''${out}
     cd ''${out}
@@ -40,7 +40,7 @@ let
     platforms = [ "i686-linux" ];
   };
 
-  tccdefs = kaem.runCommand "tccdefs-${version}" {} ''
+  tccdefs = stage0-posix.kaem.runCommand "tccdefs-${version}" {} ''
     mkdir ''${out}
     ${tinycc-bootstrappable.compiler}/bin/tcc \
       -B ${tinycc-bootstrappable.libs}/lib \
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/utils.nix b/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
index cc8c04619169..eefe710c687e 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/utils.nix
@@ -1,8 +1,7 @@
 { lib
 , buildPlatform
 , callPackage
-, kaem
-, mescc-tools-extra
+, stage0-posix
 , checkMeta
 }:
 rec {
@@ -34,7 +33,7 @@ rec {
       inherit name text;
       passAsFile = [ "text" ];
 
-      builder = "${kaem}/bin/kaem";
+      builder = "${stage0-posix.kaem}/bin/kaem";
       args = [
         "--verbose"
         "--strict"
@@ -50,7 +49,7 @@ rec {
         ''))
       ];
 
-      PATH = lib.makeBinPath [ mescc-tools-extra ];
+      PATH = lib.makeBinPath [ stage0-posix.mescc-tools-extra ];
       destinationDir = builtins.dirOf destination;
       inherit destination;
     };
diff --git a/pkgs/os-specific/linux/stage0-posix/bootstrap-sources.nix b/pkgs/os-specific/linux/stage0-posix/bootstrap-sources.nix
new file mode 100644
index 000000000000..7f2e8ab81a39
--- /dev/null
+++ b/pkgs/os-specific/linux/stage0-posix/bootstrap-sources.nix
@@ -0,0 +1,96 @@
+{ hostPlatform
+}:
+
+rec {
+  name = "stage0-posix-${version}-source";
+  version = "1.6.0";
+  rev = "Release_${version}";
+  outputHashAlgo = "sha256";
+  outputHash = "sha256-epUaShjKiAd749ICvc6rS6WhUkS8R4heKuPdwUjEtsQ=";
+
+  /*
+  Since `make-minimal-bootstrap-sources` requires nixpkgs and nix it
+  will create a circular dependency if it is used in place of the
+  binary bootstrap-files.  To break the circular dependency,
+  `minimal-bootstrap-sources` extends `make-minimal-bootstrap-sources`
+  by adding Fixed Output Derivation (FOD) attributes.  These cause
+  the builder to be skipped if the expected output is found (by
+  its hash) in the store or on a substituter.
+
+  # How do I update the hash?
+
+  Run the following command:
+  ```
+  nix hash path $(nix build --print-out-paths -f '<nixpkgs>' make-minimal-bootstrap-sources)
+  ```
+
+  # Why do we need this `.nar` archive?
+
+  This archive exists only because of a quirk/limitation of Nix: in
+  restricted mode the builtin fetchers can download only single
+  files; they have no way to unpack multi-file archives except for
+  NAR archives:
+
+  https://github.com/NixOS/nixpkgs/pull/232576#issuecomment-1592415619
+
+  # Why don't we have to upload this to tarballs.nixos.org like the binary bootstrap-files did?
+
+  Unlike this archive, the binary bootstrap-files contained binaries,
+  which meant that we had to:
+
+  1. Make sure they came from a trusted builder (Hydra)
+  2. Keep careful track of exactly what toolchain (i.e. nixpkgs
+     commit) that builder used to create them.
+  3. Keep copies of the built binaries, in case the toolchains that
+     produced them failed to be perfectly deterministic.
+
+  The curated archives at tarballs.nixos.org exist in order to
+  satisfy these requirements.
+
+  The second point created a significant burden: since the nixpkgs
+  toolchain used to build a given copy of the binary bootstrap-files
+  itself used a *previous* copy of the bootstrap-files, this meant
+  we had to track the provenance of all bootstrap-files tarballs
+  ever used, for all eternity.  There was no explanation of where
+  the "original" bootstrap-files came from: turtles all the way
+  down.  In spite of all this effort we still can't be sure of our
+  ability to reproduce the binary bootstrap-files, since the
+  compilers that built them don't always produce exactly bit-for-bit
+  deterministic results.
+
+  Since this archive contains no binaries and uses a format (NAR)
+  specifically designed for bit-exact reproducibility, none of the
+  requirements above apply to `minimal-bootstrap-sources`.
+  */
+  minimal-bootstrap-sources = derivation {
+    inherit name;
+    system = hostPlatform.system;
+    outputHashMode = "recursive";
+    inherit outputHashAlgo outputHash;
+
+    # This builder always fails, but fortunately Nix will print the
+    # "builder", which is really the error message that we want the
+    # user to see.
+    builder = ''
+      #
+      #
+      # Neither your store nor your substituters seems to have:
+      #
+      #  ${builtins.placeholder "out"}
+      #
+      # You can create this path from an already-bootstrapped nixpkgs
+      # using the following command:
+      #
+      #   nix-build '<nixpkgs>' -A make-minimal-bootstrap-sources
+      #
+      # Or, if you prefer, you can create this file using only `git`,
+      # `nix`, and `xz`.  For the commands needed in order to do this,
+      # see `make-bootstrap-sources.nix`.  Once you have the manual
+      # result, do:
+      #
+      #   nix-store --add-fixed --recursive ${outputHashAlgo} ./${name}
+      #
+      # to add it to your store.
+    '';
+  };
+}
diff --git a/pkgs/os-specific/linux/stage0-posix/default.nix b/pkgs/os-specific/linux/stage0-posix/default.nix
new file mode 100644
index 000000000000..9f3d61b92bc9
--- /dev/null
+++ b/pkgs/os-specific/linux/stage0-posix/default.nix
@@ -0,0 +1,27 @@
+{ lib
+, newScope
+}:
+
+lib.makeScope newScope (self: with self; {
+  inherit (callPackage ./platforms.nix { }) platforms stage0Arch m2libcArch m2libcOS baseAddress;
+
+  inherit (self.callPackage ./bootstrap-sources.nix {}) version minimal-bootstrap-sources;
+
+  src = minimal-bootstrap-sources;
+
+  m2libc = src + "/M2libc";
+
+  hex0 = callPackage ./hex0.nix { };
+  inherit (self.hex0) hex0-seed;
+
+  kaem = callPackage ./kaem { };
+  kaem-minimal = callPackage ./kaem/minimal.nix { };
+
+  mescc-tools-boot = callPackage ./mescc-tools-boot.nix { };
+
+  inherit (self.mescc-tools-boot) blood-elf-0 hex2 kaem-unwrapped M1 M2;
+
+  mescc-tools = callPackage ./mescc-tools { };
+
+  mescc-tools-extra = callPackage ./mescc-tools-extra { };
+})
diff --git a/pkgs/os-specific/linux/stage0-posix/hex0.nix b/pkgs/os-specific/linux/stage0-posix/hex0.nix
new file mode 100644
index 000000000000..96a1be6903bf
--- /dev/null
+++ b/pkgs/os-specific/linux/stage0-posix/hex0.nix
@@ -0,0 +1,49 @@
+{ lib
+, minimal-bootstrap
+, hostPlatform
+, src
+, version
+, platforms
+, stage0Arch
+}:
+
+let
+  hash = {
+    "AArch64" = "sha256-XTPsoKeI6wTZAF0UwEJPzuHelWOJe//wXg4HYO0dEJo=";
+    "AMD64"   = "sha256-RCgK9oZRDQUiWLVkcIBSR2HeoB+Bh0czthrpjFEkCaY=";
+    "x86"     = "sha256-QU3RPGy51W7M2xnfFY1IqruKzusrSLU+L190ztN6JW8=";
+  }.${stage0Arch} or (throw "Unsupported system: ${hostPlatform.system}");
+
+  # Pinned from https://github.com/oriansj/stage0-posix/commit/3189b5f325b7ef8b88e3edec7c1cde4fce73c76c
+  # This 256 byte seed is the only pre-compiled binary in the bootstrap chain.
+  hex0-seed = import <nix/fetchurl.nix> {
+    name = "hex0-seed";
+    url = "https://github.com/oriansj/bootstrap-seeds/raw/b1263ff14a17835f4d12539226208c426ced4fba/POSIX/${stage0Arch}/hex0-seed";
+    executable = true;
+    inherit hash;
+  };
+in
+minimal-bootstrap.derivationWithMeta {
+  inherit version;
+  pname = "hex0";
+  builder = hex0-seed;
+  args = [
+    "${src}/${stage0Arch}/hex0_${stage0Arch}.hex0"
+    (placeholder "out")
+  ];
+
+  meta = with lib; {
+    description = "Minimal assembler for bootstrapping";
+    homepage = "https://github.com/oriansj/stage0-posix";
+    license = licenses.gpl3Plus;
+    maintainers = teams.minimal-bootstrap.members;
+    inherit platforms;
+  };
+
+  passthru = { inherit hex0-seed; };
+
+  # Ensure the untrusted hex0-seed binary produces a known-good hex0
+  outputHashMode = "recursive";
+  outputHashAlgo = "sha256";
+  outputHash = hash;
+}
diff --git a/pkgs/os-specific/linux/stage0-posix/kaem/default.nix b/pkgs/os-specific/linux/stage0-posix/kaem/default.nix
new file mode 100644
index 000000000000..cd9e31b444e7
--- /dev/null
+++ b/pkgs/os-specific/linux/stage0-posix/kaem/default.nix
@@ -0,0 +1,52 @@
+{ lib
+, minimal-bootstrap
+, writeText
+, kaem
+, kaem-unwrapped
+, mescc-tools
+, mescc-tools-extra
+, version
+, platforms
+}:
+
+# Once mescc-tools-extra is available we can install kaem at /bin/kaem
+# to make it findable in environments
+minimal-bootstrap.derivationWithMeta {
+  inherit version kaem-unwrapped;
+  pname = "kaem";
+  builder = kaem-unwrapped;
+  args = [
+    "--verbose"
+    "--strict"
+    "--file"
+    (builtins.toFile "kaem-wrapper.kaem" ''
+      mkdir -p ''${out}/bin
+      cp ''${kaem-unwrapped} ''${out}/bin/kaem
+      chmod 555 ''${out}/bin/kaem
+    '')
+  ];
+  PATH = lib.makeBinPath [ mescc-tools-extra ];
+
+  passthru.runCommand = name: env: buildCommand:
+    minimal-bootstrap.derivationWithMeta ({
+      inherit name;
+
+      builder = "${kaem}/bin/kaem";
+      args = [
+        "--verbose"
+        "--strict"
+        "--file"
+        (writeText "${name}-builder" buildCommand)
+      ];
+
+      PATH = lib.makeBinPath ((env.nativeBuildInputs or []) ++ [ kaem mescc-tools mescc-tools-extra ]);
+    } // (builtins.removeAttrs env [ "nativeBuildInputs" ]));
+
+  meta = with lib; {
+    description = "Minimal build tool for running scripts on systems that lack any shell";
+    homepage = "https://github.com/oriansj/mescc-tools";
+    license = licenses.gpl3Plus;
+    maintainers = teams.minimal-bootstrap.members;
+    inherit platforms;
+  };
+}
diff --git a/pkgs/os-specific/linux/stage0-posix/kaem/minimal.nix b/pkgs/os-specific/linux/stage0-posix/kaem/minimal.nix
new file mode 100644
index 000000000000..1e24caacb909
--- /dev/null
+++ b/pkgs/os-specific/linux/stage0-posix/kaem/minimal.nix
@@ -0,0 +1,26 @@
+{ lib
+, minimal-bootstrap
+, src
+, hex0
+, version
+, platforms
+, stage0Arch
+}:
+minimal-bootstrap.derivationWithMeta {
+  inherit version;
+  pname = "kaem-minimal";
+  builder = hex0;
+  args = [
+    "${src}/${stage0Arch}/kaem-minimal.hex0"
+    (placeholder "out")
+  ];
+
+  meta = with lib; {
+    description = "First stage minimal scriptable build tool for bootstrapping";
+    homepage = "https://github.com/oriansj/stage0-posix";
+    license = licenses.gpl3Plus;
+    maintainers = teams.minimal-bootstrap.members;
+    inherit platforms;
+  };
+}
+
diff --git a/pkgs/os-specific/linux/stage0-posix/make-bootstrap-sources.nix b/pkgs/os-specific/linux/stage0-posix/make-bootstrap-sources.nix
new file mode 100644
index 000000000000..6cc7cddb82af
--- /dev/null
+++ b/pkgs/os-specific/linux/stage0-posix/make-bootstrap-sources.nix
@@ -0,0 +1,58 @@
+# Packaged source files for the first bootstrapping stage.
+#
+# We don't have access to utilities such as fetchgit and fetchzip since this
+# is this is part of the bootstrap process and would introduce a circular
+# dependency. The only tool we have to fetch source trees is `import <nix/fetchurl.nix>`
+# with the unpack option, taking a NAR file as input. This requires source
+# tarballs to be repackaged.
+#
+# To build:
+#
+#   nix-build '<nixpkgs>' -A make-minimal-bootstrap-sources
+#
+
+{ lib
+, hostPlatform
+, fetchFromGitHub
+, fetchpatch
+}:
+
+let
+  expected = import ./bootstrap-sources.nix { inherit hostPlatform; };
+in
+
+fetchFromGitHub {
+  inherit (expected) name rev;
+  owner = "oriansj";
+  repo = "stage0-posix";
+  sha256 = expected.outputHash;
+  fetchSubmodules = true;
+  postFetch = ''
+    # Seed binaries will be fetched separately
+    echo "Removing seed binaries"
+    rm -rf $out/bootstrap-seeds/*
+
+    # Remove vendored/duplicate M2libc's
+    echo "Removing duplicate M2libc"
+    rm -rf \
+      $out/M2-Mesoplanet/M2libc \
+      $out/M2-Planet/M2libc \
+      $out/mescc-tools/M2libc \
+      $out/mescc-tools-extra/M2libc
+
+    # aarch64: syscall: mkdir -> mkdirat
+    # https://github.com/oriansj/M2libc/pull/17
+    patch -Np1 -d $out/M2libc -i ${(fetchpatch {
+      url = "https://github.com/oriansj/M2libc/commit/ff7c3023b3ab6cfcffc5364620b25f8d0279e96b.patch";
+      hash = "sha256-QAKddv4TixIQHpFa9SVu9fAkeKbzhQaxjaWzW2yJy7A=";
+    })}
+  '';
+
+  meta = with lib; {
+    description = "Packaged sources for the first bootstrapping stage";
+    homepage = "https://github.com/oriansj/stage0-posix";
+    license = licenses.gpl3Plus;
+    maintainers = teams.minimal-bootstrap.members;
+    platforms = platforms.all;
+  };
+}
diff --git a/pkgs/os-specific/linux/stage0-posix/mescc-tools-boot.nix b/pkgs/os-specific/linux/stage0-posix/mescc-tools-boot.nix
new file mode 100644
index 000000000000..0065a6c0b878
--- /dev/null
+++ b/pkgs/os-specific/linux/stage0-posix/mescc-tools-boot.nix
@@ -0,0 +1,358 @@
+# Mes --- Maxwell Equations of Software
+# Copyright © 2017,2019 Jan Nieuwenhuizen <janneke@gnu.org>
+# Copyright © 2017,2019 Jeremiah Orians
+#
+# This file is part of Mes.
+#
+# Mes is free software; you can redistribute it and/or modify it
+# under the terms of the GNU General Public License as published by
+# the Free Software Foundation; either version 3 of the License, or (at
+# your option) any later version.
+#
+# Mes is distributed in the hope that it will be useful, but
+# WITHOUT ANY WARRANTY; without even the implied warranty of
+# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+# GNU General Public License for more details.
+#
+# You should have received a copy of the GNU General Public License
+# along with Mes.  If not, see <http://www.gnu.org/licenses/>.
+
+# This is a translation of stage0-posix/stage0-posix/x86/mescc-tools-mini-kaem.kaem to nix
+# https://github.com/oriansj/stage0-posix-x86/blob/56e6b8df3e95f4bc04f8b420a4cd8c82c70b9efa/mescc-tools-mini-kaem.kaem
+#
+# We have access to mini-kaem at this point but it doesn't support substituting
+# environment variables. Without variables there's no way of passing in store inputs,
+# or the $out path, other than as command line arguments directly
+
+# Warning all binaries prior to the use of blood-elf will not be readable by
+# Objdump, you may need to use ndism or gdb to view the assembly in the binary.
+
+{ lib
+, minimal-bootstrap
+, hostPlatform
+, hex0
+, m2libc
+, src
+, version
+, platforms
+, stage0Arch
+, m2libcArch
+, baseAddress
+}:
+rec {
+  out = placeholder "out";
+
+  endianFlag = if hostPlatform.isLittleEndian then "--little-endian" else "--big-endian";
+
+  bloodFlags = lib.optional hostPlatform.is64bit "--64";
+
+  run = pname: builder: args:
+    minimal-bootstrap.derivationWithMeta {
+      inherit pname version builder args;
+
+      meta = with lib; {
+        description = "Collection of tools written for use in bootstrapping";
+        homepage = "https://github.com/oriansj/stage0-posix";
+        license = licenses.gpl3Plus;
+        maintainers = teams.minimal-bootstrap.members;
+        inherit platforms;
+      };
+    };
+
+  ################################
+  # Phase-1 Build hex1 from hex0 #
+  ################################
+
+  hex1 = run "hex1" hex0 ["${src}/${stage0Arch}/hex1_${stage0Arch}.hex0" out];
+
+  # hex1 adds support for single character labels and is available in various forms
+  # in mescc-tools/x86_bootstrap to allow you various ways to verify correctness
+
+  ################################
+  # Phase-2 Build hex2 from hex1 #
+  ################################
+
+  hex2-0 = run "hex2" hex1 ["${src}/${stage0Arch}/hex2_${stage0Arch}.hex1" out];
+
+  # hex2 adds support for long labels and absolute addresses thus allowing it
+  # to function as an effective linker for later stages of the bootstrap
+  # This is a minimal version which will be used to bootstrap a much more advanced
+  # version in a later stage.
+
+  #################################
+  # Phase-2b Build catm from hex2 #
+  #################################
+
+  catm =
+    if hostPlatform.isAarch64 then
+      run "catm" hex1 ["${src}/${stage0Arch}/catm_${stage0Arch}.hex1" out]
+    else
+      run "catm" hex2-0 ["${src}/${stage0Arch}/catm_${stage0Arch}.hex2" out];
+
+  # catm removes the need for cat or shell support for redirection by providing
+  # equivalent functionality via catm output_file input1 input2 ... inputN
+
+  ##############################
+  # Phase-3 Build M0 from hex2 #
+  ##############################
+
+  M0_hex2 = run "M0.hex2" catm [out "${m2libc}/${m2libcArch}/ELF-${m2libcArch}.hex2" "${src}/${stage0Arch}/M0_${stage0Arch}.hex2"];
+  M0 = run "M0" hex2-0 [M0_hex2 out];
+
+  # M0 is the architecture specific version of M1 and is by design single
+  # architecture only and will be replaced by the C code version of M1
+
+  ################################
+  # Phase-4 Build cc_arch from M0 #
+  ################################
+
+  cc_arch-0_hex2 = run "cc_arch-0.hex2" M0 ["${src}/${stage0Arch}/cc_${m2libcArch}.M1" out];
+  cc_arch-1_hex2 = run "cc_arch-1.hex2" catm [out "${m2libc}/${m2libcArch}/ELF-${m2libcArch}.hex2" cc_arch-0_hex2];
+  cc_arch = run "cc_arch" hex2-0 [cc_arch-1_hex2 out];
+
+  ########################################
+  # Phase-5 Build M2-Planet from cc_arch #
+  ########################################
+
+  M2-0_c = run "M2-0.c" catm [
+    out
+    "${m2libc}/${m2libcArch}/linux/bootstrap.c"
+    "${src}/M2-Planet/cc.h"
+    "${m2libc}/bootstrappable.c"
+    "${src}/M2-Planet/cc_globals.c"
+    "${src}/M2-Planet/cc_reader.c"
+    "${src}/M2-Planet/cc_strings.c"
+    "${src}/M2-Planet/cc_types.c"
+    "${src}/M2-Planet/cc_core.c"
+    "${src}/M2-Planet/cc_macro.c"
+    "${src}/M2-Planet/cc.c"
+  ];
+  M2-0_M1 = run "M2-0.M1" cc_arch [M2-0_c out];
+  M2-0-0_M1 = run "M2-0-0.M1" catm [out "${m2libc}/${m2libcArch}/${m2libcArch}_defs.M1" "${m2libc}/${m2libcArch}/libc-core.M1" M2-0_M1];
+  M2-0_hex2 = run "M2-0.hex2" M0 [M2-0-0_M1 out];
+  M2-0-0_hex2 = run "M2-0-0.hex2" catm [out "${m2libc}/${m2libcArch}/ELF-${m2libcArch}.hex2" M2-0_hex2];
+  M2 = run "M2" hex2-0 [M2-0-0_hex2 out];
+
+  ############################################
+  # Phase-6 Build blood-elf-0 from C sources #
+  ############################################
+
+  blood-elf-0_M1 = run "blood-elf-0.M1" M2 [
+    "--architecture" m2libcArch
+    "-f" "${m2libc}/${m2libcArch}/linux/bootstrap.c"
+    "-f" "${m2libc}/bootstrappable.c"
+    "-f" "${src}/mescc-tools/stringify.c"
+    "-f" "${src}/mescc-tools/blood-elf.c"
+    "--bootstrap-mode"
+    "-o" out
+  ];
+
+  blood-elf-0-0_M1 = run "blood-elf-0-0.M1" catm [out "${m2libc}/${m2libcArch}/${m2libcArch}_defs.M1" "${m2libc}/${m2libcArch}/libc-core.M1" blood-elf-0_M1];
+  blood-elf-0_hex2 = run "blood-elf-0.hex2" M0 [blood-elf-0-0_M1 out];
+  blood-elf-0-0_hex2 = run "blood-elf-0-0.hex2" catm [out "${m2libc}/${m2libcArch}/ELF-${m2libcArch}.hex2" blood-elf-0_hex2];
+  blood-elf-0 = run "blood-elf-0" hex2-0 [blood-elf-0-0_hex2 out];
+
+  # This is the last stage where the binaries will not have debug info
+  # and the last piece built that isn't part of the output binaries
+
+  #####################################
+  # Phase-7 Build M1-0 from C sources #
+  #####################################
+
+  M1-macro-0_M1 = run "M1-macro-0.M1" M2 [
+    "--architecture" m2libcArch
+    "-f" "${m2libc}/${m2libcArch}/linux/bootstrap.c"
+    "-f" "${m2libc}/bootstrappable.c"
+    "-f" "${src}/mescc-tools/stringify.c"
+    "-f" "${src}/mescc-tools/M1-macro.c"
+    "--bootstrap-mode"
+    "--debug"
+    "-o" out
+  ];
+
+  M1-macro-0-footer_M1 = run "M1-macro-0-footer.M1" blood-elf-0 (bloodFlags ++ ["-f" M1-macro-0_M1 endianFlag "-o" out]);
+  M1-macro-0-0_M1 = run "M1-macro-0-0.M1" catm [out "${m2libc}/${m2libcArch}/${m2libcArch}_defs.M1" "${m2libc}/${m2libcArch}/libc-core.M1" M1-macro-0_M1 M1-macro-0-footer_M1];
+  M1-macro-0_hex2 = run "M1-macro-0.hex2" M0 [M1-macro-0-0_M1 out];
+  M1-macro-0-0_hex2 = run "M1-macro-0-0.hex2" catm [out "${m2libc}/${m2libcArch}/ELF-${m2libcArch}-debug.hex2" M1-macro-0_hex2];
+  M1-0 = run "M1-0" hex2-0 [M1-macro-0-0_hex2 out];
+
+  # This is the last stage where catm will need to be used and the last stage where
+  # M0 is used, as we will being using it's much more powerful and cross-platform
+  # version with a bunch of extra goodies.
+
+  #######################################
+  # Phase-8 Build hex2-1 from C sources #
+  #######################################
+
+  hex2_linker-0_M1 = run "hex2_linker-0.M1" M2 [
+    "--architecture" m2libcArch
+    "-f" "${m2libc}/sys/types.h"
+    "-f" "${m2libc}/stddef.h"
+    "-f" "${m2libc}/${m2libcArch}/linux/unistd.c"
+    "-f" "${m2libc}/${m2libcArch}/linux/fcntl.c"
+    "-f" "${m2libc}/fcntl.c"
+    "-f" "${m2libc}/${m2libcArch}/linux/sys/stat.c"
+    "-f" "${m2libc}/stdlib.c"
+    "-f" "${m2libc}/stdio.h"
+    "-f" "${m2libc}/stdio.c"
+    "-f" "${m2libc}/bootstrappable.c"
+    "-f" "${src}/mescc-tools/hex2.h"
+    "-f" "${src}/mescc-tools/hex2_linker.c"
+    "-f" "${src}/mescc-tools/hex2_word.c"
+    "-f" "${src}/mescc-tools/hex2.c"
+    "--debug"
+    "-o" out
+  ];
+
+  hex2_linker-0-footer_M1 = run "hex2_linker-0-footer.M1" blood-elf-0 (bloodFlags ++ ["-f" hex2_linker-0_M1 endianFlag "-o" out]);
+
+  hex2_linker-0_hex2 = run "hex2_linker-0.hex2" M1-0 [
+    "--architecture" m2libcArch
+    endianFlag
+    "-f" "${m2libc}/${m2libcArch}/${m2libcArch}_defs.M1"
+    "-f" "${m2libc}/${m2libcArch}/libc-full.M1"
+    "-f" hex2_linker-0_M1
+    "-f" hex2_linker-0-footer_M1
+    "-o" out
+  ];
+
+  hex2_linker-0-0_hex2 = run "hex2_linker-0-0.hex2" catm [out "${m2libc}/${m2libcArch}/ELF-${m2libcArch}-debug.hex2" hex2_linker-0_hex2];
+
+  hex2-1 = run "hex2-1" hex2-0 [hex2_linker-0-0_hex2 out];
+
+  # This is the last stage where we will be using the handwritten hex2 and instead
+  # be using the far more powerful, cross-platform version with a bunch more goodies
+
+  ###################################
+  # Phase-9 Build M1 from C sources #
+  ###################################
+
+  M1-macro-1_M1 = run "M1-macro-1.M1" M2 [
+    "--architecture" m2libcArch
+    "-f" "${m2libc}/sys/types.h"
+    "-f" "${m2libc}/stddef.h"
+    "-f" "${m2libc}/${m2libcArch}/linux/fcntl.c"
+    "-f" "${m2libc}/fcntl.c"
+    "-f" "${m2libc}/${m2libcArch}/linux/unistd.c"
+    "-f" "${m2libc}/string.c"
+    "-f" "${m2libc}/stdlib.c"
+    "-f" "${m2libc}/stdio.h"
+    "-f" "${m2libc}/stdio.c"
+    "-f" "${m2libc}/bootstrappable.c"
+    "-f" "${src}/mescc-tools/stringify.c"
+    "-f" "${src}/mescc-tools/M1-macro.c"
+    "--debug"
+    "-o" out
+  ];
+
+  M1-macro-1-footer_M1 = run "M1-macro-1-footer.M1" blood-elf-0 (bloodFlags ++ ["-f" M1-macro-1_M1 endianFlag "-o" out]);
+
+  M1-macro-1_hex2 = run "M1-macro-1.hex2" M1-0 [
+    "--architecture" m2libcArch
+    endianFlag
+    "-f" "${m2libc}/${m2libcArch}/${m2libcArch}_defs.M1"
+    "-f" "${m2libc}/${m2libcArch}/libc-full.M1"
+    "-f" M1-macro-1_M1
+    "-f" M1-macro-1-footer_M1
+    "-o" out
+  ];
+
+  M1 = run "M1" hex2-1 [
+    "--architecture" m2libcArch
+    endianFlag
+    "--base-address" baseAddress
+    "-f" "${m2libc}/${m2libcArch}/ELF-${m2libcArch}-debug.hex2"
+    "-f" M1-macro-1_hex2
+    "-o" out
+  ];
+
+  ######################################
+  # Phase-10 Build hex2 from C sources #
+  ######################################
+
+  hex2_linker-2_M1 = run "hex2_linker-2.M1" M2 [
+    "--architecture" m2libcArch
+    "-f" "${m2libc}/sys/types.h"
+    "-f" "${m2libc}/stddef.h"
+    "-f" "${m2libc}/${m2libcArch}/linux/unistd.c"
+    "-f" "${m2libc}/${m2libcArch}/linux/fcntl.c"
+    "-f" "${m2libc}/fcntl.c"
+    "-f" "${m2libc}/${m2libcArch}/linux/sys/stat.c"
+    "-f" "${m2libc}/stdlib.c"
+    "-f" "${m2libc}/stdio.h"
+    "-f" "${m2libc}/stdio.c"
+    "-f" "${m2libc}/bootstrappable.c"
+    "-f" "${src}/mescc-tools/hex2.h"
+    "-f" "${src}/mescc-tools/hex2_linker.c"
+    "-f" "${src}/mescc-tools/hex2_word.c"
+    "-f" "${src}/mescc-tools/hex2.c"
+    "--debug"
+    "-o" out
+  ];
+
+  hex2_linker-2-footer_M1 = run "hex2_linker-2-footer.M1" blood-elf-0 (bloodFlags ++ ["-f" hex2_linker-2_M1 endianFlag "-o" out]);
+
+  hex2_linker-2_hex2 = run "hex2_linker-2.hex2" M1 [
+    "--architecture" m2libcArch
+    endianFlag
+    "-f" "${m2libc}/${m2libcArch}/${m2libcArch}_defs.M1"
+    "-f" "${m2libc}/${m2libcArch}/libc-full.M1"
+    "-f" hex2_linker-2_M1
+    "-f" hex2_linker-2-footer_M1
+    "-o" out
+  ];
+
+  hex2 = run "hex2" hex2-1 [
+    "--architecture" m2libcArch
+    endianFlag
+    "--base-address" baseAddress
+    "-f" "${m2libc}/${m2libcArch}/ELF-${m2libcArch}-debug.hex2"
+    "-f" hex2_linker-2_hex2
+    "-o" out
+  ];
+
+  ######################################
+  # Phase-11 Build kaem from C sources #
+  ######################################
+
+  kaem_M1 = run "kaem.M1" M2 [
+    "--architecture" m2libcArch
+    "-f" "${m2libc}/sys/types.h"
+    "-f" "${m2libc}/stddef.h"
+    "-f" "${m2libc}/string.c"
+    "-f" "${m2libc}/${m2libcArch}/linux/unistd.c"
+    "-f" "${m2libc}/${m2libcArch}/linux/fcntl.c"
+    "-f" "${m2libc}/fcntl.c"
+    "-f" "${m2libc}/stdlib.c"
+    "-f" "${m2libc}/stdio.h"
+    "-f" "${m2libc}/stdio.c"
+    "-f" "${m2libc}/bootstrappable.c"
+    "-f" "${src}/mescc-tools/Kaem/kaem.h"
+    "-f" "${src}/mescc-tools/Kaem/variable.c"
+    "-f" "${src}/mescc-tools/Kaem/kaem_globals.c"
+    "-f" "${src}/mescc-tools/Kaem/kaem.c"
+    "--debug"
+    "-o" out
+  ];
+
+  kaem-footer_M1 = run "kaem-footer.M1" blood-elf-0 (bloodFlags ++ ["-f" kaem_M1 endianFlag "-o" out]);
+
+  kaem_hex2 = run "kaem.hex2" M1 [
+    "--architecture" m2libcArch
+    endianFlag
+    "-f" "${m2libc}/${m2libcArch}/${m2libcArch}_defs.M1"
+    "-f" "${m2libc}/${m2libcArch}/libc-full.M1"
+    "-f" kaem_M1
+    "-f" kaem-footer_M1
+    "-o" out
+  ];
+
+  kaem-unwrapped = run "kaem-unwrapped" hex2 [
+    "--architecture" m2libcArch
+    endianFlag
+    "-f" "${m2libc}/${m2libcArch}/ELF-${m2libcArch}-debug.hex2"
+    "-f" kaem_hex2
+    "--base-address" baseAddress
+    "-o" out
+  ];
+}
diff --git a/pkgs/os-specific/linux/stage0-posix/mescc-tools-extra/build.kaem b/pkgs/os-specific/linux/stage0-posix/mescc-tools-extra/build.kaem
new file mode 100644
index 000000000000..fb27eccab830
--- /dev/null
+++ b/pkgs/os-specific/linux/stage0-posix/mescc-tools-extra/build.kaem
@@ -0,0 +1,39 @@
+# This is a modified version of mescc-tools-extra/mescc-tools-extra.kaem
+# https://github.com/oriansj/mescc-tools-extra/blob/ec53af69d6d2119b47b369cd0ec37ac806e7ad60/mescc-tools-extra.kaem
+# - Paths to build inputs have been changed for nix
+# - Added additional step to create $out directory
+
+## Copyright (C) 2017 Jeremiah Orians
+## This file is part of mescc-tools.
+##
+## mescc-tools is free software: you can redistribute it and/or modify
+## it under the terms of the GNU General Public License as published by
+## the Free Software Foundation, either version 3 of the License, or
+## (at your option) any later version.
+##
+## mescc-tools is distributed in the hope that it will be useful,
+## but WITHOUT ANY WARRANTY; without even the implied warranty of
+## MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+## GNU General Public License for more details.
+##
+## You should have received a copy of the GNU General Public License
+## along with mescc-tools.  If not, see <http://www.gnu.org/licenses/>.
+
+alias CC="${mescc-tools}/bin/M2-Mesoplanet --operating-system ${m2libcOS} --architecture ${m2libcArch} -f"
+cd ${src}/mescc-tools-extra
+
+# Create output folder
+CC mkdir.c -o ${TMP}/mkdir
+${TMP}/mkdir -p ${out}/bin
+
+CC sha256sum.c -o ${out}/bin/sha256sum
+CC match.c -o ${out}/bin/match
+CC mkdir.c -o ${out}/bin/mkdir
+CC untar.c -o ${out}/bin/untar
+CC ungz.c -o ${out}/bin/ungz
+CC unbz2.c -o ${out}/bin/unbz2
+CC catm.c -o ${out}/bin/catm
+CC cp.c -o ${out}/bin/cp
+CC chmod.c -o ${out}/bin/chmod
+CC rm.c -o ${out}/bin/rm
+CC replace.c -o ${out}/bin/replace
diff --git a/pkgs/os-specific/linux/stage0-posix/mescc-tools-extra/default.nix b/pkgs/os-specific/linux/stage0-posix/mescc-tools-extra/default.nix
new file mode 100644
index 000000000000..5b71ab8f5192
--- /dev/null
+++ b/pkgs/os-specific/linux/stage0-posix/mescc-tools-extra/default.nix
@@ -0,0 +1,29 @@
+{ lib
+, minimal-bootstrap
+, kaem-unwrapped
+, mescc-tools
+, src
+, version
+, platforms
+, m2libcArch
+, m2libcOS
+}:
+minimal-bootstrap.derivationWithMeta {
+  inherit version src mescc-tools m2libcArch m2libcOS;
+  pname = "mescc-tools-extra";
+  builder = kaem-unwrapped;
+  args = [
+    "--verbose"
+    "--strict"
+    "--file"
+    ./build.kaem
+  ];
+
+  meta = with lib; {
+    description = "Collection of tools written for use in bootstrapping";
+    homepage = "https://github.com/oriansj/mescc-tools-extra";
+    license = licenses.gpl3Plus;
+    maintainers = teams.minimal-bootstrap.members;
+    inherit platforms;
+  };
+}
diff --git a/pkgs/os-specific/linux/stage0-posix/mescc-tools/build.kaem b/pkgs/os-specific/linux/stage0-posix/mescc-tools/build.kaem
new file mode 100644
index 000000000000..128ff360fd2c
--- /dev/null
+++ b/pkgs/os-specific/linux/stage0-posix/mescc-tools/build.kaem
@@ -0,0 +1,204 @@
+# This is a modified version of stage0-posix/x86/mescc-tools-full-kaem.kaem
+# https://github.com/oriansj/stage0-posix-x86/blob/56e6b8df3e95f4bc04f8b420a4cd8c82c70b9efa/mescc-tools-full-kaem.kaem
+# - Paths to build inputs have been changed for nix
+
+# Mes --- Maxwell Equations of Software
+# Copyright © 2017,2019 Jan Nieuwenhuizen <janneke@gnu.org>
+# Copyright © 2017,2019 Jeremiah Orians
+#
+# This file is part of Mes.
+#
+# Mes is free software; you can redistribute it and/or modify it
+# under the terms of the GNU General Public License as published by
+# the Free Software Foundation; either version 3 of the License, or (at
+# your option) any later version.
+#
+# Mes is distributed in the hope that it will be useful, but
+# WITHOUT ANY WARRANTY; without even the implied warranty of
+# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
+# GNU General Public License for more details.
+#
+# You should have received a copy of the GNU General Public License
+# along with Mes.  If not, see <http://www.gnu.org/licenses/>.
+
+${mkdir} -p ${out}/bin
+${cp} ${M2} ${out}/bin/M2
+${chmod} 0555 ${out}/bin/M2
+${cp} ${M1} ${out}/bin/M1
+${chmod} 0555 ${out}/bin/M1
+${cp} ${hex2} ${out}/bin/hex2
+${chmod} 0555 ${out}/bin/hex2
+
+# M2-Mesoplanet searches for runtime dependencies in environment variables
+# We can hardcode them with the "replace" utility from mescc-tools-extra
+${replace} \
+	--file ${src}/M2-Mesoplanet/cc.c \
+	--output ./cc_patched.c \
+	--match-on "env_lookup(\"M2LIBC_PATH\")" \
+	--replace-with "\"${m2libc}\""
+${replace} \
+	--file ${src}/M2-Mesoplanet/cc_spawn.c \
+	--output ./cc_spawn_patched.c \
+	--match-on "env_lookup(\"PATH\")" \
+	--replace-with "\"${out}/bin:\""
+
+###############################################
+# Phase-12 Build M2-Mesoplanet from M2-Planet #
+###############################################
+
+${M2} --architecture ${m2libcArch} \
+  -f ${m2libc}/sys/types.h \
+  -f ${m2libc}/stddef.h \
+  -f ${m2libc}/${m2libcArch}/linux/fcntl.c \
+  -f ${m2libc}/fcntl.c \
+  -f ${m2libc}/${m2libcArch}/linux/unistd.c \
+  -f ${m2libc}/${m2libcArch}/linux/sys/stat.c \
+  -f ${m2libc}/stdlib.c \
+  -f ${m2libc}/stdio.h \
+  -f ${m2libc}/stdio.c \
+  -f ${m2libc}/string.c \
+  -f ${m2libc}/bootstrappable.c \
+  -f ${src}/M2-Mesoplanet/cc.h \
+  -f ${src}/M2-Mesoplanet/cc_globals.c \
+  -f ${src}/M2-Mesoplanet/cc_env.c \
+  -f ${src}/M2-Mesoplanet/cc_reader.c \
+  -f ./cc_spawn_patched.c \
+  -f ${src}/M2-Mesoplanet/cc_core.c \
+  -f ${src}/M2-Mesoplanet/cc_macro.c \
+  -f ./cc_patched.c \
+  --debug \
+  -o ./M2-Mesoplanet-1.M1
+
+${blood-elf-0} ${endianFlag} ${bloodFlag} -f ./M2-Mesoplanet-1.M1 -o ./M2-Mesoplanet-1-footer.M1
+
+${M1} --architecture ${m2libcArch} \
+  ${endianFlag} \
+  -f ${m2libc}/${m2libcArch}/${m2libcArch}_defs.M1 \
+  -f ${m2libc}/${m2libcArch}/libc-full.M1 \
+  -f ./M2-Mesoplanet-1.M1 \
+  -f ./M2-Mesoplanet-1-footer.M1 \
+  -o ./M2-Mesoplanet-1.hex2
+
+${hex2} --architecture ${m2libcArch} \
+  ${endianFlag} \
+  --base-address ${baseAddress} \
+  -f ${m2libc}/${m2libcArch}/ELF-${m2libcArch}-debug.hex2 \
+  -f ./M2-Mesoplanet-1.hex2 \
+  -o ${out}/bin/M2-Mesoplanet
+
+#################################################
+# Phase-13 Build final blood-elf from C sources #
+#################################################
+
+${M2} --architecture ${m2libcArch} \
+	-f ${m2libc}/sys/types.h \
+	-f ${m2libc}/stddef.h \
+	-f ${m2libc}/${m2libcArch}/linux/fcntl.c \
+	-f ${m2libc}/fcntl.c \
+	-f ${m2libc}/${m2libcArch}/linux/unistd.c \
+	-f ${m2libc}/stdlib.c \
+	-f ${m2libc}/stdio.h \
+	-f ${m2libc}/stdio.c \
+	-f ${m2libc}/bootstrappable.c \
+	-f ${src}/mescc-tools/stringify.c \
+	-f ${src}/mescc-tools/blood-elf.c \
+	--debug \
+	-o ./blood-elf-1.M1
+
+${blood-elf-0} ${endianFlag} ${bloodFlag} -f ./blood-elf-1.M1 -o ./blood-elf-1-footer.M1
+
+${M1} --architecture ${m2libcArch} \
+	${endianFlag} \
+	-f ${m2libc}/${m2libcArch}/${m2libcArch}_defs.M1 \
+	-f ${m2libc}/${m2libcArch}/libc-full.M1 \
+	-f ./blood-elf-1.M1 \
+	-f ./blood-elf-1-footer.M1 \
+	-o ./blood-elf-1.hex2
+
+${hex2} --architecture ${m2libcArch} \
+	${endianFlag} \
+	--base-address ${baseAddress} \
+	-f ${m2libc}/${m2libcArch}/ELF-${m2libcArch}-debug.hex2 \
+	-f ./blood-elf-1.hex2 \
+	-o ${out}/bin/blood-elf
+
+# Now we have our shipping debuggable blood-elf, the rest will be down hill from
+# here as we have ALL of the core pieces of compiling and assembling debuggable
+# programs in a debuggable form with corresponding C source code.
+
+#############################################
+# Phase-14 Build get_machine from C sources #
+#############################################
+
+${M2} --architecture ${m2libcArch} \
+	-f ${m2libc}/sys/types.h \
+	-f ${m2libc}/stddef.h \
+	-f ${m2libc}/${m2libcArch}/linux/unistd.c \
+	-f ${m2libc}/${m2libcArch}/linux/fcntl.c \
+	-f ${m2libc}/fcntl.c \
+	-f ${m2libc}/stdlib.c \
+	-f ${m2libc}/stdio.h \
+	-f ${m2libc}/stdio.c \
+	-f ${m2libc}/bootstrappable.c \
+	-f ${src}/mescc-tools/get_machine.c \
+	--debug \
+	-o get_machine.M1
+
+${out}/bin/blood-elf ${endianFlag} ${bloodFlag} -f ./get_machine.M1 -o ./get_machine-footer.M1
+
+${M1} --architecture ${m2libcArch} \
+	${endianFlag} \
+	-f ${m2libc}/${m2libcArch}/${m2libcArch}_defs.M1 \
+	-f ${m2libc}/${m2libcArch}/libc-full.M1 \
+	-f ./get_machine.M1 \
+	-f ./get_machine-footer.M1 \
+	-o ./get_machine.hex2
+
+${hex2} --architecture ${m2libcArch} \
+	${endianFlag} \
+	--base-address ${baseAddress} \
+	-f ${m2libc}/${m2libcArch}/ELF-${m2libcArch}-debug.hex2 \
+	-f ./get_machine.hex2 \
+	-o ${out}/bin/get_machine
+
+############################################
+# Phase-15 Build M2-Planet from M2-Planet  #
+############################################
+
+${M2} --architecture ${m2libcArch} \
+	-f ${m2libc}/sys/types.h \
+	-f ${m2libc}/stddef.h \
+	-f ${m2libc}/${m2libcArch}/linux/unistd.c \
+	-f ${m2libc}/${m2libcArch}/linux/fcntl.c \
+	-f ${m2libc}/fcntl.c \
+	-f ${m2libc}/stdlib.c \
+	-f ${m2libc}/stdio.h \
+	-f ${m2libc}/stdio.c \
+	-f ${m2libc}/bootstrappable.c \
+	-f ${src}/M2-Planet/cc.h \
+	-f ${src}/M2-Planet/cc_globals.c \
+	-f ${src}/M2-Planet/cc_reader.c \
+	-f ${src}/M2-Planet/cc_strings.c \
+	-f ${src}/M2-Planet/cc_types.c \
+	-f ${src}/M2-Planet/cc_core.c \
+	-f ${src}/M2-Planet/cc_macro.c \
+	-f ${src}/M2-Planet/cc.c \
+	--debug \
+	-o ./M2-1.M1
+
+${out}/bin/blood-elf ${endianFlag} ${bloodFlag} -f ./M2-1.M1 -o ./M2-1-footer.M1
+
+${M1} --architecture ${m2libcArch} \
+	${endianFlag} \
+	-f ${m2libc}/${m2libcArch}/${m2libcArch}_defs.M1 \
+	-f ${m2libc}/${m2libcArch}/libc-full.M1 \
+	-f ./M2-1.M1 \
+	-f ./M2-1-footer.M1 \
+	-o ./M2-1.hex2
+
+${hex2} --architecture ${m2libcArch} \
+	${endianFlag} \
+	--base-address ${baseAddress} \
+	-f ${m2libc}/${m2libcArch}/ELF-${m2libcArch}-debug.hex2 \
+	-f ./M2-1.hex2 \
+	-o ${out}/bin/M2-Planet
diff --git a/pkgs/os-specific/linux/stage0-posix/mescc-tools/default.nix b/pkgs/os-specific/linux/stage0-posix/mescc-tools/default.nix
new file mode 100644
index 000000000000..8059dad67865
--- /dev/null
+++ b/pkgs/os-specific/linux/stage0-posix/mescc-tools/default.nix
@@ -0,0 +1,90 @@
+{ lib
+, minimal-bootstrap
+, hostPlatform
+, kaem-unwrapped
+, M1
+, M2
+, blood-elf-0
+, hex2
+, m2libc
+, src
+, version
+, platforms
+, m2libcArch
+, baseAddress
+}:
+
+let
+  endianFlag = if hostPlatform.isLittleEndian then "--little-endian" else "--big-endian";
+  bloodFlag = if hostPlatform.is64bit then "--64" else " ";
+
+  # We need a few tools from mescc-tools-extra to assemble the output folder
+  buildMesccToolsExtraUtil = name:
+    minimal-bootstrap.derivationWithMeta {
+      pname = "mescc-tools-extra-${name}";
+      builder = kaem-unwrapped;
+      args = [
+        "--verbose"
+        "--strict"
+        "--file"
+        (builtins.toFile "build-${name}.kaem" ''
+          ''${M2} --architecture ${m2libcArch} \
+            -f ''${m2libc}/sys/types.h \
+            -f ''${m2libc}/stddef.h \
+            -f ''${m2libc}/${m2libcArch}/linux/fcntl.c \
+            -f ''${m2libc}/fcntl.c \
+            -f ''${m2libc}/${m2libcArch}/linux/unistd.c \
+            -f ''${m2libc}/${m2libcArch}/linux/sys/stat.c \
+            -f ''${m2libc}/stdlib.c \
+            -f ''${m2libc}/stdio.h \
+            -f ''${m2libc}/stdio.c \
+            -f ''${m2libc}/string.c \
+            -f ''${m2libc}/bootstrappable.c \
+            -f ''${src}/mescc-tools-extra/${name}.c \
+            --debug \
+            -o ${name}.M1
+
+          ''${blood-elf-0} ${endianFlag} ${bloodFlag} -f ${name}.M1 -o ${name}-footer.M1
+
+          ''${M1} --architecture ${m2libcArch} \
+            ${endianFlag} \
+            -f ''${m2libc}/${m2libcArch}/${m2libcArch}_defs.M1 \
+            -f ''${m2libc}/${m2libcArch}/libc-full.M1 \
+            -f ${name}.M1 \
+            -f ${name}-footer.M1 \
+            -o ${name}.hex2
+
+          ''${hex2} --architecture ${m2libcArch} \
+            ${endianFlag} \
+            -f ''${m2libc}/${m2libcArch}/ELF-${m2libcArch}-debug.hex2 \
+            -f ${name}.hex2 \
+            --base-address ${baseAddress} \
+            -o ''${out}
+        '')
+      ];
+      inherit version M1 M2 blood-elf-0 hex2 m2libc src;
+    };
+  mkdir = buildMesccToolsExtraUtil "mkdir";
+  cp = buildMesccToolsExtraUtil "cp";
+  chmod = buildMesccToolsExtraUtil "chmod";
+  replace = buildMesccToolsExtraUtil "replace";
+in
+minimal-bootstrap.derivationWithMeta {
+  pname = "mescc-tools";
+  builder = kaem-unwrapped;
+  args = [
+    "--verbose"
+    "--strict"
+    "--file"
+    ./build.kaem
+  ];
+  inherit version M1 M2 blood-elf-0 hex2 mkdir cp chmod replace m2libc src m2libcArch baseAddress bloodFlag endianFlag;
+
+  meta = with lib; {
+    description = "Collection of tools written for use in bootstrapping";
+    homepage = "https://github.com/oriansj/mescc-tools";
+    license = licenses.gpl3Plus;
+    maintainers = teams.minimal-bootstrap.members;
+    inherit platforms;
+  };
+}
diff --git a/pkgs/os-specific/linux/stage0-posix/platforms.nix b/pkgs/os-specific/linux/stage0-posix/platforms.nix
new file mode 100644
index 000000000000..53147df33444
--- /dev/null
+++ b/pkgs/os-specific/linux/stage0-posix/platforms.nix
@@ -0,0 +1,32 @@
+# Platform specific constants
+{ lib
+, hostPlatform
+}:
+
+rec {
+  # meta.platforms
+  platforms = [
+    "aarch64-linux"
+    "i686-linux"
+    "x86_64-linux"
+  ];
+
+  # system arch as used within the stage0 project
+  stage0Arch = {
+    "aarch64-linux" = "AArch64";
+    "i686-linux"    = "x86";
+    "x86_64-linux"  = "AMD64";
+  }.${hostPlatform.system} or (throw "Unsupported system: ${hostPlatform.system}");
+
+  # lower-case form is widely used by m2libc
+  m2libcArch = lib.toLower stage0Arch;
+
+  # Passed to M2-Mesoplanet as --operating-system
+  m2libcOS = if hostPlatform.isLinux then "linux" else throw "Unsupported system: ${hostPlatform.system}";
+
+  baseAddress = {
+    "aarch64-linux" = "0x00600000";
+    "i686-linux"    = "0x08048000";
+    "x86_64-linux"  = "0x00600000";
+  }.${hostPlatform.system} or (throw "Unsupported system: ${hostPlatform.system}");
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c9bf07a0b566..cdcf37f1bbbf 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27305,14 +27305,14 @@ with pkgs;
 
   minimal-bootstrap = recurseIntoAttrs (import ../os-specific/linux/minimal-bootstrap {
     inherit (stdenv) buildPlatform hostPlatform;
-    inherit lib config;
+    inherit lib config stage0-posix;
     fetchurl = import ../build-support/fetchurl/boot.nix {
       inherit (stdenv.buildPlatform) system;
     };
     checkMeta = callPackage ../stdenv/generic/check-meta.nix { };
   });
-  minimal-bootstrap-sources = callPackage ../os-specific/linux/minimal-bootstrap/stage0-posix/bootstrap-sources.nix { };
-  make-minimal-bootstrap-sources = callPackage ../os-specific/linux/minimal-bootstrap/stage0-posix/make-bootstrap-sources.nix {
+  minimal-bootstrap-sources = callPackage ../os-specific/linux/stage0-posix/bootstrap-sources.nix { };
+  make-minimal-bootstrap-sources = callPackage ../os-specific/linux/stage0-posix/make-bootstrap-sources.nix {
     inherit (stdenv) hostPlatform;
   };
 
@@ -27720,6 +27720,8 @@ with pkgs;
 
   smimesign = callPackage ../os-specific/darwin/smimesign { };
 
+  stage0-posix = recurseIntoAttrs (callPackage ../os-specific/linux/stage0-posix { });
+
   statik = callPackage ../development/tools/statik { };
 
   statifier = callPackage ../os-specific/linux/statifier { };
