From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] pkgs/top-level: refactor mkPkgs
Date: Sat, 08 Feb 2025 12:24:44 +0000
Message-ID: <380342.patch.9ebbec34574e@nixpkgs.nixlore.dev>
In-Reply-To: <380342@nixpkgs.nixlore.dev>
References: <380342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380342/commits/9ebbec34574ebc9be9feb15d6152f2e51c413939
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sharing a first piece of common code between all package sets makes it
easier to maintain and less likely to introduce a new package set
without this.
---
 pkgs/top-level/stage.nix | 360 ++++++++++++++++++---------------------
 1 file changed, 168 insertions(+), 192 deletions(-)

diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 5844cbb1b1d9..750d8a9631fd 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -213,214 +213,190 @@ let
 
   # Convenience attributes for instantitating package sets. Each of
   # these will instantiate a new version of allPackages.
-  otherPackageSets = self: super: {
-    # This maps each entry in lib.systems.examples to its own package
-    # set. Each of these will contain all packages cross compiled for
-    # that target system. For instance, pkgsCross.raspberryPi.hello,
-    # will refer to the "hello" package built for the ARM6-based
-    # Raspberry Pi.
-    pkgsCross = lib.mapAttrs (n: crossSystem: nixpkgsFun { inherit crossSystem; }) lib.systems.examples;
-
-    pkgsLLVM = nixpkgsFun {
-      overlays = [
-        (self': super': {
-          pkgsLLVM = super';
-        })
-      ] ++ overlays;
-      # Bootstrap a cross stdenv using the LLVM toolchain.
-      # This is currently not possible when compiling natively,
-      # so we don't need to check hostPlatform != buildPlatform.
-      crossSystem = stdenv.hostPlatform // {
-        useLLVM = true;
-        linker = "lld";
+  otherPackageSets =
+    let
+      mkPkgs =
+        name: nixpkgsArgs:
+        nixpkgsFun (
+          nixpkgsArgs
+          // {
+            overlays =
+              [
+                (self': super': {
+                  "${name}" = super';
+                })
+              ]
+              ++ nixpkgsArgs.overlays or [ ]
+              ++ overlays;
+          }
+        );
+    in
+    self: super: {
+      # This maps each entry in lib.systems.examples to its own package
+      # set. Each of these will contain all packages cross compiled for
+      # that target system. For instance, pkgsCross.raspberryPi.hello,
+      # will refer to the "hello" package built for the ARM6-based
+      # Raspberry Pi.
+      pkgsCross = lib.mapAttrs (n: crossSystem: nixpkgsFun { inherit crossSystem; }) lib.systems.examples;
+
+      pkgsLLVM = mkPkgs "pkgsLLVM" {
+        # Bootstrap a cross stdenv using the LLVM toolchain.
+        # This is currently not possible when compiling natively,
+        # so we don't need to check hostPlatform != buildPlatform.
+        crossSystem = stdenv.hostPlatform // {
+          useLLVM = true;
+          linker = "lld";
+        };
       };
-    };
 
-    pkgsLLVMLibc = nixpkgsFun {
-      overlays = [
-        (self': super': {
-          pkgsLLVMLibc = super';
-        })
-      ] ++ overlays;
-      # Bootstrap a cross stdenv using LLVM libc.
-      # This is currently not possible when compiling natively,
-      # so we don't need to check hostPlatform != buildPlatform.
-      crossSystem = stdenv.hostPlatform // {
-        config = lib.systems.parse.tripleFromSystem (makeLLVMParsedPlatform stdenv.hostPlatform.parsed);
-        libc = "llvm";
+      pkgsLLVMLibc = mkPkgs "pkgsLLVMLibc" {
+        # Bootstrap a cross stdenv using LLVM libc.
+        # This is currently not possible when compiling natively,
+        # so we don't need to check hostPlatform != buildPlatform.
+        crossSystem = stdenv.hostPlatform // {
+          config = lib.systems.parse.tripleFromSystem (makeLLVMParsedPlatform stdenv.hostPlatform.parsed);
+          libc = "llvm";
+        };
       };
-    };
 
-    pkgsArocc = nixpkgsFun {
-      overlays = [
-        (self': super': {
-          pkgsArocc = super';
-        })
-      ] ++ overlays;
-      # Bootstrap a cross stdenv using the Aro C compiler.
-      # This is currently not possible when compiling natively,
-      # so we don't need to check hostPlatform != buildPlatform.
-      crossSystem = stdenv.hostPlatform // {
-        useArocc = true;
-        linker = "lld";
+      pkgsArocc = mkPkgs "pkgsArocc" {
+        # Bootstrap a cross stdenv using the Aro C compiler.
+        # This is currently not possible when compiling natively,
+        # so we don't need to check hostPlatform != buildPlatform.
+        crossSystem = stdenv.hostPlatform // {
+          useArocc = true;
+          linker = "lld";
+        };
       };
-    };
 
-    pkgsZig = nixpkgsFun {
-      overlays = [
-        (self': super': {
-          pkgsZig = super';
-        })
-      ] ++ overlays;
-      # Bootstrap a cross stdenv using the Zig toolchain.
-      # This is currently not possible when compiling natively,
-      # so we don't need to check hostPlatform != buildPlatform.
-      crossSystem = stdenv.hostPlatform // {
-        useZig = true;
-        linker = "lld";
+      pkgsZig = mkPkgs "pkgsZig" {
+        # Bootstrap a cross stdenv using the Zig toolchain.
+        # This is currently not possible when compiling natively,
+        # so we don't need to check hostPlatform != buildPlatform.
+        crossSystem = stdenv.hostPlatform // {
+          useZig = true;
+          linker = "lld";
+        };
       };
-    };
 
-    # All packages built with the Musl libc. This will override the
-    # default GNU libc on Linux systems. Non-Linux systems are not
-    # supported. 32-bit is also not supported.
-    pkgsMusl =
-      if stdenv.hostPlatform.isLinux && stdenv.buildPlatform.is64bit then
-        nixpkgsFun {
-          overlays = [
-            (self': super': {
-              pkgsMusl = super';
-            })
-          ] ++ overlays;
-          ${if stdenv.hostPlatform == stdenv.buildPlatform then "localSystem" else "crossSystem"} = {
-            config = lib.systems.parse.tripleFromSystem (makeMuslParsedPlatform stdenv.hostPlatform.parsed);
-          };
-        }
-      else
-        throw "Musl libc only supports 64-bit Linux systems.";
-
-    # All packages built for i686 Linux.
-    # Used by wine, firefox with debugging version of Flash, ...
-    pkgsi686Linux =
-      if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86 then
-        nixpkgsFun {
-          overlays = [
-            (self': super': {
-              pkgsi686Linux = super';
-            })
-          ] ++ overlays;
-          ${if stdenv.hostPlatform == stdenv.buildPlatform then "localSystem" else "crossSystem"} = {
-            config = lib.systems.parse.tripleFromSystem (
-              stdenv.hostPlatform.parsed
-              // {
-                cpu = lib.systems.parse.cpuTypes.i686;
-              }
-            );
+      # All packages built with the Musl libc. This will override the
+      # default GNU libc on Linux systems. Non-Linux systems are not
+      # supported. 32-bit is also not supported.
+      pkgsMusl =
+        if stdenv.hostPlatform.isLinux && stdenv.buildPlatform.is64bit then
+          mkPkgs "pkgsMusl" {
+            ${if stdenv.hostPlatform == stdenv.buildPlatform then "localSystem" else "crossSystem"} = {
+              config = lib.systems.parse.tripleFromSystem (makeMuslParsedPlatform stdenv.hostPlatform.parsed);
+            };
+          }
+        else
+          throw "Musl libc only supports 64-bit Linux systems.";
+
+      # All packages built for i686 Linux.
+      # Used by wine, firefox with debugging version of Flash, ...
+      pkgsi686Linux =
+        if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86 then
+          mkPkgs "pkgsi686Linux" {
+            ${if stdenv.hostPlatform == stdenv.buildPlatform then "localSystem" else "crossSystem"} = {
+              config = lib.systems.parse.tripleFromSystem (
+                stdenv.hostPlatform.parsed
+                // {
+                  cpu = lib.systems.parse.cpuTypes.i686;
+                }
+              );
+            };
+          }
+        else
+          throw "i686 Linux package set can only be used with the x86 family.";
+
+      # x86_64-darwin packages for aarch64-darwin users to use with Rosetta for incompatible packages
+      pkgsx86_64Darwin =
+        if stdenv.hostPlatform.isDarwin then
+          mkPkgs "pkgsx86_64Darwin" {
+            localSystem = {
+              config = lib.systems.parse.tripleFromSystem (
+                stdenv.hostPlatform.parsed
+                // {
+                  cpu = lib.systems.parse.cpuTypes.x86_64;
+                }
+              );
+            };
+          }
+        else
+          throw "x86_64 Darwin package set can only be used on Darwin systems.";
+
+      # If already linux: the same package set unaltered
+      # Otherwise, return a natively built linux package set for the current cpu architecture string.
+      pkgsLinux =
+        if stdenv.hostPlatform.isLinux then
+          self
+        else
+          mkPkgs "pkgsLinux" {
+            localSystem = lib.systems.elaborate "${stdenv.hostPlatform.parsed.cpu.name}-linux";
           };
-        }
-      else
-        throw "i686 Linux package set can only be used with the x86 family.";
-
-    # x86_64-darwin packages for aarch64-darwin users to use with Rosetta for incompatible packages
-    pkgsx86_64Darwin =
-      if stdenv.hostPlatform.isDarwin then
-        nixpkgsFun {
-          overlays = [
-            (self': super': {
-              pkgsx86_64Darwin = super';
-            })
-          ] ++ overlays;
-          localSystem = {
-            config = lib.systems.parse.tripleFromSystem (
+
+      # Fully static packages.
+      # Currently uses Musl on Linux (couldn’t get static glibc to work).
+      pkgsStatic = mkPkgs "pkgsStatic" {
+        crossSystem = {
+          isStatic = true;
+          config = lib.systems.parse.tripleFromSystem (
+            if stdenv.hostPlatform.isLinux then
+              makeMuslParsedPlatform stdenv.hostPlatform.parsed
+            else
               stdenv.hostPlatform.parsed
-              // {
-                cpu = lib.systems.parse.cpuTypes.x86_64;
-              }
-            );
-          };
-        }
-      else
-        throw "x86_64 Darwin package set can only be used on Darwin systems.";
-
-    # If already linux: the same package set unaltered
-    # Otherwise, return a natively built linux package set for the current cpu architecture string.
-    # (ABI and other details will be set to the default for the cpu/os pair)
-    pkgsLinux =
-      if stdenv.hostPlatform.isLinux then
-        self
-      else
-        nixpkgsFun {
-          localSystem = lib.systems.elaborate "${stdenv.hostPlatform.parsed.cpu.name}-linux";
+          );
+          gcc =
+            lib.optionalAttrs (stdenv.hostPlatform.system == "powerpc64-linux") { abi = "elfv2"; }
+            // stdenv.hostPlatform.gcc or { };
         };
+      };
 
-    # Fully static packages.
-    # Currently uses Musl on Linux (couldn’t get static glibc to work).
-    pkgsStatic = nixpkgsFun ({
-      overlays = [
-        (self': super': {
-          pkgsStatic = super';
-        })
-      ] ++ overlays;
-      crossSystem = {
-        isStatic = true;
-        config = lib.systems.parse.tripleFromSystem (
-          if stdenv.hostPlatform.isLinux then
-            makeMuslParsedPlatform stdenv.hostPlatform.parsed
-          else
-            stdenv.hostPlatform.parsed
-        );
-        gcc =
-          lib.optionalAttrs (stdenv.hostPlatform.system == "powerpc64-linux") { abi = "elfv2"; }
-          // stdenv.hostPlatform.gcc or { };
+      pkgsExtraHardening = mkPkgs "pkgsExtraHardening" {
+        overlays = [
+          (
+            self': super':
+            {
+              stdenv = super'.withDefaultHardeningFlags (
+                super'.stdenv.cc.defaultHardeningFlags
+                ++ [
+                  "shadowstack"
+                  "pacret"
+                  "trivialautovarinit"
+                ]
+              ) super'.stdenv;
+              glibc = super'.glibc.override rec {
+                enableCET = if self'.stdenv.hostPlatform.isx86_64 then "permissive" else false;
+                enableCETRuntimeDefault = enableCET != false;
+              };
+            }
+            // lib.optionalAttrs (with super'.stdenv.hostPlatform; isx86_64 && isLinux) {
+              # causes shadowstack disablement
+              pcre = super'.pcre.override { enableJit = false; };
+              pcre-cpp = super'.pcre-cpp.override { enableJit = false; };
+              pcre16 = super'.pcre16.override { enableJit = false; };
+            }
+          )
+        ];
       };
-    });
 
-    pkgsExtraHardening = nixpkgsFun {
-      overlays = [
-        (
-          self': super':
-          {
-            pkgsExtraHardening = super';
-            stdenv = super'.withDefaultHardeningFlags (
-              super'.stdenv.cc.defaultHardeningFlags
-              ++ [
-                "shadowstack"
-                "pacret"
-                "trivialautovarinit"
-              ]
-            ) super'.stdenv;
-            glibc = super'.glibc.override rec {
-              enableCET = if self'.stdenv.hostPlatform.isx86_64 then "permissive" else false;
-              enableCETRuntimeDefault = enableCET != false;
-            };
-          }
-          // lib.optionalAttrs (with super'.stdenv.hostPlatform; isx86_64 && isLinux) {
-            # causes shadowstack disablement
-            pcre = super'.pcre.override { enableJit = false; };
-            pcre-cpp = super'.pcre-cpp.override { enableJit = false; };
-            pcre16 = super'.pcre16.override { enableJit = false; };
-          }
-        )
-      ] ++ overlays;
+      # Extend the package set with zero or more overlays. This preserves
+      # preexisting overlays. Prefer to initialize with the right overlays
+      # in one go when calling Nixpkgs, for performance and simplicity.
+      appendOverlays =
+        extraOverlays:
+        if extraOverlays == [ ] then self else nixpkgsFun { overlays = args.overlays ++ extraOverlays; };
+
+      # NOTE: each call to extend causes a full nixpkgs rebuild, adding ~130MB
+      #       of allocations. DO NOT USE THIS IN NIXPKGS.
+      #
+      # Extend the package set with a single overlay. This preserves
+      # preexisting overlays. Prefer to initialize with the right overlays
+      # in one go when calling Nixpkgs, for performance and simplicity.
+      # Prefer appendOverlays if used repeatedly.
+      extend = f: self.appendOverlays [ f ];
     };
 
-    # Extend the package set with zero or more overlays. This preserves
-    # preexisting overlays. Prefer to initialize with the right overlays
-    # in one go when calling Nixpkgs, for performance and simplicity.
-    appendOverlays =
-      extraOverlays:
-      if extraOverlays == [ ] then self else nixpkgsFun { overlays = args.overlays ++ extraOverlays; };
-
-    # NOTE: each call to extend causes a full nixpkgs rebuild, adding ~130MB
-    #       of allocations. DO NOT USE THIS IN NIXPKGS.
-    #
-    # Extend the package set with a single overlay. This preserves
-    # preexisting overlays. Prefer to initialize with the right overlays
-    # in one go when calling Nixpkgs, for performance and simplicity.
-    # Prefer appendOverlays if used repeatedly.
-    extend = f: self.appendOverlays [ f ];
-  };
-
   # The complete chain of package set builders, applied from top to bottom.
   # stdenvOverlays must be last as it brings package forward from the
   # previous bootstrapping phases which have already been overlayed.
