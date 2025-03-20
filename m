From: "Tristan Ross" <tristan.ross@midstall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lib.systems: make extensible
Date: Thu, 20 Mar 2025 23:40:19 +0000
Message-ID: <391695.patch.3a6e74ef1445@nixpkgs.nixlore.dev>
In-Reply-To: <391695@nixpkgs.nixlore.dev>
References: <391695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/391695/commits/3a6e74ef144539c0f38a2a31af62d90943725cc6
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/default.nix | 1022 ++++++++++++------------
 lib/systems/inspect.nix |  778 +++++++++---------
 lib/systems/parse.nix   | 1655 ++++++++++++++++++++-------------------
 3 files changed, 1723 insertions(+), 1732 deletions(-)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index a19972326195..167ea4efcef9 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -19,542 +19,528 @@ let
     ;
 
   inherit (lib.strings) toJSON;
-
-  doubles = import ./doubles.nix { inherit lib; };
-  parse = import ./parse.nix { inherit lib; };
-  inspect = import ./inspect.nix { inherit lib; };
-  platforms = import ./platforms.nix { inherit lib; };
-  examples = import ./examples.nix { inherit lib; };
-  architectures = import ./architectures.nix { inherit lib; };
-
-  /**
-    Elaborated systems contain functions, which means that they don't satisfy
-    `==` for a lack of reflexivity.
-
-    They might *appear* to satisfy `==` reflexivity when the same exact value is
-    compared to itself, because object identity is used as an "optimization";
-    compare the value with a reconstruction of itself, e.g. with `f == a: f a`,
-    or perhaps calling `elaborate` twice, and one will see reflexivity fail as described.
-
-    Hence a custom equality test.
-
-    Note that this does not canonicalize the systems, so you'll want to make sure
-    both arguments have been `elaborate`-d.
-  */
-  equals =
-    let
-      removeFunctions = a: filterAttrs (_: v: !isFunction v) a;
-    in
-    a: b: removeFunctions a == removeFunctions b;
-
-  /**
-    List of all Nix system doubles the nixpkgs flake will expose the package set
-    for. All systems listed here must be supported by nixpkgs as `localSystem`.
-
-    :::{.warning}
-    This attribute is considered experimental and is subject to change.
-    :::
-  */
-  flakeExposed = import ./flake-systems.nix { };
-
-  # Turn localSystem or crossSystem, which could be system-string or attrset, into
-  # attrset.
-  systemToAttrs =
-    systemOrArgs: if isAttrs systemOrArgs then systemOrArgs else { system = systemOrArgs; };
-
-  # Elaborate a `localSystem` or `crossSystem` so that it contains everything
-  # necessary.
-  #
-  # `parsed` is inferred from args, both because there are two options with one
-  # clearly preferred, and to prevent cycles. A simpler fixed point where the RHS
-  # always just used `final.*` would fail on both counts.
-  elaborate =
-    systemOrArgs:
-    let
-      allArgs = systemToAttrs systemOrArgs;
-
-      # Those two will always be derived from "config", if given, so they should NOT
-      # be overridden further down with "// args".
-      args = builtins.removeAttrs allArgs [
-        "parsed"
-        "system"
-      ];
-
-      # TODO: deprecate args.rustc in favour of args.rust after 23.05 is EOL.
-      rust = args.rust or args.rustc or { };
-
-      final =
-        {
-          # Prefer to parse `config` as it is strictly more informative.
-          parsed = parse.mkSystemFromString (args.config or allArgs.system);
-          # This can be losslessly-extracted from `parsed` iff parsing succeeds.
-          system = parse.doubleFromSystem final.parsed;
-          # TODO: This currently can't be losslessly-extracted from `parsed`, for example
-          # because of -mingw32.
-          config = parse.tripleFromSystem final.parsed;
-          # Determine whether we can execute binaries built for the provided platform.
-          canExecute =
-            platform:
-            final.isAndroid == platform.isAndroid
-            && parse.isCompatible final.parsed.cpu platform.parsed.cpu
-            && final.parsed.kernel == platform.parsed.kernel;
-          isCompatible =
-            _:
-            throw "2022-05-23: isCompatible has been removed in favor of canExecute, refer to the 22.11 changelog for details";
-          # Derived meta-data
-          useLLVM = final.isFreeBSD || final.isOpenBSD;
-
-          libc =
-            if final.isDarwin then
-              "libSystem"
-            else if final.isMinGW then
-              "msvcrt"
-            else if final.isWasi then
-              "wasilibc"
-            else if final.isWasm && !final.isWasi then
-              null
-            else if final.isRedox then
-              "relibc"
-            else if final.isMusl then
-              "musl"
-            else if final.isUClibc then
-              "uclibc"
-            else if final.isAndroid then
-              "bionic"
-            else if final.isLLVMLibc then
-              "llvm"
-            else if
-              final.isLinux # default
-            then
-              "glibc"
-            else if final.isFreeBSD then
-              "fblibc"
-            else if final.isOpenBSD then
-              "oblibc"
-            else if final.isNetBSD then
-              "nblibc"
-            else if final.isAvr then
-              "avrlibc"
-            else if final.isGhcjs then
-              null
-            else if final.isNone then
-              "newlib"
-            # TODO(@Ericson2314) think more about other operating systems
-            else
-              "native/impure";
-          # Choose what linker we wish to use by default. Someday we might also
-          # choose the C compiler, runtime library, C++ standard library, etc. in
-          # this way, nice and orthogonally, and deprecate `useLLVM`. But due to
-          # the monolithic GCC build we cannot actually make those choices
-          # independently, so we are just doing `linker` and keeping `useLLVM` for
-          # now.
-          linker =
-            if final.useLLVM or false then
-              "lld"
-            else if final.isDarwin then
-              "cctools"
-            # "bfd" and "gold" both come from GNU binutils. The existence of Gold
-            # is why we use the more obscure "bfd" and not "binutils" for this
-            # choice.
-            else
-              "bfd";
-          # The standard lib directory name that non-nixpkgs binaries distributed
-          # for this platform normally assume.
-          libDir =
-            if final.isLinux then
-              if final.isx86_64 || final.isMips64 || final.isPower64 then "lib64" else "lib"
-            else
-              null;
-          extensions =
-            optionalAttrs final.hasSharedLibraries {
-              sharedLibrary =
-                if final.isDarwin then
-                  ".dylib"
-                else if final.isWindows then
-                  ".dll"
+in
+lib.makeExtensible (
+  self: with self; {
+    doubles = import ./doubles.nix { inherit lib; };
+    parse = import ./parse.nix { inherit lib; };
+    inspect = import ./inspect.nix { inherit lib; };
+    platforms = import ./platforms.nix { inherit lib; };
+    examples = import ./examples.nix { inherit lib; };
+    architectures = import ./architectures.nix { inherit lib; };
+
+    /**
+      Elaborated systems contain functions, which means that they don't satisfy
+      `==` for a lack of reflexivity.
+
+      They might *appear* to satisfy `==` reflexivity when the same exact value is
+      compared to itself, because object identity is used as an "optimization";
+      compare the value with a reconstruction of itself, e.g. with `f == a: f a`,
+      or perhaps calling `elaborate` twice, and one will see reflexivity fail as described.
+
+      Hence a custom equality test.
+
+      Note that this does not canonicalize the systems, so you'll want to make sure
+      both arguments have been `elaborate`-d.
+    */
+    equals =
+      let
+        removeFunctions = a: filterAttrs (_: v: !isFunction v) a;
+      in
+      a: b: removeFunctions a == removeFunctions b;
+
+    /**
+      List of all Nix system doubles the nixpkgs flake will expose the package set
+      for. All systems listed here must be supported by nixpkgs as `localSystem`.
+
+      :::{.warning}
+      This attribute is considered experimental and is subject to change.
+      :::
+    */
+    flakeExposed = import ./flake-systems.nix { };
+
+    # Turn localSystem or crossSystem, which could be system-string or attrset, into
+    # attrset.
+    systemToAttrs =
+      systemOrArgs: if isAttrs systemOrArgs then systemOrArgs else { system = systemOrArgs; };
+
+    # Elaborate a `localSystem` or `crossSystem` so that it contains everything
+    # necessary.
+    #
+    # `parsed` is inferred from args, both because there are two options with one
+    # clearly preferred, and to prevent cycles. A simpler fixed point where the RHS
+    # always just used `final.*` would fail on both counts.
+    elaborate =
+      systemOrArgs:
+      let
+        allArgs = systemToAttrs systemOrArgs;
+
+        # Those two will always be derived from "config", if given, so they should NOT
+        # be overridden further down with "// args".
+        args = builtins.removeAttrs allArgs [
+          "parsed"
+          "system"
+        ];
+
+        # TODO: deprecate args.rustc in favour of args.rust after 23.05 is EOL.
+        rust = args.rust or args.rustc or { };
+
+        final =
+          {
+            # Prefer to parse `config` as it is strictly more informative.
+            parsed = parse.mkSystemFromString (args.config or allArgs.system);
+            # This can be losslessly-extracted from `parsed` iff parsing succeeds.
+            system = parse.doubleFromSystem final.parsed;
+            # TODO: This currently can't be losslessly-extracted from `parsed`, for example
+            # because of -mingw32.
+            config = parse.tripleFromSystem final.parsed;
+            # Determine whether we can execute binaries built for the provided platform.
+            canExecute =
+              platform:
+              final.isAndroid == platform.isAndroid
+              && parse.isCompatible final.parsed.cpu platform.parsed.cpu
+              && final.parsed.kernel == platform.parsed.kernel;
+            isCompatible =
+              _:
+              throw "2022-05-23: isCompatible has been removed in favor of canExecute, refer to the 22.11 changelog for details";
+            # Derived meta-data
+            useLLVM = final.isFreeBSD || final.isOpenBSD;
+
+            libc =
+              if final.isDarwin then
+                "libSystem"
+              else if final.isMinGW then
+                "msvcrt"
+              else if final.isWasi then
+                "wasilibc"
+              else if final.isWasm && !final.isWasi then
+                null
+              else if final.isRedox then
+                "relibc"
+              else if final.isMusl then
+                "musl"
+              else if final.isUClibc then
+                "uclibc"
+              else if final.isAndroid then
+                "bionic"
+              else if final.isLLVMLibc then
+                "llvm"
+              else if
+                final.isLinux # default
+              then
+                "glibc"
+              else if final.isFreeBSD then
+                "fblibc"
+              else if final.isOpenBSD then
+                "oblibc"
+              else if final.isNetBSD then
+                "nblibc"
+              else if final.isAvr then
+                "avrlibc"
+              else if final.isGhcjs then
+                null
+              else if final.isNone then
+                "newlib"
+              # TODO(@Ericson2314) think more about other operating systems
+              else
+                "native/impure";
+            # Choose what linker we wish to use by default. Someday we might also
+            # choose the C compiler, runtime library, C++ standard library, etc. in
+            # this way, nice and orthogonally, and deprecate `useLLVM`. But due to
+            # the monolithic GCC build we cannot actually make those choices
+            # independently, so we are just doing `linker` and keeping `useLLVM` for
+            # now.
+            linker =
+              if final.useLLVM or false then
+                "lld"
+              else if final.isDarwin then
+                "cctools"
+              # "bfd" and "gold" both come from GNU binutils. The existence of Gold
+              # is why we use the more obscure "bfd" and not "binutils" for this
+              # choice.
+              else
+                "bfd";
+            # The standard lib directory name that non-nixpkgs binaries distributed
+            # for this platform normally assume.
+            libDir =
+              if final.isLinux then
+                if final.isx86_64 || final.isMips64 || final.isPower64 then "lib64" else "lib"
+              else
+                null;
+            extensions =
+              optionalAttrs final.hasSharedLibraries {
+                sharedLibrary =
+                  if final.isDarwin then
+                    ".dylib"
+                  else if final.isWindows then
+                    ".dll"
+                  else
+                    ".so";
+              }
+              // {
+                staticLibrary = if final.isWindows then ".lib" else ".a";
+                library = if final.isStatic then final.extensions.staticLibrary else final.extensions.sharedLibrary;
+                executable = if final.isWindows then ".exe" else "";
+              };
+            # Misc boolean options
+            useAndroidPrebuilt = false;
+            useiOSPrebuilt = false;
+
+            # Output from uname
+            uname = {
+              # uname -s
+              system =
+                {
+                  linux = "Linux";
+                  windows = "Windows";
+                  darwin = "Darwin";
+                  netbsd = "NetBSD";
+                  freebsd = "FreeBSD";
+                  openbsd = "OpenBSD";
+                  wasi = "Wasi";
+                  redox = "Redox";
+                  genode = "Genode";
+                }
+                .${final.parsed.kernel.name} or null;
+
+              # uname -m
+              processor =
+                if final.isPower64 then
+                  "ppc64${optionalString final.isLittleEndian "le"}"
+                else if final.isPower then
+                  "ppc${optionalString final.isLittleEndian "le"}"
+                else if final.isMips64 then
+                  "mips64" # endianness is *not* included on mips64
+                else if final.isDarwin then
+                  final.darwinArch
                 else
-                  ".so";
-            }
-            // {
-              staticLibrary = if final.isWindows then ".lib" else ".a";
-              library = if final.isStatic then final.extensions.staticLibrary else final.extensions.sharedLibrary;
-              executable = if final.isWindows then ".exe" else "";
+                  final.parsed.cpu.name;
+
+              # uname -r
+              release = null;
             };
-          # Misc boolean options
-          useAndroidPrebuilt = false;
-          useiOSPrebuilt = false;
-
-          # Output from uname
-          uname = {
-            # uname -s
-            system =
-              {
-                linux = "Linux";
-                windows = "Windows";
-                darwin = "Darwin";
-                netbsd = "NetBSD";
-                freebsd = "FreeBSD";
-                openbsd = "OpenBSD";
-                wasi = "Wasi";
-                redox = "Redox";
-                genode = "Genode";
-              }
-              .${final.parsed.kernel.name} or null;
 
-            # uname -m
-            processor =
-              if final.isPower64 then
-                "ppc64${optionalString final.isLittleEndian "le"}"
+            # It is important that hasSharedLibraries==false when the platform has no
+            # dynamic library loader.  Various tools (including the gcc build system)
+            # have knowledge of which platforms are incapable of dynamic linking, and
+            # will still build on/for those platforms with --enable-shared, but simply
+            # omit any `.so` build products such as libgcc_s.so.  When that happens,
+            # it causes hard-to-troubleshoot build failures.
+            hasSharedLibraries =
+              with final;
+              (
+                isAndroid
+                || isGnu
+                || isMusl # Linux (allows multiple libcs)
+                || isDarwin
+                || isSunOS
+                || isOpenBSD
+                || isFreeBSD
+                || isNetBSD # BSDs
+                || isCygwin
+                || isMinGW
+                || isWindows # Windows
+                || isWasm # WASM
+              )
+              && !isStatic;
+
+            # The difference between `isStatic` and `hasSharedLibraries` is mainly the
+            # addition of the `staticMarker` (see make-derivation.nix).  Some
+            # platforms, like embedded machines without a libc (e.g. arm-none-eabi)
+            # don't support dynamic linking, but don't get the `staticMarker`.
+            # `pkgsStatic` sets `isStatic=true`, so `pkgsStatic.hostPlatform` always
+            # has the `staticMarker`.
+            isStatic = final.isWasi || final.isRedox || final.isLLVMLibc;
+
+            # Just a guess, based on `system`
+            inherit
+              (
+                {
+                  linux-kernel = args.linux-kernel or { };
+                  gcc = args.gcc or { };
+                }
+                // platforms.select final
+              )
+              linux-kernel
+              gcc
+              ;
+
+            # TODO: remove after 23.05 is EOL, with an error pointing to the rust.* attrs.
+            rustc = args.rustc or { };
+
+            linuxArch =
+              if final.isAarch32 then
+                "arm"
+              else if final.isAarch64 then
+                "arm64"
+              else if final.isx86_32 then
+                "i386"
+              else if final.isx86_64 then
+                "x86_64"
+              # linux kernel does not distinguish microblaze/microblazeel
+              else if final.isMicroBlaze then
+                "microblaze"
+              else if final.isMips32 then
+                "mips"
+              else if final.isMips64 then
+                "mips" # linux kernel does not distinguish mips32/mips64
               else if final.isPower then
-                "ppc${optionalString final.isLittleEndian "le"}"
+                "powerpc"
+              else if final.isRiscV then
+                "riscv"
+              else if final.isS390 then
+                "s390"
+              else if final.isLoongArch64 then
+                "loongarch"
+              else
+                final.parsed.cpu.name;
+
+            # https://source.denx.de/u-boot/u-boot/-/blob/9bfb567e5f1bfe7de8eb41f8c6d00f49d2b9a426/common/image.c#L81-106
+            ubootArch =
+              if final.isx86_32 then
+                "x86" # not i386
               else if final.isMips64 then
-                "mips64" # endianness is *not* included on mips64
-              else if final.isDarwin then
-                final.darwinArch
+                "mips64" # uboot *does* distinguish between mips32/mips64
+              else
+                final.linuxArch; # other cases appear to agree with linuxArch
+
+            qemuArch =
+              if final.isAarch32 then
+                "arm"
+              else if final.isAarch64 then
+                "aarch64"
+              else if final.isS390 && !final.isS390x then
+                null
+              else if final.isx86_64 then
+                "x86_64"
+              else if final.isx86 then
+                "i386"
+              else if final.isMips64n32 then
+                "mipsn32${optionalString final.isLittleEndian "el"}"
+              else if final.isMips64 then
+                "mips64${optionalString final.isLittleEndian "el"}"
+              else
+                final.uname.processor;
+
+            # Name used by UEFI for architectures.
+            efiArch =
+              if final.isx86_32 then
+                "ia32"
+              else if final.isx86_64 then
+                "x64"
+              else if final.isAarch32 then
+                "arm"
+              else if final.isAarch64 then
+                "aa64"
               else
                 final.parsed.cpu.name;
 
-            # uname -r
-            release = null;
-          };
+            darwinArch = parse.darwinArch final.parsed.cpu;
 
-          # It is important that hasSharedLibraries==false when the platform has no
-          # dynamic library loader.  Various tools (including the gcc build system)
-          # have knowledge of which platforms are incapable of dynamic linking, and
-          # will still build on/for those platforms with --enable-shared, but simply
-          # omit any `.so` build products such as libgcc_s.so.  When that happens,
-          # it causes hard-to-troubleshoot build failures.
-          hasSharedLibraries =
-            with final;
-            (
-              isAndroid
-              || isGnu
-              || isMusl # Linux (allows multiple libcs)
-              || isDarwin
-              || isSunOS
-              || isOpenBSD
-              || isFreeBSD
-              || isNetBSD # BSDs
-              || isCygwin
-              || isMinGW
-              || isWindows # Windows
-              || isWasm # WASM
-            )
-            && !isStatic;
-
-          # The difference between `isStatic` and `hasSharedLibraries` is mainly the
-          # addition of the `staticMarker` (see make-derivation.nix).  Some
-          # platforms, like embedded machines without a libc (e.g. arm-none-eabi)
-          # don't support dynamic linking, but don't get the `staticMarker`.
-          # `pkgsStatic` sets `isStatic=true`, so `pkgsStatic.hostPlatform` always
-          # has the `staticMarker`.
-          isStatic = final.isWasi || final.isRedox || final.isLLVMLibc;
-
-          # Just a guess, based on `system`
-          inherit
-            (
-              {
-                linux-kernel = args.linux-kernel or { };
-                gcc = args.gcc or { };
-              }
-              // platforms.select final
-            )
-            linux-kernel
-            gcc
-            ;
-
-          # TODO: remove after 23.05 is EOL, with an error pointing to the rust.* attrs.
-          rustc = args.rustc or { };
-
-          linuxArch =
-            if final.isAarch32 then
-              "arm"
-            else if final.isAarch64 then
-              "arm64"
-            else if final.isx86_32 then
-              "i386"
-            else if final.isx86_64 then
-              "x86_64"
-            # linux kernel does not distinguish microblaze/microblazeel
-            else if final.isMicroBlaze then
-              "microblaze"
-            else if final.isMips32 then
-              "mips"
-            else if final.isMips64 then
-              "mips" # linux kernel does not distinguish mips32/mips64
-            else if final.isPower then
-              "powerpc"
-            else if final.isRiscV then
-              "riscv"
-            else if final.isS390 then
-              "s390"
-            else if final.isLoongArch64 then
-              "loongarch"
-            else
-              final.parsed.cpu.name;
-
-          # https://source.denx.de/u-boot/u-boot/-/blob/9bfb567e5f1bfe7de8eb41f8c6d00f49d2b9a426/common/image.c#L81-106
-          ubootArch =
-            if final.isx86_32 then
-              "x86" # not i386
-            else if final.isMips64 then
-              "mips64" # uboot *does* distinguish between mips32/mips64
-            else
-              final.linuxArch; # other cases appear to agree with linuxArch
-
-          qemuArch =
-            if final.isAarch32 then
-              "arm"
-            else if final.isAarch64 then
-              "aarch64"
-            else if final.isS390 && !final.isS390x then
-              null
-            else if final.isx86_64 then
-              "x86_64"
-            else if final.isx86 then
-              "i386"
-            else if final.isMips64n32 then
-              "mipsn32${optionalString final.isLittleEndian "el"}"
-            else if final.isMips64 then
-              "mips64${optionalString final.isLittleEndian "el"}"
-            else
-              final.uname.processor;
-
-          # Name used by UEFI for architectures.
-          efiArch =
-            if final.isx86_32 then
-              "ia32"
-            else if final.isx86_64 then
-              "x64"
-            else if final.isAarch32 then
-              "arm"
-            else if final.isAarch64 then
-              "aa64"
-            else
-              final.parsed.cpu.name;
-
-          darwinArch = parse.darwinArch final.parsed.cpu;
-
-          darwinPlatform =
-            if final.isMacOS then
-              "macos"
-            else if final.isiOS then
-              "ios"
-            else
-              null;
-          # The canonical name for this attribute is darwinSdkVersion, but some
-          # platforms define the old name "sdkVer".
-          darwinSdkVersion = final.sdkVer or "11.3";
-          darwinMinVersion = final.darwinSdkVersion;
-          darwinMinVersionVariable =
-            if final.isMacOS then
-              "MACOSX_DEPLOYMENT_TARGET"
-            else if final.isiOS then
-              "IPHONEOS_DEPLOYMENT_TARGET"
-            else
-              null;
-
-          # Remove before 25.05
-          androidSdkVersion =
-            if (args ? sdkVer && !args ? androidSdkVersion) then
-              throw "For android `sdkVer` has been renamed to `androidSdkVersion`"
-            else if (args ? androidSdkVersion) then
-              args.androidSdkVersion
-            else
-              null;
-          androidNdkVersion =
-            if (args ? ndkVer && !args ? androidNdkVersion) then
-              throw "For android `ndkVer` has been renamed to `androidNdkVersion`"
-            else if (args ? androidSdkVersion) then
-              args.androidNdkVersion
-            else
-              null;
-        }
-        // (
-          let
-            selectEmulator =
-              pkgs:
-              let
-                wine = (pkgs.winePackagesFor "wine${toString final.parsed.cpu.bits}").minimal;
-              in
-              # Note: we guarantee that the return value is either `null` or a path
-              # to an emulator program. That is, if an emulator requires additional
-              # arguments, a wrapper should be used.
-              if pkgs.stdenv.hostPlatform.canExecute final then
-                lib.getExe (pkgs.writeShellScriptBin "exec" ''exec "$@"'')
-              else if final.isWindows then
-                "${wine}/bin/wine${optionalString (final.parsed.cpu.bits == 64) "64"}"
-              else if final.isLinux && pkgs.stdenv.hostPlatform.isLinux && final.qemuArch != null then
-                "${pkgs.qemu-user}/bin/qemu-${final.qemuArch}"
-              else if final.isWasi then
-                "${pkgs.wasmtime}/bin/wasmtime"
-              else if final.isMmix then
-                "${pkgs.mmixware}/bin/mmix"
+            darwinPlatform =
+              if final.isMacOS then
+                "macos"
+              else if final.isiOS then
+                "ios"
               else
                 null;
-          in
-          {
-            emulatorAvailable = pkgs: (selectEmulator pkgs) != null;
-
-            # whether final.emulator pkgs.pkgsStatic works
-            staticEmulatorAvailable =
-              pkgs: final.emulatorAvailable pkgs && (final.isLinux || final.isWasi || final.isMmix);
-
-            emulator =
-              pkgs:
-              if (final.emulatorAvailable pkgs) then
-                selectEmulator pkgs
+            # The canonical name for this attribute is darwinSdkVersion, but some
+            # platforms define the old name "sdkVer".
+            darwinSdkVersion = final.sdkVer or "11.3";
+            darwinMinVersion = final.darwinSdkVersion;
+            darwinMinVersionVariable =
+              if final.isMacOS then
+                "MACOSX_DEPLOYMENT_TARGET"
+              else if final.isiOS then
+                "IPHONEOS_DEPLOYMENT_TARGET"
               else
-                throw "Don't know how to run ${final.config} executables.";
+                null;
 
+            # Remove before 25.05
+            androidSdkVersion =
+              if (args ? sdkVer && !args ? androidSdkVersion) then
+                throw "For android `sdkVer` has been renamed to `androidSdkVersion`"
+              else if (args ? androidSdkVersion) then
+                args.androidSdkVersion
+              else
+                null;
+            androidNdkVersion =
+              if (args ? ndkVer && !args ? androidNdkVersion) then
+                throw "For android `ndkVer` has been renamed to `androidNdkVersion`"
+              else if (args ? androidSdkVersion) then
+                args.androidNdkVersion
+              else
+                null;
           }
-        )
-        // mapAttrs (n: v: v final.parsed) inspect.predicates
-        // mapAttrs (n: v: v final.gcc.arch or "default") architectures.predicates
-        // args
-        // {
-          rust = rust // {
-            # Once args.rustc.platform.target-family is deprecated and
-            # removed, there will no longer be any need to modify any
-            # values from args.rust.platform, so we can drop all the
-            # "args ? rust" etc. checks, and merge args.rust.platform in
-            # /after/.
-            platform = rust.platform or { } // {
-              # https://doc.rust-lang.org/reference/conditional-compilation.html#target_arch
-              arch =
-                if rust ? platform then
-                  rust.platform.arch
-                else if final.isAarch32 then
-                  "arm"
-                else if final.isMips64 then
-                  "mips64" # never add "el" suffix
-                else if final.isPower64 then
-                  "powerpc64" # never add "le" suffix
-                else
-                  final.parsed.cpu.name;
-
-              # https://doc.rust-lang.org/reference/conditional-compilation.html#target_os
-              os =
-                if rust ? platform then
-                  rust.platform.os or "none"
-                else if final.isDarwin then
-                  "macos"
-                else if final.isWasm && !final.isWasi then
-                  "unknown" # Needed for {wasm32,wasm64}-unknown-unknown.
+          // (
+            let
+              selectEmulator =
+                pkgs:
+                let
+                  wine = (pkgs.winePackagesFor "wine${toString final.parsed.cpu.bits}").minimal;
+                in
+                # Note: we guarantee that the return value is either `null` or a path
+                # to an emulator program. That is, if an emulator requires additional
+                # arguments, a wrapper should be used.
+                if pkgs.stdenv.hostPlatform.canExecute final then
+                  lib.getExe (pkgs.writeShellScriptBin "exec" ''exec "$@"'')
+                else if final.isWindows then
+                  "${wine}/bin/wine${optionalString (final.parsed.cpu.bits == 64) "64"}"
+                else if final.isLinux && pkgs.stdenv.hostPlatform.isLinux && final.qemuArch != null then
+                  "${pkgs.qemu-user}/bin/qemu-${final.qemuArch}"
+                else if final.isWasi then
+                  "${pkgs.wasmtime}/bin/wasmtime"
+                else if final.isMmix then
+                  "${pkgs.mmixware}/bin/mmix"
                 else
-                  final.parsed.kernel.name;
-
-              # https://doc.rust-lang.org/reference/conditional-compilation.html#target_family
-              target-family =
-                if args ? rust.platform.target-family then
-                  args.rust.platform.target-family
-                else if args ? rustc.platform.target-family then
-                  (
-                    # Since https://github.com/rust-lang/rust/pull/84072
-                    # `target-family` is a list instead of single value.
-                    let
-                      f = args.rustc.platform.target-family;
-                    in
-                    if isList f then f else [ f ]
-                  )
+                  null;
+            in
+            {
+              emulatorAvailable = pkgs: (selectEmulator pkgs) != null;
+
+              # whether final.emulator pkgs.pkgsStatic works
+              staticEmulatorAvailable =
+                pkgs: final.emulatorAvailable pkgs && (final.isLinux || final.isWasi || final.isMmix);
+
+              emulator =
+                pkgs:
+                if (final.emulatorAvailable pkgs) then
+                  selectEmulator pkgs
                 else
-                  optional final.isUnix "unix" ++ optional final.isWindows "windows" ++ optional final.isWasm "wasm";
+                  throw "Don't know how to run ${final.config} executables.";
 
-              # https://doc.rust-lang.org/reference/conditional-compilation.html#target_vendor
-              vendor =
+            }
+          )
+          // mapAttrs (n: v: v final.parsed) inspect.predicates
+          // mapAttrs (n: v: v final.gcc.arch or "default") architectures.predicates
+          // args
+          // {
+            rust = rust // {
+              # Once args.rustc.platform.target-family is deprecated and
+              # removed, there will no longer be any need to modify any
+              # values from args.rust.platform, so we can drop all the
+              # "args ? rust" etc. checks, and merge args.rust.platform in
+              # /after/.
+              platform = rust.platform or { } // {
+                # https://doc.rust-lang.org/reference/conditional-compilation.html#target_arch
+                arch =
+                  if rust ? platform then
+                    rust.platform.arch
+                  else if final.isAarch32 then
+                    "arm"
+                  else if final.isMips64 then
+                    "mips64" # never add "el" suffix
+                  else if final.isPower64 then
+                    "powerpc64" # never add "le" suffix
+                  else
+                    final.parsed.cpu.name;
+
+                # https://doc.rust-lang.org/reference/conditional-compilation.html#target_os
+                os =
+                  if rust ? platform then
+                    rust.platform.os or "none"
+                  else if final.isDarwin then
+                    "macos"
+                  else if final.isWasm && !final.isWasi then
+                    "unknown" # Needed for {wasm32,wasm64}-unknown-unknown.
+                  else
+                    final.parsed.kernel.name;
+
+                # https://doc.rust-lang.org/reference/conditional-compilation.html#target_family
+                target-family =
+                  if args ? rust.platform.target-family then
+                    args.rust.platform.target-family
+                  else if args ? rustc.platform.target-family then
+                    (
+                      # Since https://github.com/rust-lang/rust/pull/84072
+                      # `target-family` is a list instead of single value.
+                      let
+                        f = args.rustc.platform.target-family;
+                      in
+                      if isList f then f else [ f ]
+                    )
+                  else
+                    optional final.isUnix "unix" ++ optional final.isWindows "windows" ++ optional final.isWasm "wasm";
+
+                # https://doc.rust-lang.org/reference/conditional-compilation.html#target_vendor
+                vendor =
+                  let
+                    inherit (final.parsed) vendor;
+                  in
+                  rust.platform.vendor or {
+                    "w64" = "pc";
+                  }
+                  .${vendor.name} or vendor.name;
+              };
+
+              # The name of the rust target, even if it is custom. Adjustments are
+              # because rust has slightly different naming conventions than we do.
+              rustcTarget =
                 let
-                  inherit (final.parsed) vendor;
+                  inherit (final.parsed) cpu kernel abi;
+                  cpu_ =
+                    rust.platform.arch or {
+                      "armv7a" = "armv7";
+                      "armv7l" = "armv7";
+                      "armv6l" = "arm";
+                      "armv5tel" = "armv5te";
+                      "riscv32" = "riscv32gc";
+                      "riscv64" = "riscv64gc";
+                    }
+                    .${cpu.name} or cpu.name;
+                  vendor_ = final.rust.platform.vendor;
                 in
-                rust.platform.vendor or {
-                  "w64" = "pc";
-                }
-                .${vendor.name} or vendor.name;
+                # TODO: deprecate args.rustc in favour of args.rust after 23.05 is EOL.
+                args.rust.rustcTarget or args.rustc.config or (
+                  # Rust uses `wasm32-wasip?` rather than `wasm32-unknown-wasi`.
+                  # We cannot know which subversion does the user want, and
+                  # currently use WASI 0.1 as default for compatibility. Custom
+                  # users can set `rust.rustcTarget` to override it.
+                  if final.isWasi then
+                    "${cpu_}-wasip1"
+                  else
+                    "${cpu_}-${vendor_}-${kernel.name}${optionalString (abi.name != "unknown") "-${abi.name}"}"
+                );
+
+              # The name of the rust target if it is standard, or the json file
+              # containing the custom target spec.
+              rustcTargetSpec =
+                rust.rustcTargetSpec or (
+                  if rust ? platform then
+                    builtins.toFile (final.rust.rustcTarget + ".json") (toJSON rust.platform)
+                  else
+                    final.rust.rustcTarget
+                );
+
+              # The name of the rust target if it is standard, or the
+              # basename of the file containing the custom target spec,
+              # without the .json extension.
+              #
+              # This is the name used by Cargo for target subdirectories.
+              cargoShortTarget = removeSuffix ".json" (baseNameOf "${final.rust.rustcTargetSpec}");
+
+              # When used as part of an environment variable name, triples are
+              # uppercased and have all hyphens replaced by underscores:
+              #
+              # https://github.com/rust-lang/cargo/pull/9169
+              # https://github.com/rust-lang/cargo/issues/8285#issuecomment-634202431
+              cargoEnvVarTarget = replaceStrings [ "-" ] [ "_" ] (toUpper final.rust.cargoShortTarget);
+
+              # True if the target is no_std
+              # https://github.com/rust-lang/rust/blob/2e44c17c12cec45b6a682b1e53a04ac5b5fcc9d2/src/bootstrap/config.rs#L415-L421
+              isNoStdTarget = any (t: hasInfix t final.rust.rustcTarget) [
+                "-none"
+                "nvptx"
+                "switch"
+                "-uefi"
+              ];
             };
-
-            # The name of the rust target, even if it is custom. Adjustments are
-            # because rust has slightly different naming conventions than we do.
-            rustcTarget =
-              let
-                inherit (final.parsed) cpu kernel abi;
-                cpu_ =
-                  rust.platform.arch or {
-                    "armv7a" = "armv7";
-                    "armv7l" = "armv7";
-                    "armv6l" = "arm";
-                    "armv5tel" = "armv5te";
-                    "riscv32" = "riscv32gc";
-                    "riscv64" = "riscv64gc";
-                  }
-                  .${cpu.name} or cpu.name;
-                vendor_ = final.rust.platform.vendor;
-              in
-              # TODO: deprecate args.rustc in favour of args.rust after 23.05 is EOL.
-              args.rust.rustcTarget or args.rustc.config or (
-                # Rust uses `wasm32-wasip?` rather than `wasm32-unknown-wasi`.
-                # We cannot know which subversion does the user want, and
-                # currently use WASI 0.1 as default for compatibility. Custom
-                # users can set `rust.rustcTarget` to override it.
-                if final.isWasi then
-                  "${cpu_}-wasip1"
-                else
-                  "${cpu_}-${vendor_}-${kernel.name}${optionalString (abi.name != "unknown") "-${abi.name}"}"
-              );
-
-            # The name of the rust target if it is standard, or the json file
-            # containing the custom target spec.
-            rustcTargetSpec =
-              rust.rustcTargetSpec or (
-                if rust ? platform then
-                  builtins.toFile (final.rust.rustcTarget + ".json") (toJSON rust.platform)
-                else
-                  final.rust.rustcTarget
-              );
-
-            # The name of the rust target if it is standard, or the
-            # basename of the file containing the custom target spec,
-            # without the .json extension.
-            #
-            # This is the name used by Cargo for target subdirectories.
-            cargoShortTarget = removeSuffix ".json" (baseNameOf "${final.rust.rustcTargetSpec}");
-
-            # When used as part of an environment variable name, triples are
-            # uppercased and have all hyphens replaced by underscores:
-            #
-            # https://github.com/rust-lang/cargo/pull/9169
-            # https://github.com/rust-lang/cargo/issues/8285#issuecomment-634202431
-            cargoEnvVarTarget = replaceStrings [ "-" ] [ "_" ] (toUpper final.rust.cargoShortTarget);
-
-            # True if the target is no_std
-            # https://github.com/rust-lang/rust/blob/2e44c17c12cec45b6a682b1e53a04ac5b5fcc9d2/src/bootstrap/config.rs#L415-L421
-            isNoStdTarget = any (t: hasInfix t final.rust.rustcTarget) [
-              "-none"
-              "nvptx"
-              "switch"
-              "-uefi"
-            ];
           };
-        };
-    in
-    assert final.useAndroidPrebuilt -> final.isAndroid;
-    assert foldl (pass: { assertion, message }: if assertion final then pass else throw message) true (
-      final.parsed.abi.assertions or [ ]
-    );
-    final;
-
-in
-
-# Everything in this attrset is the public interface of the file.
-{
-  inherit
-    architectures
-    doubles
-    elaborate
-    equals
-    examples
-    flakeExposed
-    inspect
-    parse
-    platforms
-    systemToAttrs
-    ;
-}
+      in
+      assert final.useAndroidPrebuilt -> final.isAndroid;
+      assert foldl (pass: { assertion, message }: if assertion final then pass else throw message) true (
+        final.parsed.abi.assertions or [ ]
+      );
+      final;
+  }
+)
diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
index c330d5473bc5..80a2d9d5a26b 100644
--- a/lib/systems/inspect.nix
+++ b/lib/systems/inspect.nix
@@ -27,451 +27,453 @@ let
   abis = mapAttrs (_: abi: removeAttrs abi [ "assertions" ]) lib.systems.parse.abis;
 in
 
-rec {
-  # these patterns are to be matched against {host,build,target}Platform.parsed
-  patterns = rec {
-    # The patterns below are lists in sum-of-products form.
-    #
-    # Each attribute is list of product conditions; non-list values are treated
-    # as a singleton list.  If *any* product condition in the list matches then
-    # the predicate matches.  Each product condition is tested by
-    # `lib.attrsets.matchAttrs`, which requires a match on *all* attributes of
-    # the product.
+lib.makeExtensible (
+  self: with self; {
+    # these patterns are to be matched against {host,build,target}Platform.parsed
+    patterns = rec {
+      # The patterns below are lists in sum-of-products form.
+      #
+      # Each attribute is list of product conditions; non-list values are treated
+      # as a singleton list.  If *any* product condition in the list matches then
+      # the predicate matches.  Each product condition is tested by
+      # `lib.attrsets.matchAttrs`, which requires a match on *all* attributes of
+      # the product.
 
-    isi686 = {
-      cpu = cpuTypes.i686;
-    };
-    isx86_32 = {
-      cpu = {
-        family = "x86";
-        bits = 32;
-      };
-    };
-    isx86_64 = {
-      cpu = {
-        family = "x86";
-        bits = 64;
-      };
-    };
-    isPower = {
-      cpu = {
-        family = "power";
+      isi686 = {
+        cpu = cpuTypes.i686;
       };
-    };
-    isPower64 = {
-      cpu = {
-        family = "power";
-        bits = 64;
+      isx86_32 = {
+        cpu = {
+          family = "x86";
+          bits = 32;
+        };
       };
-    };
-    # This ABI is the default in NixOS PowerPC64 BE, but not on mainline GCC,
-    # so it sometimes causes issues in certain packages that makes the wrong
-    # assumption on the used ABI.
-    isAbiElfv2 = [
-      {
-        abi = {
-          abi = "elfv2";
+      isx86_64 = {
+        cpu = {
+          family = "x86";
+          bits = 64;
         };
-      }
-      {
-        abi = {
-          name = "musl";
+      };
+      isPower = {
+        cpu = {
+          family = "power";
         };
+      };
+      isPower64 = {
         cpu = {
           family = "power";
           bits = 64;
         };
-      }
-    ];
-    isx86 = {
-      cpu = {
-        family = "x86";
       };
-    };
-    isAarch32 = {
-      cpu = {
-        family = "arm";
-        bits = 32;
+      # This ABI is the default in NixOS PowerPC64 BE, but not on mainline GCC,
+      # so it sometimes causes issues in certain packages that makes the wrong
+      # assumption on the used ABI.
+      isAbiElfv2 = [
+        {
+          abi = {
+            abi = "elfv2";
+          };
+        }
+        {
+          abi = {
+            name = "musl";
+          };
+          cpu = {
+            family = "power";
+            bits = 64;
+          };
+        }
+      ];
+      isx86 = {
+        cpu = {
+          family = "x86";
+        };
       };
-    };
-    isArmv7 = map (
-      { arch, ... }:
-      {
-        cpu = { inherit arch; };
-      }
-    ) (filter (cpu: hasPrefix "armv7" cpu.arch or "") (attrValues cpuTypes));
-    isAarch64 = {
-      cpu = {
-        family = "arm";
-        bits = 64;
+      isAarch32 = {
+        cpu = {
+          family = "arm";
+          bits = 32;
+        };
       };
-    };
-    isAarch = {
-      cpu = {
-        family = "arm";
+      isArmv7 = map (
+        { arch, ... }:
+        {
+          cpu = { inherit arch; };
+        }
+      ) (filter (cpu: hasPrefix "armv7" cpu.arch or "") (attrValues cpuTypes));
+      isAarch64 = {
+        cpu = {
+          family = "arm";
+          bits = 64;
+        };
       };
-    };
-    isMicroBlaze = {
-      cpu = {
-        family = "microblaze";
+      isAarch = {
+        cpu = {
+          family = "arm";
+        };
       };
-    };
-    isMips = {
-      cpu = {
-        family = "mips";
+      isMicroBlaze = {
+        cpu = {
+          family = "microblaze";
+        };
       };
-    };
-    isMips32 = {
-      cpu = {
-        family = "mips";
-        bits = 32;
+      isMips = {
+        cpu = {
+          family = "mips";
+        };
       };
-    };
-    isMips64 = {
-      cpu = {
-        family = "mips";
-        bits = 64;
+      isMips32 = {
+        cpu = {
+          family = "mips";
+          bits = 32;
+        };
       };
-    };
-    isMips64n32 = {
-      cpu = {
-        family = "mips";
-        bits = 64;
+      isMips64 = {
+        cpu = {
+          family = "mips";
+          bits = 64;
+        };
       };
-      abi = {
-        abi = "n32";
+      isMips64n32 = {
+        cpu = {
+          family = "mips";
+          bits = 64;
+        };
+        abi = {
+          abi = "n32";
+        };
       };
-    };
-    isMips64n64 = {
-      cpu = {
-        family = "mips";
-        bits = 64;
+      isMips64n64 = {
+        cpu = {
+          family = "mips";
+          bits = 64;
+        };
+        abi = {
+          abi = "64";
+        };
       };
-      abi = {
-        abi = "64";
+      isMmix = {
+        cpu = {
+          family = "mmix";
+        };
       };
-    };
-    isMmix = {
-      cpu = {
-        family = "mmix";
+      isRiscV = {
+        cpu = {
+          family = "riscv";
+        };
       };
-    };
-    isRiscV = {
-      cpu = {
-        family = "riscv";
+      isRiscV32 = {
+        cpu = {
+          family = "riscv";
+          bits = 32;
+        };
       };
-    };
-    isRiscV32 = {
-      cpu = {
-        family = "riscv";
-        bits = 32;
+      isRiscV64 = {
+        cpu = {
+          family = "riscv";
+          bits = 64;
+        };
       };
-    };
-    isRiscV64 = {
-      cpu = {
-        family = "riscv";
-        bits = 64;
+      isRx = {
+        cpu = {
+          family = "rx";
+        };
       };
-    };
-    isRx = {
-      cpu = {
-        family = "rx";
+      isSparc = {
+        cpu = {
+          family = "sparc";
+        };
       };
-    };
-    isSparc = {
-      cpu = {
-        family = "sparc";
+      isSparc64 = {
+        cpu = {
+          family = "sparc";
+          bits = 64;
+        };
       };
-    };
-    isSparc64 = {
-      cpu = {
-        family = "sparc";
-        bits = 64;
+      isWasm = {
+        cpu = {
+          family = "wasm";
+        };
       };
-    };
-    isWasm = {
-      cpu = {
-        family = "wasm";
+      isMsp430 = {
+        cpu = {
+          family = "msp430";
+        };
       };
-    };
-    isMsp430 = {
-      cpu = {
-        family = "msp430";
+      isVc4 = {
+        cpu = {
+          family = "vc4";
+        };
       };
-    };
-    isVc4 = {
-      cpu = {
-        family = "vc4";
+      isAvr = {
+        cpu = {
+          family = "avr";
+        };
       };
-    };
-    isAvr = {
-      cpu = {
-        family = "avr";
+      isAlpha = {
+        cpu = {
+          family = "alpha";
+        };
       };
-    };
-    isAlpha = {
-      cpu = {
-        family = "alpha";
+      isOr1k = {
+        cpu = {
+          family = "or1k";
+        };
       };
-    };
-    isOr1k = {
-      cpu = {
-        family = "or1k";
+      isM68k = {
+        cpu = {
+          family = "m68k";
+        };
       };
-    };
-    isM68k = {
-      cpu = {
-        family = "m68k";
+      isS390 = {
+        cpu = {
+          family = "s390";
+        };
       };
-    };
-    isS390 = {
-      cpu = {
-        family = "s390";
+      isS390x = {
+        cpu = {
+          family = "s390";
+          bits = 64;
+        };
       };
-    };
-    isS390x = {
-      cpu = {
-        family = "s390";
-        bits = 64;
+      isLoongArch64 = {
+        cpu = {
+          family = "loongarch";
+          bits = 64;
+        };
       };
-    };
-    isLoongArch64 = {
-      cpu = {
-        family = "loongarch";
-        bits = 64;
+      isJavaScript = {
+        cpu = cpuTypes.javascript;
       };
-    };
-    isJavaScript = {
-      cpu = cpuTypes.javascript;
-    };
 
-    is32bit = {
-      cpu = {
-        bits = 32;
+      is32bit = {
+        cpu = {
+          bits = 32;
+        };
       };
-    };
-    is64bit = {
-      cpu = {
-        bits = 64;
+      is64bit = {
+        cpu = {
+          bits = 64;
+        };
       };
-    };
-    isILP32 =
-      [
-        {
-          cpu = {
-            family = "wasm";
-            bits = 32;
-          };
-        }
-      ]
-      ++ map
-        (a: {
-          abi = {
-            abi = a;
-          };
-        })
+      isILP32 =
         [
-          "n32"
-          "ilp32"
-          "x32"
-        ];
-    isBigEndian = {
-      cpu = {
-        significantByte = significantBytes.bigEndian;
+          {
+            cpu = {
+              family = "wasm";
+              bits = 32;
+            };
+          }
+        ]
+        ++ map
+          (a: {
+            abi = {
+              abi = a;
+            };
+          })
+          [
+            "n32"
+            "ilp32"
+            "x32"
+          ];
+      isBigEndian = {
+        cpu = {
+          significantByte = significantBytes.bigEndian;
+        };
       };
-    };
-    isLittleEndian = {
-      cpu = {
-        significantByte = significantBytes.littleEndian;
+      isLittleEndian = {
+        cpu = {
+          significantByte = significantBytes.littleEndian;
+        };
       };
-    };
 
-    isBSD = {
-      kernel = {
-        families = { inherit (kernelFamilies) bsd; };
+      isBSD = {
+        kernel = {
+          families = { inherit (kernelFamilies) bsd; };
+        };
       };
-    };
-    isDarwin = {
-      kernel = {
-        families = { inherit (kernelFamilies) darwin; };
+      isDarwin = {
+        kernel = {
+          families = { inherit (kernelFamilies) darwin; };
+        };
       };
-    };
-    isUnix = [
-      isBSD
-      isDarwin
-      isLinux
-      isSunOS
-      isCygwin
-      isRedox
-    ];
+      isUnix = [
+        isBSD
+        isDarwin
+        isLinux
+        isSunOS
+        isCygwin
+        isRedox
+      ];
 
-    isMacOS = {
-      kernel = kernels.macos;
-    };
-    isiOS = {
-      kernel = kernels.ios;
-    };
-    isLinux = {
-      kernel = kernels.linux;
-    };
-    isSunOS = {
-      kernel = kernels.solaris;
-    };
-    isFreeBSD = {
-      kernel = {
-        name = "freebsd";
+      isMacOS = {
+        kernel = kernels.macos;
+      };
+      isiOS = {
+        kernel = kernels.ios;
+      };
+      isLinux = {
+        kernel = kernels.linux;
+      };
+      isSunOS = {
+        kernel = kernels.solaris;
+      };
+      isFreeBSD = {
+        kernel = {
+          name = "freebsd";
+        };
+      };
+      isNetBSD = {
+        kernel = kernels.netbsd;
+      };
+      isOpenBSD = {
+        kernel = kernels.openbsd;
+      };
+      isWindows = {
+        kernel = kernels.windows;
+      };
+      isCygwin = {
+        kernel = kernels.windows;
+        abi = abis.cygnus;
+      };
+      isMinGW = {
+        kernel = kernels.windows;
+        abi = abis.gnu;
+      };
+      isWasi = {
+        kernel = kernels.wasi;
+      };
+      isRedox = {
+        kernel = kernels.redox;
+      };
+      isGhcjs = {
+        kernel = kernels.ghcjs;
+      };
+      isGenode = {
+        kernel = kernels.genode;
+      };
+      isNone = {
+        kernel = kernels.none;
       };
-    };
-    isNetBSD = {
-      kernel = kernels.netbsd;
-    };
-    isOpenBSD = {
-      kernel = kernels.openbsd;
-    };
-    isWindows = {
-      kernel = kernels.windows;
-    };
-    isCygwin = {
-      kernel = kernels.windows;
-      abi = abis.cygnus;
-    };
-    isMinGW = {
-      kernel = kernels.windows;
-      abi = abis.gnu;
-    };
-    isWasi = {
-      kernel = kernels.wasi;
-    };
-    isRedox = {
-      kernel = kernels.redox;
-    };
-    isGhcjs = {
-      kernel = kernels.ghcjs;
-    };
-    isGenode = {
-      kernel = kernels.genode;
-    };
-    isNone = {
-      kernel = kernels.none;
-    };
 
-    isAndroid = [
-      { abi = abis.android; }
-      { abi = abis.androideabi; }
-    ];
-    isGnu =
-      with abis;
-      map (a: { abi = a; }) [
-        gnuabi64
-        gnuabin32
-        gnu
-        gnueabi
-        gnueabihf
-        gnuabielfv1
-        gnuabielfv2
-      ];
-    isMusl =
-      with abis;
-      map (a: { abi = a; }) [
-        musl
-        musleabi
-        musleabihf
-        muslabin32
-        muslabi64
-      ];
-    isUClibc =
-      with abis;
-      map (a: { abi = a; }) [
-        uclibc
-        uclibceabi
-        uclibceabihf
+      isAndroid = [
+        { abi = abis.android; }
+        { abi = abis.androideabi; }
       ];
-    isLLVMLibc = [ { abi = abis.llvm; } ];
+      isGnu =
+        with abis;
+        map (a: { abi = a; }) [
+          gnuabi64
+          gnuabin32
+          gnu
+          gnueabi
+          gnueabihf
+          gnuabielfv1
+          gnuabielfv2
+        ];
+      isMusl =
+        with abis;
+        map (a: { abi = a; }) [
+          musl
+          musleabi
+          musleabihf
+          muslabin32
+          muslabi64
+        ];
+      isUClibc =
+        with abis;
+        map (a: { abi = a; }) [
+          uclibc
+          uclibceabi
+          uclibceabihf
+        ];
+      isLLVMLibc = [ { abi = abis.llvm; } ];
 
-    isEfi = [
-      {
-        cpu = {
-          family = "arm";
-          version = "6";
-        };
-      }
-      {
-        cpu = {
-          family = "arm";
-          version = "7";
-        };
-      }
-      {
-        cpu = {
-          family = "arm";
-          version = "8";
-        };
-      }
-      {
-        cpu = {
-          family = "riscv";
-        };
-      }
-      {
-        cpu = {
-          family = "x86";
-        };
-      }
-    ];
+      isEfi = [
+        {
+          cpu = {
+            family = "arm";
+            version = "6";
+          };
+        }
+        {
+          cpu = {
+            family = "arm";
+            version = "7";
+          };
+        }
+        {
+          cpu = {
+            family = "arm";
+            version = "8";
+          };
+        }
+        {
+          cpu = {
+            family = "riscv";
+          };
+        }
+        {
+          cpu = {
+            family = "x86";
+          };
+        }
+      ];
 
-    isElf = {
-      kernel.execFormat = execFormats.elf;
-    };
-    isMacho = {
-      kernel.execFormat = execFormats.macho;
+      isElf = {
+        kernel.execFormat = execFormats.elf;
+      };
+      isMacho = {
+        kernel.execFormat = execFormats.macho;
+      };
     };
-  };
 
-  # given two patterns, return a pattern which is their logical AND.
-  # Since a pattern is a list-of-disjuncts, this needs to
-  patternLogicalAnd =
-    pat1_: pat2_:
-    let
-      # patterns can be either a list or a (bare) singleton; turn
-      # them into singletons for uniform handling
-      pat1 = toList pat1_;
-      pat2 = toList pat2_;
-    in
-    concatMap (
-      attr1:
-      map (
-        attr2:
-        recursiveUpdateUntil (
-          path: subattr1: subattr2:
-          if (builtins.intersectAttrs subattr1 subattr2) == { } || subattr1 == subattr2 then
-            true
-          else
-            throw ''
-              pattern conflict at path ${toString path}:
-                ${toJSON subattr1}
-                ${toJSON subattr2}
-            ''
-        ) attr1 attr2
-      ) pat2
-    ) pat1;
+    # given two patterns, return a pattern which is their logical AND.
+    # Since a pattern is a list-of-disjuncts, this needs to
+    patternLogicalAnd =
+      pat1_: pat2_:
+      let
+        # patterns can be either a list or a (bare) singleton; turn
+        # them into singletons for uniform handling
+        pat1 = toList pat1_;
+        pat2 = toList pat2_;
+      in
+      concatMap (
+        attr1:
+        map (
+          attr2:
+          recursiveUpdateUntil (
+            path: subattr1: subattr2:
+            if (builtins.intersectAttrs subattr1 subattr2) == { } || subattr1 == subattr2 then
+              true
+            else
+              throw ''
+                pattern conflict at path ${toString path}:
+                  ${toJSON subattr1}
+                  ${toJSON subattr2}
+              ''
+          ) attr1 attr2
+        ) pat2
+      ) pat1;
 
-  matchAnyAttrs =
-    patterns:
-    if isList patterns then
-      attrs: any (pattern: matchAttrs pattern attrs) patterns
-    else
-      matchAttrs patterns;
+    matchAnyAttrs =
+      patterns:
+      if isList patterns then
+        attrs: any (pattern: matchAttrs pattern attrs) patterns
+      else
+        matchAttrs patterns;
 
-  predicates = mapAttrs (_: matchAnyAttrs) patterns;
+    predicates = mapAttrs (_: matchAnyAttrs) patterns;
 
-  # these patterns are to be matched against the entire
-  # {host,build,target}Platform structure; they include a `parsed={}` marker so
-  # that `lib.meta.availableOn` can distinguish them from the patterns which
-  # apply only to the `parsed` field.
+    # these patterns are to be matched against the entire
+    # {host,build,target}Platform structure; they include a `parsed={}` marker so
+    # that `lib.meta.availableOn` can distinguish them from the patterns which
+    # apply only to the `parsed` field.
 
-  platformPatterns = mapAttrs (_: p: { parsed = { }; } // p) {
-    isStatic = {
-      isStatic = true;
+    platformPatterns = mapAttrs (_: p: { parsed = { }; } // p) {
+      isStatic = {
+        isStatic = true;
+      };
     };
-  };
-}
+  }
+)
diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
index ec773c824def..ffec7aa0f17c 100644
--- a/lib/systems/parse.nix
+++ b/lib/systems/parse.nix
@@ -74,893 +74,896 @@ let
     if found == null then x else elemAt found 0;
 
 in
+lib.makeExtensible (
+  self: with self; {
+    ################################################################################
+
+    types.openSignificantByte = mkOptionType {
+      name = "significant-byte";
+      description = "Endianness";
+      merge = mergeOneOption;
+    };
 
-rec {
-
-  ################################################################################
-
-  types.openSignificantByte = mkOptionType {
-    name = "significant-byte";
-    description = "Endianness";
-    merge = mergeOneOption;
-  };
-
-  types.significantByte = enum (attrValues significantBytes);
-
-  significantBytes = setTypes types.openSignificantByte {
-    bigEndian = { };
-    littleEndian = { };
-  };
-
-  ################################################################################
-
-  # Reasonable power of 2
-  types.bitWidth = enum [
-    8
-    16
-    32
-    64
-    128
-  ];
-
-  ################################################################################
-
-  types.openCpuType = mkOptionType {
-    name = "cpu-type";
-    description = "instruction set architecture name and information";
-    merge = mergeOneOption;
-    check =
-      x:
-      types.bitWidth.check x.bits
-      && (if 8 < x.bits then types.significantByte.check x.significantByte else !(x ? significantByte));
-  };
-
-  types.cpuType = enum (attrValues cpuTypes);
-
-  cpuTypes =
-    let
-      inherit (significantBytes) bigEndian littleEndian;
-    in
-    setTypes types.openCpuType {
-      arm = {
-        bits = 32;
-        significantByte = littleEndian;
-        family = "arm";
-      };
-      armv5tel = {
-        bits = 32;
-        significantByte = littleEndian;
-        family = "arm";
-        version = "5";
-        arch = "armv5t";
-      };
-      armv6m = {
-        bits = 32;
-        significantByte = littleEndian;
-        family = "arm";
-        version = "6";
-        arch = "armv6-m";
-      };
-      armv6l = {
-        bits = 32;
-        significantByte = littleEndian;
-        family = "arm";
-        version = "6";
-        arch = "armv6";
-      };
-      armv7a = {
-        bits = 32;
-        significantByte = littleEndian;
-        family = "arm";
-        version = "7";
-        arch = "armv7-a";
-      };
-      armv7r = {
-        bits = 32;
-        significantByte = littleEndian;
-        family = "arm";
-        version = "7";
-        arch = "armv7-r";
-      };
-      armv7m = {
-        bits = 32;
-        significantByte = littleEndian;
-        family = "arm";
-        version = "7";
-        arch = "armv7-m";
-      };
-      armv7l = {
-        bits = 32;
-        significantByte = littleEndian;
-        family = "arm";
-        version = "7";
-        arch = "armv7";
-      };
-      armv8a = {
-        bits = 32;
-        significantByte = littleEndian;
-        family = "arm";
-        version = "8";
-        arch = "armv8-a";
-      };
-      armv8r = {
-        bits = 32;
-        significantByte = littleEndian;
-        family = "arm";
-        version = "8";
-        arch = "armv8-a";
-      };
-      armv8m = {
-        bits = 32;
-        significantByte = littleEndian;
-        family = "arm";
-        version = "8";
-        arch = "armv8-m";
-      };
-      aarch64 = {
-        bits = 64;
-        significantByte = littleEndian;
-        family = "arm";
-        version = "8";
-        arch = "armv8-a";
-      };
-      aarch64_be = {
-        bits = 64;
-        significantByte = bigEndian;
-        family = "arm";
-        version = "8";
-        arch = "armv8-a";
-      };
-
-      i386 = {
-        bits = 32;
-        significantByte = littleEndian;
-        family = "x86";
-        arch = "i386";
-      };
-      i486 = {
-        bits = 32;
-        significantByte = littleEndian;
-        family = "x86";
-        arch = "i486";
-      };
-      i586 = {
-        bits = 32;
-        significantByte = littleEndian;
-        family = "x86";
-        arch = "i586";
-      };
-      i686 = {
-        bits = 32;
-        significantByte = littleEndian;
-        family = "x86";
-        arch = "i686";
-      };
-      x86_64 = {
-        bits = 64;
-        significantByte = littleEndian;
-        family = "x86";
-        arch = "x86-64";
-      };
-
-      microblaze = {
-        bits = 32;
-        significantByte = bigEndian;
-        family = "microblaze";
-      };
-      microblazeel = {
-        bits = 32;
-        significantByte = littleEndian;
-        family = "microblaze";
-      };
-
-      mips = {
-        bits = 32;
-        significantByte = bigEndian;
-        family = "mips";
-      };
-      mipsel = {
-        bits = 32;
-        significantByte = littleEndian;
-        family = "mips";
-      };
-      mips64 = {
-        bits = 64;
-        significantByte = bigEndian;
-        family = "mips";
-      };
-      mips64el = {
-        bits = 64;
-        significantByte = littleEndian;
-        family = "mips";
-      };
-
-      mmix = {
-        bits = 64;
-        significantByte = bigEndian;
-        family = "mmix";
-      };
-
-      m68k = {
-        bits = 32;
-        significantByte = bigEndian;
-        family = "m68k";
-      };
+    types.significantByte = enum (attrValues self.significantBytes);
 
-      powerpc = {
-        bits = 32;
-        significantByte = bigEndian;
-        family = "power";
-      };
-      powerpc64 = {
-        bits = 64;
-        significantByte = bigEndian;
-        family = "power";
-      };
-      powerpc64le = {
-        bits = 64;
-        significantByte = littleEndian;
-        family = "power";
-      };
-      powerpcle = {
-        bits = 32;
-        significantByte = littleEndian;
-        family = "power";
-      };
+    significantBytes = setTypes self.types.openSignificantByte {
+      bigEndian = { };
+      littleEndian = { };
+    };
 
-      riscv32 = {
-        bits = 32;
-        significantByte = littleEndian;
-        family = "riscv";
-      };
-      riscv64 = {
-        bits = 64;
-        significantByte = littleEndian;
-        family = "riscv";
-      };
+    ################################################################################
 
-      s390 = {
-        bits = 32;
-        significantByte = bigEndian;
-        family = "s390";
-      };
-      s390x = {
-        bits = 64;
-        significantByte = bigEndian;
-        family = "s390";
-      };
+    # Reasonable power of 2
+    types.bitWidth = enum [
+      8
+      16
+      32
+      64
+      128
+    ];
 
-      sparc = {
-        bits = 32;
-        significantByte = bigEndian;
-        family = "sparc";
-      };
-      sparc64 = {
-        bits = 64;
-        significantByte = bigEndian;
-        family = "sparc";
-      };
+    ################################################################################
+
+    types.openCpuType = mkOptionType {
+      name = "cpu-type";
+      description = "instruction set architecture name and information";
+      merge = mergeOneOption;
+      check =
+        x:
+        self.types.bitWidth.check x.bits
+        && (
+          if 8 < x.bits then self.types.significantByte.check x.significantByte else !(x ? significantByte)
+        );
+    };
 
-      wasm32 = {
-        bits = 32;
-        significantByte = littleEndian;
-        family = "wasm";
-      };
-      wasm64 = {
-        bits = 64;
-        significantByte = littleEndian;
-        family = "wasm";
-      };
+    types.cpuType = enum (attrValues self.cpuTypes);
+
+    cpuTypes =
+      let
+        inherit (significantBytes) bigEndian littleEndian;
+      in
+      setTypes self.types.openCpuType {
+        arm = {
+          bits = 32;
+          significantByte = littleEndian;
+          family = "arm";
+        };
+        armv5tel = {
+          bits = 32;
+          significantByte = littleEndian;
+          family = "arm";
+          version = "5";
+          arch = "armv5t";
+        };
+        armv6m = {
+          bits = 32;
+          significantByte = littleEndian;
+          family = "arm";
+          version = "6";
+          arch = "armv6-m";
+        };
+        armv6l = {
+          bits = 32;
+          significantByte = littleEndian;
+          family = "arm";
+          version = "6";
+          arch = "armv6";
+        };
+        armv7a = {
+          bits = 32;
+          significantByte = littleEndian;
+          family = "arm";
+          version = "7";
+          arch = "armv7-a";
+        };
+        armv7r = {
+          bits = 32;
+          significantByte = littleEndian;
+          family = "arm";
+          version = "7";
+          arch = "armv7-r";
+        };
+        armv7m = {
+          bits = 32;
+          significantByte = littleEndian;
+          family = "arm";
+          version = "7";
+          arch = "armv7-m";
+        };
+        armv7l = {
+          bits = 32;
+          significantByte = littleEndian;
+          family = "arm";
+          version = "7";
+          arch = "armv7";
+        };
+        armv8a = {
+          bits = 32;
+          significantByte = littleEndian;
+          family = "arm";
+          version = "8";
+          arch = "armv8-a";
+        };
+        armv8r = {
+          bits = 32;
+          significantByte = littleEndian;
+          family = "arm";
+          version = "8";
+          arch = "armv8-a";
+        };
+        armv8m = {
+          bits = 32;
+          significantByte = littleEndian;
+          family = "arm";
+          version = "8";
+          arch = "armv8-m";
+        };
+        aarch64 = {
+          bits = 64;
+          significantByte = littleEndian;
+          family = "arm";
+          version = "8";
+          arch = "armv8-a";
+        };
+        aarch64_be = {
+          bits = 64;
+          significantByte = bigEndian;
+          family = "arm";
+          version = "8";
+          arch = "armv8-a";
+        };
+
+        i386 = {
+          bits = 32;
+          significantByte = littleEndian;
+          family = "x86";
+          arch = "i386";
+        };
+        i486 = {
+          bits = 32;
+          significantByte = littleEndian;
+          family = "x86";
+          arch = "i486";
+        };
+        i586 = {
+          bits = 32;
+          significantByte = littleEndian;
+          family = "x86";
+          arch = "i586";
+        };
+        i686 = {
+          bits = 32;
+          significantByte = littleEndian;
+          family = "x86";
+          arch = "i686";
+        };
+        x86_64 = {
+          bits = 64;
+          significantByte = littleEndian;
+          family = "x86";
+          arch = "x86-64";
+        };
+
+        microblaze = {
+          bits = 32;
+          significantByte = bigEndian;
+          family = "microblaze";
+        };
+        microblazeel = {
+          bits = 32;
+          significantByte = littleEndian;
+          family = "microblaze";
+        };
+
+        mips = {
+          bits = 32;
+          significantByte = bigEndian;
+          family = "mips";
+        };
+        mipsel = {
+          bits = 32;
+          significantByte = littleEndian;
+          family = "mips";
+        };
+        mips64 = {
+          bits = 64;
+          significantByte = bigEndian;
+          family = "mips";
+        };
+        mips64el = {
+          bits = 64;
+          significantByte = littleEndian;
+          family = "mips";
+        };
+
+        mmix = {
+          bits = 64;
+          significantByte = bigEndian;
+          family = "mmix";
+        };
+
+        m68k = {
+          bits = 32;
+          significantByte = bigEndian;
+          family = "m68k";
+        };
+
+        powerpc = {
+          bits = 32;
+          significantByte = bigEndian;
+          family = "power";
+        };
+        powerpc64 = {
+          bits = 64;
+          significantByte = bigEndian;
+          family = "power";
+        };
+        powerpc64le = {
+          bits = 64;
+          significantByte = littleEndian;
+          family = "power";
+        };
+        powerpcle = {
+          bits = 32;
+          significantByte = littleEndian;
+          family = "power";
+        };
+
+        riscv32 = {
+          bits = 32;
+          significantByte = littleEndian;
+          family = "riscv";
+        };
+        riscv64 = {
+          bits = 64;
+          significantByte = littleEndian;
+          family = "riscv";
+        };
+
+        s390 = {
+          bits = 32;
+          significantByte = bigEndian;
+          family = "s390";
+        };
+        s390x = {
+          bits = 64;
+          significantByte = bigEndian;
+          family = "s390";
+        };
+
+        sparc = {
+          bits = 32;
+          significantByte = bigEndian;
+          family = "sparc";
+        };
+        sparc64 = {
+          bits = 64;
+          significantByte = bigEndian;
+          family = "sparc";
+        };
+
+        wasm32 = {
+          bits = 32;
+          significantByte = littleEndian;
+          family = "wasm";
+        };
+        wasm64 = {
+          bits = 64;
+          significantByte = littleEndian;
+          family = "wasm";
+        };
+
+        alpha = {
+          bits = 64;
+          significantByte = littleEndian;
+          family = "alpha";
+        };
+
+        rx = {
+          bits = 32;
+          significantByte = littleEndian;
+          family = "rx";
+        };
+        msp430 = {
+          bits = 16;
+          significantByte = littleEndian;
+          family = "msp430";
+        };
+        avr = {
+          bits = 8;
+          family = "avr";
+        };
+
+        vc4 = {
+          bits = 32;
+          significantByte = littleEndian;
+          family = "vc4";
+        };
+
+        or1k = {
+          bits = 32;
+          significantByte = bigEndian;
+          family = "or1k";
+        };
+
+        loongarch64 = {
+          bits = 64;
+          significantByte = littleEndian;
+          family = "loongarch";
+        };
+
+        javascript = {
+          bits = 32;
+          significantByte = littleEndian;
+          family = "javascript";
+        };
+      }
+      // {
+        # aliases
+        # Apple architecture name, as used by `darwinArch`; required by
+        # LLVM ≥ 20.
+        arm64 = cpuTypes.aarch64;
+      };
+
+    # GNU build systems assume that older NetBSD architectures are using a.out.
+    gnuNetBSDDefaultExecFormat =
+      cpu:
+      if
+        (cpu.family == "arm" && cpu.bits == 32)
+        || (cpu.family == "sparc" && cpu.bits == 32)
+        || (cpu.family == "m68k" && cpu.bits == 32)
+        || (cpu.family == "x86" && cpu.bits == 32)
+      then
+        execFormats.aout
+      else
+        execFormats.elf;
+
+    # Determine when two CPUs are compatible with each other. That is,
+    # can code built for system B run on system A? For that to happen,
+    # the programs that system B accepts must be a subset of the
+    # programs that system A accepts.
+    #
+    # We have the following properties of the compatibility relation,
+    # which must be preserved when adding compatibility information for
+    # additional CPUs.
+    # - (reflexivity)
+    #   Every CPU is compatible with itself.
+    # - (transitivity)
+    #   If A is compatible with B and B is compatible with C then A is compatible with C.
+    #
+    # Note: Since 22.11 the archs of a mode switching CPU are no longer considered
+    # pairwise compatible. Mode switching implies that binaries built for A
+    # and B respectively can't be executed at the same time.
+    isCompatible =
+      with cpuTypes;
+      a: b:
+      any id [
+        # x86
+        (b == i386 && isCompatible a i486)
+        (b == i486 && isCompatible a i586)
+        (b == i586 && isCompatible a i686)
+
+        # XXX: Not true in some cases. Like in WSL mode.
+        (b == i686 && isCompatible a x86_64)
+
+        # ARMv4
+        (b == arm && isCompatible a armv5tel)
+
+        # ARMv5
+        (b == armv5tel && isCompatible a armv6l)
+
+        # ARMv6
+        (b == armv6l && isCompatible a armv6m)
+        (b == armv6m && isCompatible a armv7l)
+
+        # ARMv7
+        (b == armv7l && isCompatible a armv7a)
+        (b == armv7l && isCompatible a armv7r)
+        (b == armv7l && isCompatible a armv7m)
+
+        # ARMv8
+        (b == aarch64 && a == armv8a)
+        (b == armv8a && isCompatible a aarch64)
+        (b == armv8r && isCompatible a armv8a)
+        (b == armv8m && isCompatible a armv8a)
+
+        # PowerPC
+        (b == powerpc && isCompatible a powerpc64)
+        (b == powerpcle && isCompatible a powerpc64le)
+
+        # MIPS
+        (b == mips && isCompatible a mips64)
+        (b == mipsel && isCompatible a mips64el)
+
+        # RISCV
+        (b == riscv32 && isCompatible a riscv64)
+
+        # SPARC
+        (b == sparc && isCompatible a sparc64)
+
+        # WASM
+        (b == wasm32 && isCompatible a wasm64)
+
+        # identity
+        (b == a)
+      ];
 
-      alpha = {
-        bits = 64;
-        significantByte = littleEndian;
-        family = "alpha";
-      };
+    ################################################################################
 
-      rx = {
-        bits = 32;
-        significantByte = littleEndian;
-        family = "rx";
-      };
-      msp430 = {
-        bits = 16;
-        significantByte = littleEndian;
-        family = "msp430";
-      };
-      avr = {
-        bits = 8;
-        family = "avr";
-      };
+    types.openVendor = mkOptionType {
+      name = "vendor";
+      description = "vendor for the platform";
+      merge = mergeOneOption;
+    };
 
-      vc4 = {
-        bits = 32;
-        significantByte = littleEndian;
-        family = "vc4";
-      };
+    types.vendor = enum (attrValues self.vendors);
 
-      or1k = {
-        bits = 32;
-        significantByte = bigEndian;
-        family = "or1k";
-      };
+    vendors = setTypes self.types.openVendor {
+      apple = { };
+      pc = { };
+      knuth = { };
 
-      loongarch64 = {
-        bits = 64;
-        significantByte = littleEndian;
-        family = "loongarch";
-      };
+      # Actually matters, unlocking some MinGW-w64-specific options in GCC. See
+      # bottom of https://sourceforge.net/p/mingw-w64/wiki2/Unicode%20apps/
+      w64 = { };
 
-      javascript = {
-        bits = 32;
-        significantByte = littleEndian;
-        family = "javascript";
-      };
-    }
-    // {
-      # aliases
-      # Apple architecture name, as used by `darwinArch`; required by
-      # LLVM ≥ 20.
-      arm64 = cpuTypes.aarch64;
+      none = { };
+      unknown = { };
     };
 
-  # GNU build systems assume that older NetBSD architectures are using a.out.
-  gnuNetBSDDefaultExecFormat =
-    cpu:
-    if
-      (cpu.family == "arm" && cpu.bits == 32)
-      || (cpu.family == "sparc" && cpu.bits == 32)
-      || (cpu.family == "m68k" && cpu.bits == 32)
-      || (cpu.family == "x86" && cpu.bits == 32)
-    then
-      execFormats.aout
-    else
-      execFormats.elf;
-
-  # Determine when two CPUs are compatible with each other. That is,
-  # can code built for system B run on system A? For that to happen,
-  # the programs that system B accepts must be a subset of the
-  # programs that system A accepts.
-  #
-  # We have the following properties of the compatibility relation,
-  # which must be preserved when adding compatibility information for
-  # additional CPUs.
-  # - (reflexivity)
-  #   Every CPU is compatible with itself.
-  # - (transitivity)
-  #   If A is compatible with B and B is compatible with C then A is compatible with C.
-  #
-  # Note: Since 22.11 the archs of a mode switching CPU are no longer considered
-  # pairwise compatible. Mode switching implies that binaries built for A
-  # and B respectively can't be executed at the same time.
-  isCompatible =
-    with cpuTypes;
-    a: b:
-    any id [
-      # x86
-      (b == i386 && isCompatible a i486)
-      (b == i486 && isCompatible a i586)
-      (b == i586 && isCompatible a i686)
-
-      # XXX: Not true in some cases. Like in WSL mode.
-      (b == i686 && isCompatible a x86_64)
-
-      # ARMv4
-      (b == arm && isCompatible a armv5tel)
-
-      # ARMv5
-      (b == armv5tel && isCompatible a armv6l)
-
-      # ARMv6
-      (b == armv6l && isCompatible a armv6m)
-      (b == armv6m && isCompatible a armv7l)
-
-      # ARMv7
-      (b == armv7l && isCompatible a armv7a)
-      (b == armv7l && isCompatible a armv7r)
-      (b == armv7l && isCompatible a armv7m)
-
-      # ARMv8
-      (b == aarch64 && a == armv8a)
-      (b == armv8a && isCompatible a aarch64)
-      (b == armv8r && isCompatible a armv8a)
-      (b == armv8m && isCompatible a armv8a)
-
-      # PowerPC
-      (b == powerpc && isCompatible a powerpc64)
-      (b == powerpcle && isCompatible a powerpc64le)
-
-      # MIPS
-      (b == mips && isCompatible a mips64)
-      (b == mipsel && isCompatible a mips64el)
-
-      # RISCV
-      (b == riscv32 && isCompatible a riscv64)
-
-      # SPARC
-      (b == sparc && isCompatible a sparc64)
-
-      # WASM
-      (b == wasm32 && isCompatible a wasm64)
-
-      # identity
-      (b == a)
-    ];
-
-  ################################################################################
+    ################################################################################
 
-  types.openVendor = mkOptionType {
-    name = "vendor";
-    description = "vendor for the platform";
-    merge = mergeOneOption;
-  };
-
-  types.vendor = enum (attrValues vendors);
-
-  vendors = setTypes types.openVendor {
-    apple = { };
-    pc = { };
-    knuth = { };
+    types.openExecFormat = mkOptionType {
+      name = "exec-format";
+      description = "executable container used by the kernel";
+      merge = mergeOneOption;
+    };
 
-    # Actually matters, unlocking some MinGW-w64-specific options in GCC. See
-    # bottom of https://sourceforge.net/p/mingw-w64/wiki2/Unicode%20apps/
-    w64 = { };
+    types.execFormat = enum (attrValues execFormats);
 
-    none = { };
-    unknown = { };
-  };
+    execFormats = setTypes self.types.openExecFormat {
+      aout = { }; # a.out
+      elf = { };
+      macho = { };
+      pe = { };
+      wasm = { };
 
-  ################################################################################
+      unknown = { };
+    };
 
-  types.openExecFormat = mkOptionType {
-    name = "exec-format";
-    description = "executable container used by the kernel";
-    merge = mergeOneOption;
-  };
+    ################################################################################
 
-  types.execFormat = enum (attrValues execFormats);
+    types.openKernelFamily = mkOptionType {
+      name = "exec-format";
+      description = "executable container used by the kernel";
+      merge = mergeOneOption;
+    };
 
-  execFormats = setTypes types.openExecFormat {
-    aout = { }; # a.out
-    elf = { };
-    macho = { };
-    pe = { };
-    wasm = { };
+    types.kernelFamily = enum (attrValues self.kernelFamilies);
 
-    unknown = { };
-  };
+    kernelFamilies = setTypes self.types.openKernelFamily {
+      bsd = { };
+      darwin = { };
+    };
 
-  ################################################################################
+    ################################################################################
 
-  types.openKernelFamily = mkOptionType {
-    name = "exec-format";
-    description = "executable container used by the kernel";
-    merge = mergeOneOption;
-  };
+    types.openKernel = mkOptionType {
+      name = "kernel";
+      description = "kernel name and information";
+      merge = mergeOneOption;
+      check =
+        x:
+        self.types.execFormat.check x.execFormat
+        && all self.types.kernelFamily.check (attrValues x.families);
+    };
 
-  types.kernelFamily = enum (attrValues kernelFamilies);
+    types.kernel = enum (attrValues self.kernels);
+
+    kernels =
+      let
+        inherit (execFormats)
+          elf
+          pe
+          wasm
+          unknown
+          macho
+          ;
+        inherit (kernelFamilies) bsd darwin;
+      in
+      setTypes self.types.openKernel {
+        # TODO(@Ericson2314): Don't want to mass-rebuild yet to keeping 'darwin' as
+        # the normalized name for macOS.
+        macos = {
+          execFormat = macho;
+          families = { inherit darwin; };
+          name = "darwin";
+        };
+        ios = {
+          execFormat = macho;
+          families = { inherit darwin; };
+        };
+        freebsd = {
+          execFormat = elf;
+          families = { inherit bsd; };
+          name = "freebsd";
+        };
+        linux = {
+          execFormat = elf;
+          families = { };
+        };
+        netbsd = {
+          execFormat = elf;
+          families = { inherit bsd; };
+        };
+        none = {
+          execFormat = unknown;
+          families = { };
+        };
+        openbsd = {
+          execFormat = elf;
+          families = { inherit bsd; };
+        };
+        solaris = {
+          execFormat = elf;
+          families = { };
+        };
+        wasi = {
+          execFormat = wasm;
+          families = { };
+        };
+        redox = {
+          execFormat = elf;
+          families = { };
+        };
+        windows = {
+          execFormat = pe;
+          families = { };
+        };
+        ghcjs = {
+          execFormat = unknown;
+          families = { };
+        };
+        genode = {
+          execFormat = elf;
+          families = { };
+        };
+        mmixware = {
+          execFormat = unknown;
+          families = { };
+        };
+      }
+      // {
+        # aliases
+        # 'darwin' is the kernel for all of them. We choose macOS by default.
+        darwin = kernels.macos;
+        watchos = kernels.ios;
+        tvos = kernels.ios;
+        win32 = kernels.windows;
+      };
+
+    ################################################################################
+
+    types.openAbi = mkOptionType {
+      name = "abi";
+      description = "binary interface for compiled code and syscalls";
+      merge = mergeOneOption;
+    };
 
-  kernelFamilies = setTypes types.openKernelFamily {
-    bsd = { };
-    darwin = { };
-  };
+    types.abi = enum (attrValues self.abis);
 
-  ################################################################################
+    abis = setTypes self.types.openAbi {
+      cygnus = { };
+      msvc = { };
 
-  types.openKernel = mkOptionType {
-    name = "kernel";
-    description = "kernel name and information";
-    merge = mergeOneOption;
-    check =
-      x: types.execFormat.check x.execFormat && all types.kernelFamily.check (attrValues x.families);
-  };
+      # Note: eabi is specific to ARM and PowerPC.
+      # On PowerPC, this corresponds to PPCEABI.
+      # On ARM, this corresponds to ARMEABI.
+      eabi = {
+        float = "soft";
+      };
+      eabihf = {
+        float = "hard";
+      };
 
-  types.kernel = enum (attrValues kernels);
+      # Other architectures should use ELF in embedded situations.
+      elf = { };
 
-  kernels =
-    let
-      inherit (execFormats)
-        elf
-        pe
-        wasm
-        unknown
-        macho
-        ;
-      inherit (kernelFamilies) bsd darwin;
-    in
-    setTypes types.openKernel {
-      # TODO(@Ericson2314): Don't want to mass-rebuild yet to keeping 'darwin' as
-      # the normalized name for macOS.
-      macos = {
-        execFormat = macho;
-        families = { inherit darwin; };
-        name = "darwin";
+      androideabi = { };
+      android = {
+        assertions = [
+          {
+            assertion = platform: !platform.isAarch32;
+            message = ''
+              The "android" ABI is not for 32-bit ARM. Use "androideabi" instead.
+            '';
+          }
+        ];
       };
-      ios = {
-        execFormat = macho;
-        families = { inherit darwin; };
+
+      gnueabi = {
+        float = "soft";
       };
-      freebsd = {
-        execFormat = elf;
-        families = { inherit bsd; };
-        name = "freebsd";
+      gnueabihf = {
+        float = "hard";
       };
-      linux = {
-        execFormat = elf;
-        families = { };
+      gnu = {
+        assertions = [
+          {
+            assertion = platform: !platform.isAarch32;
+            message = ''
+              The "gnu" ABI is ambiguous on 32-bit ARM. Use "gnueabi" or "gnueabihf" instead.
+            '';
+          }
+          {
+            assertion = platform: !(platform.isPower64 && platform.isBigEndian);
+            message = ''
+              The "gnu" ABI is ambiguous on big-endian 64-bit PowerPC. Use "gnuabielfv2" or "gnuabielfv1" instead.
+            '';
+          }
+        ];
       };
-      netbsd = {
-        execFormat = elf;
-        families = { inherit bsd; };
+      gnuabi64 = {
+        abi = "64";
       };
-      none = {
-        execFormat = unknown;
-        families = { };
+      muslabi64 = {
+        abi = "64";
       };
-      openbsd = {
-        execFormat = elf;
-        families = { inherit bsd; };
+
+      # NOTE: abi=n32 requires a 64-bit MIPS chip!  That is not a typo.
+      # It is basically the 64-bit abi with 32-bit pointers.  Details:
+      # https://www.linux-mips.org/pub/linux/mips/doc/ABI/MIPS-N32-ABI-Handbook.pdf
+      gnuabin32 = {
+        abi = "n32";
       };
-      solaris = {
-        execFormat = elf;
-        families = { };
+      muslabin32 = {
+        abi = "n32";
       };
-      wasi = {
-        execFormat = wasm;
-        families = { };
+
+      gnuabielfv2 = {
+        abi = "elfv2";
       };
-      redox = {
-        execFormat = elf;
-        families = { };
+      gnuabielfv1 = {
+        abi = "elfv1";
       };
-      windows = {
-        execFormat = pe;
-        families = { };
+
+      musleabi = {
+        float = "soft";
       };
-      ghcjs = {
-        execFormat = unknown;
-        families = { };
+      musleabihf = {
+        float = "hard";
       };
-      genode = {
-        execFormat = elf;
-        families = { };
+      musl = { };
+
+      uclibceabi = {
+        float = "soft";
       };
-      mmixware = {
-        execFormat = unknown;
-        families = { };
+      uclibceabihf = {
+        float = "hard";
       };
-    }
-    // {
-      # aliases
-      # 'darwin' is the kernel for all of them. We choose macOS by default.
-      darwin = kernels.macos;
-      watchos = kernels.ios;
-      tvos = kernels.ios;
-      win32 = kernels.windows;
-    };
-
-  ################################################################################
+      uclibc = { };
 
-  types.openAbi = mkOptionType {
-    name = "abi";
-    description = "binary interface for compiled code and syscalls";
-    merge = mergeOneOption;
-  };
+      # LLVM libc
+      llvm = { };
 
-  types.abi = enum (attrValues abis);
-
-  abis = setTypes types.openAbi {
-    cygnus = { };
-    msvc = { };
-
-    # Note: eabi is specific to ARM and PowerPC.
-    # On PowerPC, this corresponds to PPCEABI.
-    # On ARM, this corresponds to ARMEABI.
-    eabi = {
-      float = "soft";
-    };
-    eabihf = {
-      float = "hard";
+      unknown = { };
     };
 
-    # Other architectures should use ELF in embedded situations.
-    elf = { };
-
-    androideabi = { };
-    android = {
-      assertions = [
-        {
-          assertion = platform: !platform.isAarch32;
-          message = ''
-            The "android" ABI is not for 32-bit ARM. Use "androideabi" instead.
-          '';
-        }
-      ];
-    };
+    ################################################################################
 
-    gnueabi = {
-      float = "soft";
-    };
-    gnueabihf = {
-      float = "hard";
-    };
-    gnu = {
-      assertions = [
-        {
-          assertion = platform: !platform.isAarch32;
-          message = ''
-            The "gnu" ABI is ambiguous on 32-bit ARM. Use "gnueabi" or "gnueabihf" instead.
-          '';
-        }
+    types.parsedPlatform = mkOptionType {
+      name = "system";
+      description = "fully parsed representation of llvm- or nix-style platform tuple";
+      merge = mergeOneOption;
+      check =
         {
-          assertion = platform: !(platform.isPower64 && platform.isBigEndian);
-          message = ''
-            The "gnu" ABI is ambiguous on big-endian 64-bit PowerPC. Use "gnuabielfv2" or "gnuabielfv1" instead.
-          '';
-        }
-      ];
-    };
-    gnuabi64 = {
-      abi = "64";
-    };
-    muslabi64 = {
-      abi = "64";
+          cpu,
+          vendor,
+          kernel,
+          abi,
+        }:
+        self.types.cpuType.check cpu
+        && self.types.vendor.check vendor
+        && self.types.kernel.check kernel
+        && self.types.abi.check abi;
     };
 
-    # NOTE: abi=n32 requires a 64-bit MIPS chip!  That is not a typo.
-    # It is basically the 64-bit abi with 32-bit pointers.  Details:
-    # https://www.linux-mips.org/pub/linux/mips/doc/ABI/MIPS-N32-ABI-Handbook.pdf
-    gnuabin32 = {
-      abi = "n32";
-    };
-    muslabin32 = {
-      abi = "n32";
-    };
+    isSystem = isType "system";
 
-    gnuabielfv2 = {
-      abi = "elfv2";
-    };
-    gnuabielfv1 = {
-      abi = "elfv1";
-    };
+    mkSystem =
+      components:
+      assert self.types.parsedPlatform.check components;
+      setType "system" components;
 
-    musleabi = {
-      float = "soft";
-    };
-    musleabihf = {
-      float = "hard";
-    };
-    musl = { };
+    mkSkeletonFromList =
+      l:
+      {
+        "1" =
+          if elemAt l 0 == "avr" then
+            {
+              cpu = elemAt l 0;
+              kernel = "none";
+              abi = "unknown";
+            }
+          else
+            throw "system string '${lib.concatStringsSep "-" l}' with 1 component is ambiguous";
+        "2" = # We only do 2-part hacks for things Nix already supports
+          if elemAt l 1 == "cygwin" then
+            {
+              cpu = elemAt l 0;
+              kernel = "windows";
+              abi = "cygnus";
+            }
+          # MSVC ought to be the default ABI so this case isn't needed. But then it
+          # becomes difficult to handle the gnu* variants for Aarch32 correctly for
+          # minGW. So it's easier to make gnu* the default for the MinGW, but
+          # hack-in MSVC for the non-MinGW case right here.
+          else if elemAt l 1 == "windows" then
+            {
+              cpu = elemAt l 0;
+              kernel = "windows";
+              abi = "msvc";
+            }
+          else if (elemAt l 1) == "elf" then
+            {
+              cpu = elemAt l 0;
+              vendor = "unknown";
+              kernel = "none";
+              abi = elemAt l 1;
+            }
+          else
+            {
+              cpu = elemAt l 0;
+              kernel = elemAt l 1;
+            };
+        "3" =
+          # cpu-kernel-environment
+          if
+            elemAt l 1 == "linux"
+            || elem (elemAt l 2) [
+              "eabi"
+              "eabihf"
+              "elf"
+              "gnu"
+            ]
+          then
+            {
+              cpu = elemAt l 0;
+              kernel = elemAt l 1;
+              abi = elemAt l 2;
+              vendor = "unknown";
+            }
+          # cpu-vendor-os
+          else if
+            elemAt l 1 == "apple"
+            || elem (elemAt l 2) [
+              "redox"
+              "mmixware"
+              "ghcjs"
+              "mingw32"
+            ]
+            || hasPrefix "freebsd" (elemAt l 2)
+            || hasPrefix "netbsd" (elemAt l 2)
+            || hasPrefix "openbsd" (elemAt l 2)
+            || hasPrefix "genode" (elemAt l 2)
+            || hasPrefix "wasm32" (elemAt l 0)
+          then
+            {
+              cpu = elemAt l 0;
+              vendor = elemAt l 1;
+              kernel =
+                if elemAt l 2 == "mingw32" then
+                  "windows" # autotools breaks on -gnu for window
+                else
+                  elemAt l 2;
+            }
+          else
+            throw "system string '${lib.concatStringsSep "-" l}' with 3 components is ambiguous";
+        "4" = {
+          cpu = elemAt l 0;
+          vendor = elemAt l 1;
+          kernel = elemAt l 2;
+          abi = elemAt l 3;
+        };
+      }
+      .${toString (length l)}
+      or (throw "system string '${lib.concatStringsSep "-" l}' has invalid number of hyphen-separated components");
+
+    # This should revert the job done by config.guess from the gcc compiler.
+    mkSystemFromSkeleton =
+      {
+        cpu,
+        # Optional, but fallback too complex for here.
+        # Inferred below instead.
+        vendor ?
+          assert false;
+          null,
+        kernel,
+        # Also inferred below
+        abi ?
+          assert false;
+          null,
+      }@args:
+      let
+        getCpu = name: cpuTypes.${name} or (throw "Unknown CPU type: ${name}");
+        getVendor = name: vendors.${name} or (throw "Unknown vendor: ${name}");
+        getKernel = name: kernels.${name} or (throw "Unknown kernel: ${name}");
+        getAbi = name: abis.${name} or (throw "Unknown ABI: ${name}");
+
+        parsed = {
+          cpu = getCpu args.cpu;
+          vendor =
+            if args ? vendor then
+              getVendor args.vendor
+            else if isDarwin parsed then
+              vendors.apple
+            else if isWindows parsed then
+              vendors.pc
+            else
+              vendors.unknown;
+          kernel =
+            if hasPrefix "darwin" args.kernel then
+              getKernel "darwin"
+            else if hasPrefix "netbsd" args.kernel then
+              getKernel "netbsd"
+            else
+              getKernel (removeAbiSuffix args.kernel);
+          abi =
+            if args ? abi then
+              getAbi args.abi
+            else if isLinux parsed || isWindows parsed then
+              if isAarch32 parsed then
+                if versionAtLeast (parsed.cpu.version or "0") "6" then abis.gnueabihf else abis.gnueabi
+              # Default ppc64 BE to ELFv2
+              else if isPower64 parsed && isBigEndian parsed then
+                abis.gnuabielfv2
+              else
+                abis.gnu
+            else
+              abis.unknown;
+        };
 
-    uclibceabi = {
-      float = "soft";
-    };
-    uclibceabihf = {
-      float = "hard";
-    };
-    uclibc = { };
+      in
+      mkSystem parsed;
 
-    # LLVM libc
-    llvm = { };
+    mkSystemFromString = s: mkSystemFromSkeleton (mkSkeletonFromList (splitString "-" s));
 
-    unknown = { };
-  };
+    kernelName = kernel: kernel.name + toString (kernel.version or "");
 
-  ################################################################################
+    darwinArch = cpu: if cpu.name == "aarch64" then "arm64" else cpu.name;
 
-  types.parsedPlatform = mkOptionType {
-    name = "system";
-    description = "fully parsed representation of llvm- or nix-style platform tuple";
-    merge = mergeOneOption;
-    check =
+    doubleFromSystem =
       {
         cpu,
-        vendor,
         kernel,
         abi,
+        ...
       }:
-      types.cpuType.check cpu
-      && types.vendor.check vendor
-      && types.kernel.check kernel
-      && types.abi.check abi;
-  };
-
-  isSystem = isType "system";
-
-  mkSystem =
-    components:
-    assert types.parsedPlatform.check components;
-    setType "system" components;
-
-  mkSkeletonFromList =
-    l:
-    {
-      "1" =
-        if elemAt l 0 == "avr" then
-          {
-            cpu = elemAt l 0;
-            kernel = "none";
-            abi = "unknown";
-          }
-        else
-          throw "system string '${lib.concatStringsSep "-" l}' with 1 component is ambiguous";
-      "2" = # We only do 2-part hacks for things Nix already supports
-        if elemAt l 1 == "cygwin" then
-          {
-            cpu = elemAt l 0;
-            kernel = "windows";
-            abi = "cygnus";
-          }
-        # MSVC ought to be the default ABI so this case isn't needed. But then it
-        # becomes difficult to handle the gnu* variants for Aarch32 correctly for
-        # minGW. So it's easier to make gnu* the default for the MinGW, but
-        # hack-in MSVC for the non-MinGW case right here.
-        else if elemAt l 1 == "windows" then
-          {
-            cpu = elemAt l 0;
-            kernel = "windows";
-            abi = "msvc";
-          }
-        else if (elemAt l 1) == "elf" then
-          {
-            cpu = elemAt l 0;
-            vendor = "unknown";
-            kernel = "none";
-            abi = elemAt l 1;
-          }
-        else
-          {
-            cpu = elemAt l 0;
-            kernel = elemAt l 1;
-          };
-      "3" =
-        # cpu-kernel-environment
-        if
-          elemAt l 1 == "linux"
-          || elem (elemAt l 2) [
-            "eabi"
-            "eabihf"
-            "elf"
-            "gnu"
-          ]
-        then
-          {
-            cpu = elemAt l 0;
-            kernel = elemAt l 1;
-            abi = elemAt l 2;
-            vendor = "unknown";
-          }
-        # cpu-vendor-os
-        else if
-          elemAt l 1 == "apple"
-          || elem (elemAt l 2) [
-            "redox"
-            "mmixware"
-            "ghcjs"
-            "mingw32"
-          ]
-          || hasPrefix "freebsd" (elemAt l 2)
-          || hasPrefix "netbsd" (elemAt l 2)
-          || hasPrefix "openbsd" (elemAt l 2)
-          || hasPrefix "genode" (elemAt l 2)
-          || hasPrefix "wasm32" (elemAt l 0)
-        then
-          {
-            cpu = elemAt l 0;
-            vendor = elemAt l 1;
-            kernel =
-              if elemAt l 2 == "mingw32" then
-                "windows" # autotools breaks on -gnu for window
-              else
-                elemAt l 2;
-          }
-        else
-          throw "system string '${lib.concatStringsSep "-" l}' with 3 components is ambiguous";
-      "4" = {
-        cpu = elemAt l 0;
-        vendor = elemAt l 1;
-        kernel = elemAt l 2;
-        abi = elemAt l 3;
-      };
-    }
-    .${toString (length l)}
-    or (throw "system string '${lib.concatStringsSep "-" l}' has invalid number of hyphen-separated components");
-
-  # This should revert the job done by config.guess from the gcc compiler.
-  mkSystemFromSkeleton =
-    {
-      cpu,
-      # Optional, but fallback too complex for here.
-      # Inferred below instead.
-      vendor ?
-        assert false;
-        null,
-      kernel,
-      # Also inferred below
-      abi ?
-        assert false;
-        null,
-    }@args:
-    let
-      getCpu = name: cpuTypes.${name} or (throw "Unknown CPU type: ${name}");
-      getVendor = name: vendors.${name} or (throw "Unknown vendor: ${name}");
-      getKernel = name: kernels.${name} or (throw "Unknown kernel: ${name}");
-      getAbi = name: abis.${name} or (throw "Unknown ABI: ${name}");
-
-      parsed = {
-        cpu = getCpu args.cpu;
-        vendor =
-          if args ? vendor then
-            getVendor args.vendor
-          else if isDarwin parsed then
-            vendors.apple
-          else if isWindows parsed then
-            vendors.pc
-          else
-            vendors.unknown;
-        kernel =
-          if hasPrefix "darwin" args.kernel then
-            getKernel "darwin"
-          else if hasPrefix "netbsd" args.kernel then
-            getKernel "netbsd"
-          else
-            getKernel (removeAbiSuffix args.kernel);
-        abi =
-          if args ? abi then
-            getAbi args.abi
-          else if isLinux parsed || isWindows parsed then
-            if isAarch32 parsed then
-              if versionAtLeast (parsed.cpu.version or "0") "6" then abis.gnueabihf else abis.gnueabi
-            # Default ppc64 BE to ELFv2
-            else if isPower64 parsed && isBigEndian parsed then
-              abis.gnuabielfv2
-            else
-              abis.gnu
-          else
-            abis.unknown;
-      };
-
-    in
-    mkSystem parsed;
-
-  mkSystemFromString = s: mkSystemFromSkeleton (mkSkeletonFromList (splitString "-" s));
-
-  kernelName = kernel: kernel.name + toString (kernel.version or "");
-
-  darwinArch = cpu: if cpu.name == "aarch64" then "arm64" else cpu.name;
-
-  doubleFromSystem =
-    {
-      cpu,
-      kernel,
-      abi,
-      ...
-    }:
-    if abi == abis.cygnus then
-      "${cpu.name}-cygwin"
-    else if kernel.families ? darwin then
-      "${cpu.name}-darwin"
-    else
-      "${cpu.name}-${kernelName kernel}";
-
-  tripleFromSystem =
-    {
-      cpu,
-      vendor,
-      kernel,
-      abi,
-      ...
-    }@sys:
-    assert isSystem sys;
-    let
-      optExecFormat = optionalString (
-        kernel.name == "netbsd" && gnuNetBSDDefaultExecFormat cpu != kernel.execFormat
-      ) kernel.execFormat.name;
-      optAbi = optionalString (abi != abis.unknown) "-${abi.name}";
-      cpuName = if kernel.families ? darwin then darwinArch cpu else cpu.name;
-    in
-    "${cpuName}-${vendor.name}-${kernelName kernel}${optExecFormat}${optAbi}";
-
-  ################################################################################
-
-}
+      if abi == abis.cygnus then
+        "${cpu.name}-cygwin"
+      else if kernel.families ? darwin then
+        "${cpu.name}-darwin"
+      else
+        "${cpu.name}-${kernelName kernel}";
+
+    tripleFromSystem =
+      {
+        cpu,
+        vendor,
+        kernel,
+        abi,
+        ...
+      }@sys:
+      assert isSystem sys;
+      let
+        optExecFormat = optionalString (
+          kernel.name == "netbsd" && gnuNetBSDDefaultExecFormat cpu != kernel.execFormat
+        ) kernel.execFormat.name;
+        optAbi = optionalString (abi != abis.unknown) "-${abi.name}";
+        cpuName = if kernel.families ? darwin then darwinArch cpu else cpu.name;
+      in
+      "${cpuName}-${vendor.name}-${kernelName kernel}${optExecFormat}${optAbi}";
+
+    ################################################################################
+  }
+)
