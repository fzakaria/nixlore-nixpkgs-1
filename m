From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lib/systems: elaborate Go toolchain environment
Date: Mon, 03 Mar 2025 06:49:22 +0000
Message-ID: <386611.patch.8ed1acb9a18a@nixpkgs.nixlore.dev>
In-Reply-To: <386611@nixpkgs.nixlore.dev>
References: <386611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386611/commits/8ed1acb9a18af252016efe09c4ba1eb9f8532a43
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change adds `go` attribute and argument for the elaborate function,
and therefore to the {local,cross}System arguments of Nixpkgs.

This is similar to `rust` attribute and allows specifying parameters for
Go builds, though this would be implemented in subsequent commits.
For example:

  import <nixpkgs> {
    crossSystem = {
      system = "wasm64-wasi";
      go.GOWASM = "satconv,signext";
    };
  }
---
 lib/systems/default.nix | 215 +++++++++++++++++++++++++++++++++++++++
 lib/tests/systems.nix   | 217 ++++++++++++++++++++++++++++++++++++++++
 2 files changed, 432 insertions(+)

diff --git a/lib/systems/default.nix b/lib/systems/default.nix
index ec0106a13dac..7ad2bee32e36 100644
--- a/lib/systems/default.nix
+++ b/lib/systems/default.nix
@@ -3,9 +3,11 @@
 let
   inherit (lib)
     any
+    concatStringsSep
     filterAttrs
     foldl
     hasInfix
+    hasPrefix
     isAttrs
     isFunction
     isList
@@ -15,7 +17,10 @@ let
     optionalString
     removeSuffix
     replaceStrings
+    splitString
     toUpper
+    versionAtLeast
+    versionOlder
     ;
 
   inherit (lib.strings) toJSON;
@@ -421,6 +426,216 @@ let
           isNoStdTarget =
             any (t: hasInfix t final.rust.rustcTarget) ["-none" "nvptx" "switch" "-uefi"];
         };
+
+        go = args.go or { } // {
+          # https://pkg.go.dev/internal/platform#OSArch
+          osArch = final.go.env.GOOS + "/" + final.go.env.GOARCH;
+
+          # https://pkg.go.dev/internal/platform#CgoSupported
+          #
+          # List Go platforms that do not support Cgo:
+          #   go tool dist list -json | jq '[.[] | select(.CgoSupported | not) | .GOOS + "/" + .GOARCH | {(.): false}] | add' |
+          #     nix eval --arg-from-stdin json --expr '{ json }: { nix = builtins.fromJSON json; }' nix | nixfmt
+          #
+          # Note that Cgo uses {CC,CXX,AR,FC,PKG_CONFIG} environment variables
+          # set by cc-wrapper (a.k.a. stdenv.cc) and pkgconf setup hooks.
+          cgoSupported =
+            args.go.cgoSupported or (
+              {
+                "js/wasm" = false;
+                "linux/ppc64" = false;
+                "openbsd/ppc64" = false;
+                "plan9/386" = false;
+                "plan9/amd64" = false;
+                "plan9/arm" = false;
+                "wasip1/wasm" = false;
+              }
+              .${final.go.osArch} or true
+            );
+
+          # https://pkg.go.dev/internal/platform#RaceDetectorSupported
+          raceDetectorSupported =
+            args.go.raceDetectorSupported or (
+              {
+                "linux/amd64" = true;
+                "linux/ppc64le" = true;
+                "linux/arm64" = true;
+                "linux/s390x" = true;
+                "darwin/amd64" = true;
+                "darwin/arm64" = true;
+                "freebsd/amd64" = true;
+                "netbsd/amd64" = true;
+                "windows/amd64" = true;
+              }
+              .${final.go.osArch} or false
+            );
+
+          # Fill default values for Go build environment, unless already set in
+          # args.go.env. See `go help environment` for documentation.
+          # https://pkg.go.dev/cmd/go#hdr-Environment_variables
+          env =
+            let
+              softfloat = final.gcc.float or (final.parsed.abi.float or "hard") == "soft";
+              gccArch = final.gcc.arch or "";
+            in
+            {
+              GOOS =
+                if final.isAndroid then
+                  "android"
+                else if final.isiOS then
+                  "ios"
+                else if final.isWasi then
+                  "wasip1"
+                else if final.isWasm then
+                  "js"
+                else
+                  final.parsed.kernel.name;
+              GOARCH =
+                if final.isx86_32 then
+                  "386"
+                else if final.isx86_64 then
+                  "amd64"
+                else if final.isAarch32 then
+                  "arm"
+                else if final.isAarch64 then
+                  "arm64"
+                else if final.isLoongArch64 then
+                  "loong64"
+                else if final.isMips then
+                  "mips" + optionalString final.is64bit "64" + optionalString final.isLittleEndian "le"
+                else if final.isPower64 then
+                  "ppc64" + optionalString final.isLittleEndian "le"
+                # Go does not support 32-bit WASM. See https://go.dev/issue/63131
+                else if final.isWasm && final.is64bit then
+                  "wasm"
+                else
+                  final.parsed.cpu.name;
+              CGO_ENABLED = if final.go.cgoSupported then "1" else "0";
+            }
+            // optionalAttrs final.isAarch32 {
+              GOARM =
+                let
+                  cpuVersion = final.parsed.cpu.version or "";
+                  version =
+                    if
+                      builtins.elem cpuVersion [
+                        "5"
+                        "6"
+                        "7"
+                      ]
+                    then
+                      cpuVersion
+                    else
+                      "7";
+                  float = if softfloat then "softfloat" else "hardfloat";
+                in
+                version + "," + float;
+            }
+            // optionalAttrs final.isAarch64 {
+              GOARM64 =
+                # Convert gccArch to GOARM64 value.
+                # E.g. armv8.3-a+crypto+sha2+aes+crc+fp16+lse+simd+ras+rdm+rcpc
+                # => v8.3,crypto,lse
+                # https://gcc.gnu.org/onlinedocs/gcc/ARM-Options.html#index-march-2
+                let
+                  splitGccArch = splitString "+" gccArch;
+                  gccArchName = builtins.head splitGccArch;
+                  gccArchExtensions = builtins.tail splitGccArch;
+
+                  versionMatches = builtins.match "armv([0-9]+(\\.[0-9]+)?).*" gccArchName;
+                  matchedVersion = builtins.elemAt versionMatches 0;
+                  matchedMinor = builtins.elemAt versionMatches 1;
+                  paddedVersion = matchedVersion + optionalString (matchedMinor == null) ".0";
+                  version =
+                    if
+                      versionMatches != null
+                      && (
+                        versionAtLeast paddedVersion "8.0" && versionOlder paddedVersion "8.10"
+                        || versionAtLeast paddedVersion "9.0" && versionOlder paddedVersion "9.6"
+                      )
+                    then
+                      "v" + paddedVersion
+                    else
+                      "v8.0";
+
+                  # ‘+no…’ disables dependent extensions; assume that all
+                  # extensions are disabled in this case.
+                  extensions = builtins.attrNames (
+                    optionalAttrs (!any (hasPrefix "no") gccArchExtensions) (
+                      builtins.intersectAttrs
+                        (builtins.listToAttrs (
+                          map (name: {
+                            inherit name;
+                            value = true;
+                          }) gccArchExtensions
+                        ))
+                        {
+                          lse = true;
+                          crypto = true;
+                        }
+                    )
+                  );
+                in
+                concatStringsSep "," ([ version ] ++ extensions);
+            }
+            // optionalAttrs final.isx86_32 {
+              GO386 = if softfloat then "softfloat" else "sse2";
+            }
+            // optionalAttrs final.isx86_64 {
+              GOAMD64 =
+                # https://gcc.gnu.org/onlinedocs/gcc/x86-Options.html#index-march-15
+                {
+                  x86-64-v2 = "v2";
+                  x86-64-v3 = "v3";
+                  x86-64-v4 = "v4";
+                }
+                .${gccArch} or "v1";
+            }
+            // optionalAttrs final.isMips32 {
+              GOMIPS = if softfloat then "softfloat" else "hardfloat";
+            }
+            // optionalAttrs final.isMips64 {
+              GOMIPS64 = if softfloat then "softfloat" else "hardfloat";
+            }
+            // optionalAttrs final.isPower64 {
+              GOPPC64 =
+                # https://gcc.gnu.org/onlinedocs/gcc/RS_002f6000-and-PowerPC-Options.html#index-mcpu-10
+                let
+                  gccCpu = final.gcc.cpu or "";
+                in
+                if
+                  builtins.elem gccCpu [
+                    "power8"
+                    "power9"
+                    "power10"
+                  ]
+                then
+                  gccCpu
+                else
+                  "power8";
+            }
+            // optionalAttrs final.isRiscV64 {
+              # Note that currently GCC doesn’t support RISC-V profiles in -march.
+              # https://gcc.gnu.org/pipermail/gcc-patches/2024-December/670667.html
+              # https://github.com/riscv-non-isa/riscv-toolchain-conventions/pull/36
+              #
+              # LLVM does though: https://llvm.org/docs/RISCVUsage.html#profiles
+              GORISCV64 =
+                if
+                  builtins.elem gccArch [
+                    "rva20u64"
+                    "rva22u64"
+                  ]
+                then
+                  gccArch
+                else
+                  "rva20u64";
+            }
+            // optionalAttrs final.isWasm {
+              GOWASM = ""; # satconv, signext
+            }
+            // args.go.env or { };
+        };
       };
   in assert final.useAndroidPrebuilt -> final.isAndroid;
      assert foldl
diff --git a/lib/tests/systems.nix b/lib/tests/systems.nix
index 9097f03965aa..02a54437389a 100644
--- a/lib/tests/systems.nix
+++ b/lib/tests/systems.nix
@@ -90,6 +90,223 @@ lib.runTests (
     expr = (lib.systems.elaborate { system = "i686-linux"; parsed = (lib.systems.elaborate "x86_64-linux").parsed; }).parsed.cpu.arch;
     expected = "i686";
   };
+
+  test_elaborate_go_osArch = {
+    expr =
+      (lib.systems.elaborate {
+        system = "aarch64-linux";
+      }).go.osArch;
+    expected = "linux/arm64";
+  };
+  test_elaborate_cgo_supported = {
+    expr =
+      (lib.systems.elaborate {
+        system = "aarch64-linux";
+      }).go.cgoSupported;
+    expected = true;
+  };
+  test_elaborate_cgo_unsupported = {
+    expr =
+      (lib.systems.elaborate {
+        system = "wasm64-wasi";
+      }).go.cgoSupported;
+    expected = false;
+  };
+  test_elaborate_go_raceDetectorSupported = {
+    expr =
+      (lib.systems.elaborate {
+        system = "aarch64-linux";
+      }).go.raceDetectorSupported;
+    expected = true;
+  };
+  test_elaborate_go_raceDetectorUnsupported = {
+    expr =
+      (lib.systems.elaborate {
+        system = "armv6l-linux";
+      }).go.raceDetectorSupported;
+    expected = false;
+  };
+  test_elaborate_go386_hardfloat = {
+    expr =
+      (lib.systems.elaborate {
+        config = "i686-unknown-linux-gnu";
+      }).go.env.GO386;
+    expected = "sse2";
+  };
+  test_elaborate_go386_softfloat = {
+    expr =
+      (lib.systems.elaborate {
+        config = "i686-unknown-linux-gnueabi";
+      }).go.env.GO386;
+    expected = "softfloat";
+  };
+  test_elaborate_goarm_from_cpu_version = {
+    expr =
+      (lib.systems.elaborate {
+        system = "armv6l-linux";
+      }).go.env.GOARM;
+    expected = "6,hardfloat";
+  };
+  test_elaborate_goarm_from_cpu_version_softfloat = {
+    expr =
+      (lib.systems.elaborate {
+        config = "armv6l-unknown-linux-gnueabi";
+      }).go.env.GOARM;
+    expected = "6,softfloat";
+  };
+  test_elaborate_goarm_from_cpu_version_hardfloat = {
+    expr =
+      (lib.systems.elaborate {
+        config = "armv6l-unknown-linux-gnueabihf";
+      }).go.env.GOARM;
+    expected = "6,hardfloat";
+  };
+  test_elaborate_goarm64_from_gcc_arch_with_version = {
+    expr =
+      (lib.systems.elaborate {
+        system = "aarch64-linux";
+        gcc.arch = "armv8.3-a";
+      }).go.env.GOARM64;
+    expected = "v8.3";
+  };
+  test_elaborate_goarm64_from_gcc_arch_armv8 = {
+    expr =
+      (lib.systems.elaborate {
+        system = "aarch64-linux";
+        gcc.arch = "armv8-a";
+      }).go.env.GOARM64;
+    expected = "v8.0";
+  };
+  test_elaborate_goarm64_from_gcc_arch_armv9 = {
+    expr =
+      (lib.systems.elaborate {
+        system = "aarch64-linux";
+        gcc.arch = "armv9-a";
+      }).go.env.GOARM64;
+    expected = "v9.0";
+  };
+  test_elaborate_goarm64_from_gcc_arch_with_one_extension = {
+    expr =
+      (lib.systems.elaborate {
+        system = "aarch64-linux";
+        gcc.arch = "armv8-a+crypto";
+      }).go.env.GOARM64;
+    expected = "v8.0,crypto";
+  };
+  test_elaborate_goarm64_from_gcc_arch_with_version_and_extensions = {
+    expr =
+      (lib.systems.elaborate {
+        system = "aarch64-linux";
+        gcc.arch = "armv8.3-a+lse+unknown-filtered+crypto";
+      }).go.env.GOARM64;
+    expected = "v8.3,crypto,lse";
+  };
+  test_elaborate_goarm64_from_gcc_arch_disabled_extensions = {
+    expr =
+      (lib.systems.elaborate {
+        system = "aarch64-linux";
+        gcc.arch = "armv8.3-a+noext+lse+crypto";
+      }).go.env.GOARM64;
+    expected = "v8.3";
+  };
+  test_elaborate_goarm64_from_gcc_arch_invalid_version = {
+    expr =
+      (lib.systems.elaborate {
+        system = "aarch64-linux";
+        gcc.arch = "armv99.99-x";
+      }).go.env.GOARM64;
+    expected = "v8.0";
+  };
+  test_elaborate_goarm64 = {
+    expr =
+      (lib.systems.elaborate {
+        system = "aarch64-linux";
+      }).go.env.GOARM64;
+    expected = "v8.0";
+  };
+  test_elaborate_goamd64 = {
+    expr =
+      (lib.systems.elaborate {
+        system = "x86_64-linux";
+      }).go.env.GOAMD64;
+    expected = "v1";
+  };
+  test_elaborate_goamd64_from_gcc_arch_unknown = {
+    expr =
+      (lib.systems.elaborate {
+        system = "x86_64-linux";
+        gcc.arch = "znver5";
+      }).go.env.GOAMD64;
+    expected = "v1";
+  };
+  test_elaborate_goamd64_from_gcc_arch_level = {
+    expr =
+      (lib.systems.elaborate {
+        system = "x86_64-linux";
+        gcc.arch = "x86-64-v3";
+      }).go.env.GOAMD64;
+    expected = "v3";
+  };
+  test_elaborate_gorisv64 = {
+    expr =
+      (lib.systems.elaborate {
+        system = "riscv64-linux";
+      }).go.env.GORISCV64;
+    expected = "rva20u64";
+  };
+  test_elaborate_gorisv64_from_gcc_arch = {
+    expr =
+      (lib.systems.elaborate {
+        system = "riscv64-linux";
+        gcc.arch = "rva22u64";
+      }).go.env.GORISCV64;
+    expected = "rva22u64";
+  };
+  test_elaborate_gorisv64_from_gcc_arch_invalid = {
+    expr =
+      (lib.systems.elaborate {
+        system = "riscv64-linux";
+        gcc.arch = "rva22";
+      }).go.env.GORISCV64;
+    expected = "rva20u64";
+  };
+  test_elaborate_goppc64 = {
+    expr =
+      (lib.systems.elaborate {
+        config = "powerpc64le-unknown-linux-gnu";
+      }).go.env.GOPPC64;
+    expected = "power8";
+  };
+  test_elaborate_goppc64_from_gcc_cpu = {
+    expr =
+      (lib.systems.elaborate {
+        config = "powerpc64le-unknown-linux-gnu";
+        gcc.cpu = "power10";
+      }).go.env.GOPPC64;
+    expected = "power10";
+  };
+  test_elaborate_gowasm = {
+    expr =
+      (lib.systems.elaborate {
+        system = "wasm64-wasi";
+      }).go.env.GOWASM;
+    expected = "";
+  };
+  test_elaborate_gowasm_from_user = {
+    expr =
+      (lib.systems.elaborate {
+        system = "wasm64-wasi";
+        go.env.GOWASM = "satconv,signext";
+      }).go.env.GOWASM;
+    expected = "satconv,signext";
+  };
+  test_elaborate_goos_wasip1 = {
+    expr =
+      (lib.systems.elaborate {
+        system = "wasm64-wasi";
+      }).go.env.GOOS;
+    expected = "wasip1";
+  };
 }
 
 # Generate test cases to assert that a change in any non-function attribute makes a platform unequal
