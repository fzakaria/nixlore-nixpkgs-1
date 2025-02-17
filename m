From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gfortran: fix compiling with llvm
Date: Mon, 17 Feb 2025 18:35:55 +0000
Message-ID: <382889.patch.93b4b0af6cd9@nixpkgs.nixlore.dev>
In-Reply-To: <382889@nixpkgs.nixlore.dev>
References: <382889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382889/commits/93b4b0af6cd9eea9e0772fa774f76dbb8f651abe
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/gcc/common/builder.nix          | 302 +++++++++---------
 pkgs/development/compilers/gcc/default.nix    |   7 +-
 2 files changed, 157 insertions(+), 152 deletions(-)

diff --git a/pkgs/development/compilers/gcc/common/builder.nix b/pkgs/development/compilers/gcc/common/builder.nix
index 31ee6215eb85..7f2bb7e1110e 100644
--- a/pkgs/development/compilers/gcc/common/builder.nix
+++ b/pkgs/development/compilers/gcc/common/builder.nix
@@ -21,159 +21,165 @@ originalAttrs:
     passthru = (originalAttrs.passthru or { }) // {
       inherit forceLibgccToBuildCrtStuff;
     };
-    preUnpack = ''
-      oldOpts="$(shopt -po nounset)" || true
-      set -euo pipefail
-
-      export NIX_FIXINC_DUMMY="$NIX_BUILD_TOP/dummy"
-      mkdir "$NIX_FIXINC_DUMMY"
-
-      if test "$staticCompiler" = "1"; then
-          EXTRA_LDFLAGS="-static"
-      elif test "''${NIX_DONT_SET_RPATH-}" != "1"; then
-          EXTRA_LDFLAGS="-Wl,-rpath,''${!outputLib}/lib"
-      else
-          EXTRA_LDFLAGS=""
-      fi
-
-      # GCC interprets empty paths as ".", which we don't want.
-      if test -z "''${CPATH-}"; then unset CPATH; fi
-      if test -z "''${LIBRARY_PATH-}"; then unset LIBRARY_PATH; fi
-      echo "\$CPATH is \`''${CPATH-}'"
-      echo "\$LIBRARY_PATH is \`''${LIBRARY_PATH-}'"
-
-      if test "$noSysDirs" = "1"; then
-
-          declare -g \
-              EXTRA_FLAGS_FOR_BUILD EXTRA_FLAGS EXTRA_FLAGS_FOR_TARGET \
-              EXTRA_LDFLAGS_FOR_BUILD EXTRA_LDFLAGS_FOR_TARGET
-
-          # Extract flags from Bintools Wrappers
-          for post in '_FOR_BUILD' ""; do
-              curBintools="NIX_BINTOOLS''${post}"
-
-              declare -a extraLDFlags=()
-              if [[ -e "''${!curBintools}/nix-support/orig-libc" ]]; then
-                  # Figure out what extra flags when linking to pass to the gcc
-                  # compilers being generated to make sure that they use our libc.
-                  extraLDFlags=($(< "''${!curBintools}/nix-support/libc-ldflags") $(< "''${!curBintools}/nix-support/libc-ldflags-before" || true))
-                  if [ -e ''${!curBintools}/nix-support/ld-set-dynamic-linker ]; then
-                      extraLDFlags=-dynamic-linker=$(< ''${!curBintools}/nix-support/dynamic-linker)
-                  fi
-
-                  # The path to the Libc binaries such as `crti.o'.
-                  libc_libdir="$(< "''${!curBintools}/nix-support/orig-libc")/lib"
-              else
-                  # Hack: support impure environments.
-                  extraLDFlags=("-L/usr/lib64" "-L/usr/lib")
-                  libc_libdir="/usr/lib"
-              fi
-              declare -a prefixExtraLDFlags=()
-              prefixExtraLDFlags=("-L$libc_libdir")
-              nixDontSetRpathVar=NIX_DONT_SET_RPATH''${post}
-              if test "''${!nixDontSetRpathVar-}" != "1"; then
-                  prefixExtraLDFlags+=("-rpath" "$libc_libdir")
-              fi
-              extraLDFlags=("''${prefixExtraLDFlags[@]}" "''${extraLDFlags[@]}")
-              for i in "''${extraLDFlags[@]}"; do
-                  declare -g EXTRA_LDFLAGS''${post}+=" -Wl,$i"
-              done
-          done
+    preUnpack =
+      ''
+        oldOpts="$(shopt -po nounset)" || true
+        set -euo pipefail
+
+        export NIX_FIXINC_DUMMY="$NIX_BUILD_TOP/dummy"
+        mkdir "$NIX_FIXINC_DUMMY"
+
+        if test "$staticCompiler" = "1"; then
+            EXTRA_LDFLAGS="-static"
+        elif test "''${NIX_DONT_SET_RPATH-}" != "1"; then
+            EXTRA_LDFLAGS="-Wl,-rpath,''${!outputLib}/lib"
+        else
+            EXTRA_LDFLAGS=""
+        fi
 
-          # Extract flags from CC Wrappers
-          for post in '_FOR_BUILD' ""; do
-              curCC="NIX_CC''${post}"
-              curFIXINC="NIX_FIXINC_DUMMY''${post}"
-
-              declare -a extraFlags=()
-              if [[ -e "''${!curCC}/nix-support/orig-libc" ]]; then
-                  # Figure out what extra compiling flags to pass to the gcc compilers
-                  # being generated to make sure that they use our libc.
-                  extraFlags=($(< "''${!curCC}/nix-support/libc-crt1-cflags") $(< "''${!curCC}/nix-support/libc-cflags"))
-
-                  # The path to the Libc headers
-                  libc_devdir="$(< "''${!curCC}/nix-support/orig-libc-dev")"
-
-                  # Use *real* header files, otherwise a limits.h is generated that
-                  # does not include Libc's limits.h (notably missing SSIZE_MAX,
-                  # which breaks the build).
-                  declare -g NIX_FIXINC_DUMMY''${post}="$libc_devdir/include"
-              else
-                  # Hack: support impure environments.
-                  extraFlags=("-isystem" "/usr/include")
-                  declare -g NIX_FIXINC_DUMMY''${post}=/usr/include
-              fi
-
-              extraFlags=("-I''${!curFIXINC}" "''${extraFlags[@]}")
-
-              # BOOT_CFLAGS defaults to `-g -O2'; since we override it below, make
-              # sure to explictly add them so that files compiled with the bootstrap
-              # compiler are optimized and (optionally) contain debugging information
-              # (info "(gccinstall) Building").
-              if test -n "''${dontStrip-}"; then
-                  extraFlags=("-O2" "-g" "''${extraFlags[@]}")
-              else
-                  # Don't pass `-g' at all; this saves space while building.
-                  extraFlags=("-O2" "''${extraFlags[@]}")
-              fi
-
-              declare -g EXTRA_FLAGS''${post}="''${extraFlags[*]}"
-          done
+        # GCC interprets empty paths as ".", which we don't want.
+        if test -z "''${CPATH-}"; then unset CPATH; fi
+        if test -z "''${LIBRARY_PATH-}"; then unset LIBRARY_PATH; fi
+        echo "\$CPATH is \`''${CPATH-}'"
+        echo "\$LIBRARY_PATH is \`''${LIBRARY_PATH-}'"
+
+        if test "$noSysDirs" = "1"; then
+
+            declare -g \
+                EXTRA_FLAGS_FOR_BUILD EXTRA_FLAGS EXTRA_FLAGS_FOR_TARGET \
+                EXTRA_LDFLAGS_FOR_BUILD EXTRA_LDFLAGS_FOR_TARGET
+
+            # Extract flags from Bintools Wrappers
+            for post in '_FOR_BUILD' ""; do
+                curBintools="NIX_BINTOOLS''${post}"
+
+                declare -a extraLDFlags=()
+                if [[ -e "''${!curBintools}/nix-support/orig-libc" ]]; then
+                    # Figure out what extra flags when linking to pass to the gcc
+                    # compilers being generated to make sure that they use our libc.
+                    extraLDFlags=($(< "''${!curBintools}/nix-support/libc-ldflags") $(< "''${!curBintools}/nix-support/libc-ldflags-before" || true))
+                    if [ -e ''${!curBintools}/nix-support/ld-set-dynamic-linker ]; then
+                        extraLDFlags=-dynamic-linker=$(< ''${!curBintools}/nix-support/dynamic-linker)
+                    fi
+
+                    # The path to the Libc binaries such as `crti.o'.
+                    libc_libdir="$(< "''${!curBintools}/nix-support/orig-libc")/lib"
+                else
+                    # Hack: support impure environments.
+                    extraLDFlags=("-L/usr/lib64" "-L/usr/lib")
+                    libc_libdir="/usr/lib"
+                fi
+                declare -a prefixExtraLDFlags=()
+                prefixExtraLDFlags=("-L$libc_libdir")
+                nixDontSetRpathVar=NIX_DONT_SET_RPATH''${post}
+                if test "''${!nixDontSetRpathVar-}" != "1"; then
+                    prefixExtraLDFlags+=("-rpath" "$libc_libdir")
+                fi
+                extraLDFlags=("''${prefixExtraLDFlags[@]}" "''${extraLDFlags[@]}")
+                for i in "''${extraLDFlags[@]}"; do
+                    declare -g EXTRA_LDFLAGS''${post}+=" -Wl,$i"
+                done
+            done
 
-          if test -z "''${targetConfig-}"; then
-              # host = target, so the flags are the same
-              EXTRA_FLAGS_FOR_TARGET="$EXTRA_FLAGS"
-              EXTRA_LDFLAGS_FOR_TARGET="$EXTRA_LDFLAGS"
-          fi
+            # Extract flags from CC Wrappers
+            for post in '_FOR_BUILD' ""; do
+                curCC="NIX_CC''${post}"
+                curFIXINC="NIX_FIXINC_DUMMY''${post}"
+
+                declare -a extraFlags=()
+                if [[ -e "''${!curCC}/nix-support/orig-libc" ]]; then
+                    # Figure out what extra compiling flags to pass to the gcc compilers
+                    # being generated to make sure that they use our libc.
+                    extraFlags=($(< "''${!curCC}/nix-support/libc-crt1-cflags") $(< "''${!curCC}/nix-support/libc-cflags"))
+
+                    # The path to the Libc headers
+                    libc_devdir="$(< "''${!curCC}/nix-support/orig-libc-dev")"
+
+                    # Use *real* header files, otherwise a limits.h is generated that
+                    # does not include Libc's limits.h (notably missing SSIZE_MAX,
+                    # which breaks the build).
+                    declare -g NIX_FIXINC_DUMMY''${post}="$libc_devdir/include"
+                else
+                    # Hack: support impure environments.
+                    extraFlags=("-isystem" "/usr/include")
+                    declare -g NIX_FIXINC_DUMMY''${post}=/usr/include
+                fi
+
+                extraFlags=("-I''${!curFIXINC}" "''${extraFlags[@]}")
+
+                # BOOT_CFLAGS defaults to `-g -O2'; since we override it below, make
+                # sure to explictly add them so that files compiled with the bootstrap
+                # compiler are optimized and (optionally) contain debugging information
+                # (info "(gccinstall) Building").
+                if test -n "''${dontStrip-}"; then
+                    extraFlags=("-O2" "-g" "''${extraFlags[@]}")
+                else
+                    # Don't pass `-g' at all; this saves space while building.
+                    extraFlags=("-O2" "''${extraFlags[@]}")
+                fi
+
+                declare -g EXTRA_FLAGS''${post}="''${extraFlags[*]}"
+            done
 
-          # CFLAGS_FOR_TARGET are needed for the libstdc++ configure script to find
-          # the startfiles.
-          # FLAGS_FOR_TARGET are needed for the target libraries to receive the -Bxxx
-          # for the startfiles.
-          makeFlagsArray+=(
-              "BUILD_SYSTEM_HEADER_DIR=$NIX_FIXINC_DUMMY_FOR_BUILD"
-              "SYSTEM_HEADER_DIR=$NIX_FIXINC_DUMMY_FOR_BUILD"
-              "NATIVE_SYSTEM_HEADER_DIR=$NIX_FIXINC_DUMMY"
-
-              "LDFLAGS_FOR_BUILD=$EXTRA_LDFLAGS_FOR_BUILD"
-              #"LDFLAGS=$EXTRA_LDFLAGS"
-              "LDFLAGS_FOR_TARGET=$EXTRA_LDFLAGS_FOR_TARGET"
-
-              "CFLAGS_FOR_BUILD=$EXTRA_FLAGS_FOR_BUILD $EXTRA_LDFLAGS_FOR_BUILD"
-              "CXXFLAGS_FOR_BUILD=$EXTRA_FLAGS_FOR_BUILD $EXTRA_LDFLAGS_FOR_BUILD"
-              "FLAGS_FOR_BUILD=$EXTRA_FLAGS_FOR_BUILD $EXTRA_LDFLAGS_FOR_BUILD"
-
-              # It seems there is a bug in GCC 5
-              #"CFLAGS=$EXTRA_FLAGS $EXTRA_LDFLAGS"
-              #"CXXFLAGS=$EXTRA_FLAGS $EXTRA_LDFLAGS"
-
-              "CFLAGS_FOR_TARGET=$EXTRA_FLAGS_FOR_TARGET $EXTRA_LDFLAGS_FOR_TARGET"
-              "CXXFLAGS_FOR_TARGET=$EXTRA_FLAGS_FOR_TARGET $EXTRA_LDFLAGS_FOR_TARGET"
-              "FLAGS_FOR_TARGET=$EXTRA_FLAGS_FOR_TARGET $EXTRA_LDFLAGS_FOR_TARGET"
-          )
-
-          if test -z "''${targetConfig-}"; then
-              makeFlagsArray+=(
-                  "BOOT_CFLAGS=$EXTRA_FLAGS $EXTRA_LDFLAGS"
-                  "BOOT_LDFLAGS=$EXTRA_FLAGS_FOR_TARGET $EXTRA_LDFLAGS_FOR_TARGET"
-              )
-          fi
+            if test -z "''${targetConfig-}"; then
+                # host = target, so the flags are the same
+                EXTRA_FLAGS_FOR_TARGET="$EXTRA_FLAGS"
+                EXTRA_LDFLAGS_FOR_TARGET="$EXTRA_LDFLAGS"
+            fi
 
-          if test "$withoutTargetLibc" == 1; then
-              # We don't want the gcc build to assume there will be a libc providing
-              # limits.h in this stage
-              makeFlagsArray+=(
-                  'LIMITS_H_TEST=false'
-              )
-          else
-              makeFlagsArray+=(
-                  'LIMITS_H_TEST=true'
-              )
-          fi
-      fi
+            # CFLAGS_FOR_TARGET are needed for the libstdc++ configure script to find
+            # the startfiles.
+            # FLAGS_FOR_TARGET are needed for the target libraries to receive the -Bxxx
+            # for the startfiles.
+            makeFlagsArray+=(
+                "BUILD_SYSTEM_HEADER_DIR=$NIX_FIXINC_DUMMY_FOR_BUILD"
+                "SYSTEM_HEADER_DIR=$NIX_FIXINC_DUMMY_FOR_BUILD"
+                "NATIVE_SYSTEM_HEADER_DIR=$NIX_FIXINC_DUMMY"
+
+                "LDFLAGS_FOR_BUILD=$EXTRA_LDFLAGS_FOR_BUILD"
+                #"LDFLAGS=$EXTRA_LDFLAGS"
+                "LDFLAGS_FOR_TARGET=$EXTRA_LDFLAGS_FOR_TARGET"
+
+                "CFLAGS_FOR_BUILD=$EXTRA_FLAGS_FOR_BUILD $EXTRA_LDFLAGS_FOR_BUILD"
+                "CXXFLAGS_FOR_BUILD=$EXTRA_FLAGS_FOR_BUILD $EXTRA_LDFLAGS_FOR_BUILD"
+                "FLAGS_FOR_BUILD=$EXTRA_FLAGS_FOR_BUILD $EXTRA_LDFLAGS_FOR_BUILD"
+
+                # It seems there is a bug in GCC 5
+                #"CFLAGS=$EXTRA_FLAGS $EXTRA_LDFLAGS"
+                #"CXXFLAGS=$EXTRA_FLAGS $EXTRA_LDFLAGS"
+
+                "CFLAGS_FOR_TARGET=$EXTRA_FLAGS_FOR_TARGET $EXTRA_LDFLAGS_FOR_TARGET"
+                "CXXFLAGS_FOR_TARGET=$EXTRA_FLAGS_FOR_TARGET $EXTRA_LDFLAGS_FOR_TARGET"
+                "FLAGS_FOR_TARGET=$EXTRA_FLAGS_FOR_TARGET $EXTRA_LDFLAGS_FOR_TARGET"
+            )
+
+            if test -z "''${targetConfig-}"; then
+                makeFlagsArray+=(
+                    "BOOT_CFLAGS=$EXTRA_FLAGS $EXTRA_LDFLAGS"
+                    "BOOT_LDFLAGS=$EXTRA_FLAGS_FOR_TARGET $EXTRA_LDFLAGS_FOR_TARGET"
+                )
+            fi
 
-      eval "$oldOpts"
-    '';
+            if test "$withoutTargetLibc" == 1; then
+                # We don't want the gcc build to assume there will be a libc providing
+                # limits.h in this stage
+                makeFlagsArray+=(
+                    'LIMITS_H_TEST=false'
+                )
+            else
+                makeFlagsArray+=(
+                    'LIMITS_H_TEST=true'
+                )
+            fi
+        fi
+
+      ''
+      + lib.optionalString (stdenv.targetPlatform != stdenv.hostPlatform) ''
+        export targetConfig=${stdenv.targetPlatform.config}
+      ''
+      + ''
+        eval "$oldOpts"
+      '';
 
     preConfigure =
       (originalAttrs.preConfigure or "")
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 9aaf11c12887..fc4f62b58664 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -106,8 +106,7 @@ let
   disableBootstrap = atLeast11 && !stdenv.hostPlatform.isDarwin && (atLeast12 -> !profiledCompiler);
 
   inherit (stdenv) buildPlatform hostPlatform targetPlatform;
-  targetConfig =
-    if (!lib.systems.equals targetPlatform hostPlatform) then targetPlatform.config else null;
+  targetConfig = if targetPlatform.config != hostPlatform.config then targetPlatform.config else null;
 
   patches = callFile ./patches { };
 
@@ -387,11 +386,11 @@ pipe
           # compiler (after the specs for the cross-gcc are created). Having
           # LIBRARY_PATH= makes gcc read the specs from ., and the build breaks.
 
-          CPATH = optionals (lib.systems.equals targetPlatform hostPlatform) (
+          CPATH = optionals (targetPlatform.config == hostPlatform.config) (
             makeSearchPathOutput "dev" "include" ([ ] ++ optional (zlib != null) zlib)
           );
 
-          LIBRARY_PATH = optionals (lib.systems.equals targetPlatform hostPlatform) (
+          LIBRARY_PATH = optionals (targetPlatform.config == hostPlatform.config) (
             makeLibraryPath (optional (zlib != null) zlib)
           );
 
