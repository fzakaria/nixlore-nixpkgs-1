From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] darwin.stdenv: rework for the new SDK
Date: Thu, 10 Oct 2024 22:38:04 +0000
Message-ID: <347814.patch.76a5ef680e01@nixpkgs.nixlore.dev>
In-Reply-To: <347814@nixpkgs.nixlore.dev>
References: <347814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347814/commits/76a5ef680e010ef1ce0ebea2e2fadacf401acefc
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While it would be nice if this could be split, there are too many
changes as part of the cleanup and improvements, including:

- Refactoring all propagated packages into functions that can be used to
  ensure that packages are propagated only at the expected stages;
- Using a sanity-checking merge function to ensure that packages are
  only propagated by one of the above functions;
- Reducing the number of Python builds during the bootstrap to one;
- Removing the extra sysctl stage;
- Using the LLVM bootstrap to build LLVM, clang, libc++, etc;
- Propagating llvmPackages_<version> in the final stdenv, so that
  packages needing that version specifically don’t have to rebuild it;
- Bootstrapping with the new Darwin SDK; and
- Reducing the overall number of paths build during a bootstrap by ~33%.
---
 pkgs/stdenv/darwin/default.nix | 2474 ++++++++------------------------
 1 file changed, 637 insertions(+), 1837 deletions(-)

diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 588e3b03d92b..1a9c77d73e72 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -28,7 +28,14 @@ assert crossSystem == localSystem;
 let
   inherit (localSystem) system;
 
-  useAppleSDKLibs = lib.versionAtLeast localSystem.darwinSdkVersion "11";
+  sdkMajorVersion =
+    let
+      inherit (localSystem) darwinSdkVersion;
+    in
+    if lib.versionOlder darwinSdkVersion "11" then
+      lib.versions.majorMinor darwinSdkVersion
+    else
+      lib.versions.major darwinSdkVersion;
 
   commonImpureHostDeps = [
     "/bin/sh"
@@ -41,11 +48,13 @@ let
   isBuiltByNixpkgsCompiler = pkg: isFromNixpkgs pkg && isFromNixpkgs pkg.stdenv.cc.cc;
   isBuiltByBootstrapFilesCompiler = pkg: isFromNixpkgs pkg && isFromBootstrapFiles pkg.stdenv.cc.cc;
 
+  # Dependencies in dependency sets should be mutually exclusive.
+  mergeDisjointAttrs = lib.foldl' lib.attrsets.unionOfDisjoint { };
+
   commonPreHook = ''
     export NIX_ENFORCE_NO_NATIVE=''${NIX_ENFORCE_NO_NATIVE-1}
     export NIX_ENFORCE_PURITY=''${NIX_ENFORCE_PURITY-1}
     export NIX_IGNORE_LD_THROUGH_GCC=1
-    unset SDKROOT
   '';
 
   bootstrapTools =
@@ -92,7 +101,7 @@ let
         if prevStage.llvmPackages.clang-unwrapped == null then
           null
         else
-          lib.makeOverridable (import ../../build-support/cc-wrapper) {
+          prevStage.wrapCCWith {
             name = "${name}-clang-wrapper";
 
             nativeTools = false;
@@ -106,7 +115,7 @@ let
 
             extraBuildCommands =
               let
-                inherit (prevStage.llvmPackages) clang-unwrapped compiler-rt release_version;
+                inherit (prevStage.llvmPackages) clang-unwrapped compiler-rt;
               in
               ''
                 function clangResourceRootIncludePath() {
@@ -130,7 +139,7 @@ let
             bintools = prevStage.darwin.binutils;
 
             isClang = true;
-            libc = prevStage.darwin.Libsystem;
+            libc = prevStage.darwin.libSystem;
             inherit (prevStage.llvmPackages) libcxx;
 
             inherit lib;
@@ -151,8 +160,8 @@ let
 
         inherit config;
 
-        extraBuildInputs = [ prevStage.darwin.CF ];
-        extraNativeBuildInputs = extraNativeBuildInputs ++ [ prevStage.darwin.apple_sdk.sdkRoot ];
+        extraBuildInputs = [ prevStage.apple-sdk ];
+        inherit extraNativeBuildInputs;
 
         preHook =
           lib.optionalString (!isBuiltByNixpkgsCompiler bash) ''
@@ -204,6 +213,132 @@ let
       inherit config overlays;
       stdenv = thisStdenv;
     };
+
+  # Dependencies - these are packages that are rebuilt together in groups. Defining them here ensures they are
+  # asserted and overlayed together. It also removes a lot of clutter from the stage definitions.
+  #
+  # When multiple dependency sets share a dependency, it should be put in the one that will be (re)built first.
+  # That makes sure everything else will share the same dependency in the final stdenv.
+
+  allDeps =
+    checkFn: sets:
+    let
+      sets' = mergeDisjointAttrs sets;
+      result = lib.all checkFn (lib.attrValues sets');
+      resultDetails = lib.mapAttrs (_: checkFn) sets';
+    in
+    lib.traceIf (!result) (lib.deepSeq resultDetails resultDetails) result;
+
+  # These packages are built in stage 1 then never built again. They must not be included in the final overlay
+  # or as dependencies to packages that are in the final overlay. They are mostly tools used as native build inputs.
+  # Any libraries in the list must only be used as dependencies of packages in this list.
+  stage1Packages = prevStage: {
+    inherit (prevStage)
+      atf
+      autoconf
+      automake
+      bison
+      brotli
+      cmake
+      cpio
+      cyrus_sasl
+      ed
+      expat
+      flex
+      gettext
+      groff
+      jq
+      kyua
+      libedit
+      libtool
+      m4
+      meson
+      ninja
+      openldap
+      openssh
+      patchutils
+      pbzx
+      perl
+      pkg-config
+      python3
+      python3Minimal
+      scons
+      serf
+      sqlite
+      subversion
+      texinfo
+      unzip
+      which
+      ;
+  };
+
+  # These packages include both the core bintools (other than LLVM) packages as well as their dependencies.
+  bintoolsPackages = prevStage: {
+    inherit (prevStage)
+      cctools
+      ld64
+      bzip2
+      coreutils
+      gmp
+      gnugrep
+      libtapi
+      openssl
+      pcre2
+      xar
+      xz
+      ;
+  };
+
+  darwinPackages = prevStage: { inherit (prevStage.darwin) locale sigtool; };
+  darwinPackagesNoCC = prevStage: {
+    inherit (prevStage.darwin) binutils binutils-unwrapped libSystem;
+  };
+
+  # These packages are not allowed to be used in the Darwin bootstrap
+  disallowedPackages = prevStage: { inherit (prevStage) binutils-unwrapped curl; };
+
+  # LLVM tools packages are staged separately (xclang, stage3) from LLVM libs (xclang).
+  llvmLibrariesPackages = prevStage: { inherit (prevStage.llvmPackages) compiler-rt libcxx; };
+  llvmLibrariesDeps = _: { };
+
+  llvmToolsPackages = prevStage: {
+    inherit (prevStage.llvmPackages)
+      clang-unwrapped
+      libclang
+      libllvm
+      lld
+      llvm
+      ;
+  };
+
+  llvmToolsDeps = prevStage: { inherit (prevStage) libffi; };
+
+  # SDK packages include propagated packages and source release packages built during the bootstrap.
+  sdkPackages = prevStage: {
+    inherit (prevStage)
+      bash
+      libpng
+      libxml2
+      libxo
+      ncurses
+      openbsm
+      openpam
+      xcbuild
+      zlib
+      ;
+  };
+  sdkDarwinPackages = prevStage: {
+    inherit (prevStage.darwin)
+      Csu
+      adv_cmds
+      libiconv
+      libresolv
+      libsbuf
+      system_cmds
+      ;
+  };
+  sdkPackagesNoCC = prevStage: { inherit (prevStage) apple-sdk; };
+
 in
 assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
 [
@@ -212,8 +347,10 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
     {
       __raw = true;
 
-      cctools = true;
-      ld64 = true;
+      apple-sdk = null;
+
+      cctools = null;
+      ld64 = null;
 
       coreutils = null;
       gnugrep = null;
@@ -221,22 +358,20 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
       pbzx = null;
       cpio = null;
 
+      jq = null;
+
       darwin = {
-        apple_sdk.sdkRoot = null;
         binutils = null;
         binutils-unwrapped = null;
-        print-reexports = null;
-        rewrite-tbd = null;
+        libSystem = null;
         sigtool = null;
-        CF = null;
-        Libsystem = null;
       };
 
       llvmPackages = {
         clang-unwrapped = null;
-        libllvm = null;
-        libcxx = null;
         compiler-rt = null;
+        libcxx = null;
+        libllvm = null;
       };
     }
   )
@@ -267,90 +402,12 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
         gnugrep = bootstrapTools;
         pbzx = bootstrapTools;
 
-        cctools = super.stdenv.mkDerivation {
-          pname = "bootstrap-stage0-cctools";
-          version = "boot";
+        jq = null;
 
-          buildCommand = ''
-            declare -a cctools=(
-              ar
-              bitcode_strip
-              check_dylib
-              checksyms
-              cmpdylib
-              codesign_allocate
-              ctf_insert
-              depinfo
-              diagtest
-              gas
-              gprof
-              install_name_tool
-              libtool
-              lipo
-              mtoc
-              mtor
-              nm
-              nmedit
-              otool
-              pagestuff
-              ranlib
-              redo_prebinding
-              seg_addr_table
-              seg_hack
-              segedit
-              size
-              strings
-              strip
-              vtool
-            )
-
-            mkdir -p "$out/bin"
-            for tool in "''${cctools[@]}"; do
-              toolsrc="${bootstrapTools}/bin/$tool"
-              if [ -e "$toolsrc" ]; then
-                ln -s "$toolsrc" "$out/bin"
-              fi
-            done
-
-            # Copy only the required headers to avoid accidentally linking headers that belong to other packages,
-            # which can cause problems when building Libsystem in the source-based SDK.
-            declare -a machohdrs=(
-              arch.h
-              fat.h
-              fixup-chains.h
-              getsect.h
-              ldsyms.h
-              loader.h
-              nlist.h
-              ranlib.h
-              reloc.h
-              stab.h
-              swap.h
-              arm
-              arm64
-              hppa
-              i386
-              i860
-              m68k
-              m88k
-              ppc
-              sparc
-              x86_64
-            )
-
-            mkdir -p "$out/include/mach-o"
-            for header in "''${machohdrs[@]}"; do
-              machosrc="${bootstrapTools}/include-Libsystem/mach-o/$header"
-              if [ -e "$machosrc" ]; then
-                cp -r "$machosrc" "$out/include/mach-o/$header"
-              fi
-            done
-          '';
-
-          passthru = {
-            isFromBootstrapFiles = true;
-            targetPrefix = "";
-          };
+        cctools = bootstrapTools // {
+          libtool = bootstrapTools;
+          targetPrefix = "";
+          version = "boot";
         };
 
         ld64 = bootstrapTools // {
@@ -359,12 +416,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
         };
 
         darwin = super.darwin.overrideScope (
-          selfDarwin: superDarwin:
-          {
-            # Prevent CF from being propagated to the initial stdenv. Packages that require it
-            # will have to manually add it to their build inputs.
-            CF = null;
-
+          selfDarwin: superDarwin: {
             binutils = super.wrapBintoolsWith {
               name = "bootstrap-stage0-binutils-wrapper";
 
@@ -372,7 +424,7 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
               nativeLibc = false;
 
               expand-response-params = "";
-              libc = selfDarwin.Libsystem;
+              libc = selfDarwin.libSystem;
 
               inherit lib;
               inherit (self) stdenvNoCC coreutils gnugrep;
@@ -398,13 +450,13 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
             };
 
             binutils-unwrapped =
-              (superDarwin.binutils-unwrapped.overrideAttrs (old: {
-                version = "boot";
-                passthru = (old.passthru or { }) // {
-                  isFromBootstrapFiles = true;
-                };
-              })).override
-                { enableManpages = false; };
+              (superDarwin.binutils-unwrapped.override { enableManpages = false; }).overrideAttrs
+                (old: {
+                  version = "boot";
+                  passthru = (old.passthru or { }) // {
+                    isFromBootstrapFiles = true;
+                  };
+                });
 
             locale = self.stdenv.mkDerivation {
               name = "bootstrap-stage0-locale";
@@ -413,38 +465,8 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
               '';
             };
 
-            print-reexports = bootstrapTools;
-
-            rewrite-tbd = bootstrapTools;
-
             sigtool = bootstrapTools;
           }
-          // lib.optionalAttrs (!useAppleSDKLibs) {
-            Libsystem = self.stdenv.mkDerivation {
-              name = "bootstrap-stage0-Libsystem";
-              buildCommand = ''
-                mkdir -p $out
-
-                cp -r ${selfDarwin.darwin-stubs}/usr/lib $out/lib
-                chmod -R +w $out/lib
-                substituteInPlace $out/lib/libSystem.B.tbd --replace /usr/lib/system $out/lib/system
-
-                ln -s libSystem.B.tbd $out/lib/libSystem.tbd
-
-                for name in c dbm dl info m mx poll proc pthread rpcsvc util gcc_s.10.4 gcc_s.10.5; do
-                  ln -s libSystem.tbd $out/lib/lib$name.tbd
-                done
-
-                ln -s ${bootstrapTools}/lib/*.o $out/lib
-
-                ln -s ${bootstrapTools}/lib/libresolv.9.dylib $out/lib
-                ln -s libresolv.9.dylib $out/lib/libresolv.dylib
-
-                ln -s ${bootstrapTools}/include-Libsystem $out/include
-              '';
-              passthru.isFromBootstrapFiles = true;
-            };
-          }
         );
 
         llvmPackages =
@@ -498,10 +520,27 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
                     '';
                     passthru.isFromBootstrapFiles = true;
                   };
+                  lld = self.stdenv.mkDerivation {
+                    name = "bootstrap-stage0-lld";
+                    buildCommand = "";
+                    passthru = {
+                      isLLVM = true;
+                      isFromBootstrapFiles = true;
+                    };
+                  };
                 }
               );
               libraries = super.llvmPackages.libraries.extend (
                 _: _: {
+                  compiler-rt = self.stdenv.mkDerivation {
+                    name = "bootstrap-stage0-compiler-rt";
+                    buildCommand = ''
+                      mkdir -p $out/lib $out/share
+                      ln -s ${bootstrapTools}/lib/libclang_rt* $out/lib
+                      ln -s ${bootstrapTools}/lib/darwin       $out/lib
+                    '';
+                    passthru.isFromBootstrapFiles = true;
+                  };
                   libcxx = self.stdenv.mkDerivation {
                     name = "bootstrap-stage0-libcxx";
                     buildCommand = ''
@@ -514,15 +553,6 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
                       isFromBootstrapFiles = true;
                     };
                   };
-                  compiler-rt = self.stdenv.mkDerivation {
-                    name = "bootstrap-stage0-compiler-rt";
-                    buildCommand = ''
-                      mkdir -p $out/lib $out/share
-                      ln -s ${bootstrapTools}/lib/libclang_rt* $out/lib
-                      ln -s ${bootstrapTools}/lib/darwin       $out/lib
-                    '';
-                    passthru.isFromBootstrapFiles = true;
-                  };
                 }
               );
             in
@@ -542,119 +572,105 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
   (
     prevStage:
     # previous stage0 stdenv:
-    assert lib.all isFromBootstrapFiles (
-      with prevStage;
-      [
-        bash
-        cctools
-        coreutils
-        cpio
-        gnugrep
-        ld64
-      ]
-      ++ lib.optionals useAppleSDKLibs [ pbzx ]
-    );
-
-    assert lib.all isFromBootstrapFiles (
-      with prevStage.darwin;
-      [
-        binutils-unwrapped
-        print-reexports
-        rewrite-tbd
-        sigtool
-      ]
-    );
-
-    assert (!useAppleSDKLibs) -> lib.all isFromBootstrapFiles (with prevStage.darwin; [ Libsystem ]);
-    assert useAppleSDKLibs -> lib.all isFromNixpkgs (with prevStage.darwin; [ Libsystem ]);
-    assert lib.all isFromNixpkgs (
-      with prevStage.darwin;
-      [
-        dyld
-        launchd
-        xnu
-      ]
-    );
-    assert (with prevStage.darwin; (!useAppleSDKLibs) -> CF == null);
-
-    assert lib.all isFromBootstrapFiles (
-      with prevStage.llvmPackages;
-      [
-        clang-unwrapped
-        libclang
-        libllvm
-        llvm
-        compiler-rt
-        libcxx
-      ]
-    );
-
-    stageFun prevStage {
-      name = "bootstrap-stage1";
-
-      overrides = self: super: {
+    assert allDeps isFromBootstrapFiles [
+      (llvmToolsPackages prevStage)
+      (llvmLibrariesPackages prevStage)
+      {
         inherit (prevStage)
-          ccWrapperStdenv
+          bash
           cctools
           coreutils
+          cpio
           gnugrep
           ld64
+          pbzx
           ;
+        inherit (prevStage.darwin) binutils-unwrapped sigtool;
+      }
+    ];
+
+    assert allDeps isFromNixpkgs [
+      (sdkPackagesNoCC prevStage)
+      { inherit (prevStage.darwin) binutils libSystem; }
+    ];
+
+    stageFun prevStage {
+      name = "bootstrap-stage1";
+
+      overrides = self: super: {
+        inherit (prevStage) ccWrapperStdenv cctools ld64;
 
         binutils-unwrapped = builtins.throw "nothing in the Darwin bootstrap should depend on GNU binutils";
         curl = builtins.throw "nothing in the Darwin bootstrap can depend on curl";
 
         # Use this stage’s CF to build CMake. It’s required but can’t be included in the stdenv.
         cmake = self.cmakeMinimal;
-        cmakeMinimal = super.cmakeMinimal.overrideAttrs (old: {
-          buildInputs = old.buildInputs ++ [ self.darwin.CF ];
-        });
+
+        # Use libiconvReal with gettext to break an infinite recursion.
+        gettext = super.gettext.override { libiconv = super.libiconvReal; };
 
         # Disable tests because they use dejagnu, which fails to run.
         libffi = super.libffi.override { doCheck = false; };
 
-        # Use libconvReal to break an infinite recursion. It will be dropped in the next stage.
-        libiconv = super.libiconvReal;
-
         # Avoid pulling in a full python and its extra dependencies for the llvm/clang builds.
         libxml2 = super.libxml2.override { pythonSupport = false; };
 
+        # Avoid pulling in openldap just to run Meson’s tests.
+        meson = super.meson.overrideAttrs { doInstallCheck = false; };
         ninja = super.ninja.override { buildDocs = false; };
 
-        # Use this stage’s CF to build Python. It’s required, but it can’t be included in the stdenv.
-        python3 = self.python3Minimal;
-        python3Minimal =
-          (super.python3Minimal.override { self = self.python3Minimal; }).overrideAttrs
-            (old: {
-              buildInputs = old.buildInputs or [ ] ++ [ self.darwin.CF ];
-            });
+        # pkg-config builds glib, which checks for `arpa/nameser.h` and fails to build if it can’t find it.
+        # libresolv is normally propagated by the SDK, but propagation is disabled early in the bootstrap.
+        # Trying to add libresolv as a dependency causes an infinite recursion. Use pkgconf instead.
+        pkg-config =
+          (super.pkg-config.override {
+            pkg-config = self.libpkgconf.override {
+              removeReferencesTo = self.removeReferencesTo.override {
+                # Avoid an infinite recursion by using the previous stage‘s sigtool.
+                signingUtils = prevStage.darwin.signingUtils.override { inherit (prevStage.darwin) sigtool; };
+              };
+            };
+            baseBinName = "pkgconf";
+          }).overrideAttrs
+            # Passthru the wrapped pkgconf’s stdenv to make the bootstrap assertions happy.
+            (
+              old: {
+                passthru = old.passthru or { } // {
+                  inherit (self) stdenv;
+                };
+              }
+            );
+
+        # Use a full Python for the bootstrap. This allows Meson to be built in stage 1 and makes it easier to build
+        # packages that have Python dependencies.
+        python3 = self.python3-bootstrap;
+        python3-bootstrap = super.python3.override {
+          self = self.python3-bootstrap;
+          pythonAttr = "python3-bootstrap";
+          enableLTO = false;
+        };
 
-        scons = super.scons.override { python3Packages = self.python3Minimal.pkgs; };
+        scons = super.scons.override { python3Packages = self.python3.pkgs; };
 
         darwin = super.darwin.overrideScope (
           selfDarwin: superDarwin: {
-            apple_sdk = superDarwin.apple_sdk // {
-              inherit (prevStage.darwin.apple_sdk) sdkRoot;
-            };
-
-            # Use this stage’s CF to build configd. It’s required, but it can’t be included in the stdenv.
-            configd = superDarwin.configd.overrideAttrs (old: {
-              buildInputs = old.buildInputs or [ ] ++ [ self.darwin.CF ];
-            });
-
             signingUtils = prevStage.darwin.signingUtils.override { inherit (selfDarwin) sigtool; };
 
             postLinkSignHook = prevStage.darwin.postLinkSignHook.override { inherit (selfDarwin) sigtool; };
 
-            # Rewrap binutils with the real Libsystem
+            adv_cmds = superDarwin.adv_cmds.override {
+              # Break an infinite recursion between CMake and libtapi. CMake requires adv_cmds.ps, and adv_cmds
+              # requires a newer SDK that requires libtapi to build, which requires CMake.
+              inherit (prevStage) apple-sdk_11;
+            };
+
+            # Rewrap binutils with the real libSystem
             binutils = superDarwin.binutils.override {
               inherit (self) coreutils;
               bintools = selfDarwin.binutils-unwrapped;
-              libc = selfDarwin.Libsystem;
-              # TODO(@sternenseemann): can this be removed?
-              runtimeShell = "${bootstrapTools}/bin/bash";
+              libc = selfDarwin.libSystem;
 
-              # Bootstrap tools cctools needs the hook to make sure things are signed properly.
+              # Bootstrap tools cctools needs the hook and wrappers to make sure things are signed properly.
               # This can be dropped once the bootstrap tools cctools has been updated to 1010.6.
               extraBuildCommands = ''
                 echo 'source ${selfDarwin.postLinkSignHook}' >> $out/nix-support/post-link-hook
@@ -680,296 +696,11 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
         );
 
         llvmPackages =
-          super.llvmPackages
-          // (
-            let
-              tools = super.llvmPackages.tools.extend (
-                _: _: {
-                  inherit (prevStage.llvmPackages)
-                    clang-unwrapped
-                    libclang
-                    libllvm
-                    llvm
-                    ;
-                }
-              );
-              libraries = super.llvmPackages.libraries.extend (
-                _: _: { inherit (prevStage.llvmPackages) compiler-rt libcxx; }
-              );
-            in
-            {
-              inherit tools libraries;
-              inherit (prevStage.llvmPackages) release_version;
-            }
-            // tools
-            // libraries
-          );
-      };
-
-      extraNativeBuildInputs = lib.optionals localSystem.isAarch64 [
-        prevStage.updateAutotoolsGnuConfigScriptsHook
-        prevStage.gnu-config
-      ];
-
-      extraPreHook = ''
-        stripDebugFlags="-S" # llvm-strip does not support "-p" for Mach-O
-      '';
-    }
-  )
-
-  # Build sysctl for use by LLVM’s check phase. It must be built separately to avoid an infinite recursion.
-  (
-    prevStage:
-    # previous stage1 stdenv:
-    assert lib.all isFromBootstrapFiles (
-      with prevStage;
-      [
-        cctools
-        coreutils
-        gnugrep
-        ld64
-      ]
-    );
-
-    assert lib.all isBuiltByBootstrapFilesCompiler (
-      with prevStage;
-      [
-        autoconf
-        automake
-        bash
-        bison
-        brotli
-        cmake
-        cpio
-        cyrus_sasl
-        db
-        ed
-        expat
-        flex
-        gettext
-        gmp
-        groff
-        icu
-        libedit
-        libffi
-        libiconv
-        libidn2
-        libkrb5
-        libssh2
-        libtool
-        libunistring
-        libxml2
-        m4
-        ncurses
-        nghttp2
-        ninja
-        openldap
-        openssh
-        openssl
-        patchutils
-        pbzx
-        perl
-        pkg-config.pkg-config
-        python3
-        python3Minimal
-        scons
-        serf
-        sqlite
-        subversion
-        texinfo
-        unzip
-        which
-        xz
-        zlib
-        zstd
-      ]
-    );
-
-    assert lib.all isBuiltByBootstrapFilesCompiler (
-      with prevStage.darwin;
-      [
-        locale
-        print-reexports
-        rewrite-tbd
-        sigtool
-      ]
-    );
-
-    assert
-      (!useAppleSDKLibs)
-      -> lib.all isBuiltByBootstrapFilesCompiler (
-        with prevStage.darwin;
-        [
-          Libsystem
-          configd
-        ]
-      );
-    assert (!useAppleSDKLibs) -> lib.all isFromNixpkgs (with prevStage.darwin; [ CF ]);
-    assert
-      useAppleSDKLibs
-      -> lib.all isFromNixpkgs (
-        with prevStage.darwin;
-        [
-          CF
-          Libsystem
-          libobjc
-        ]
-      );
-    assert lib.all isFromNixpkgs (
-      with prevStage.darwin;
-      [
-        binutils-unwrapped
-        dyld
-        launchd
-        xnu
-      ]
-    );
-
-    assert lib.all isFromBootstrapFiles (
-      with prevStage.llvmPackages;
-      [
-        clang-unwrapped
-        libclang
-        libllvm
-        llvm
-        compiler-rt
-        libcxx
-      ]
-    );
-
-    assert lib.getVersion prevStage.stdenv.cc.bintools.bintools == "boot";
-
-    stageFun prevStage {
-      name = "bootstrap-stage1-sysctl";
-
-      overrides = self: super: {
-        inherit (prevStage)
-          ccWrapperStdenv
-          autoconf
-          automake
-          bash
-          binutils-unwrapped
-          bison
-          brotli
-          cctools
-          cmake
-          cmakeMinimal
-          coreutils
-          cpio
-          curl
-          cyrus_sasl
-          db
-          ed
-          expat
-          flex
-          gettext
-          gmp
-          gnugrep
-          groff
-          icu
-          ld64
-          libedit
-          libffi
-          libidn2
-          libkrb5
-          libssh2
-          libtool
-          libunistring
-          libxml2
-          m4
-          ncurses
-          nghttp2
-          ninja
-          openldap
-          openssh
-          openssl
-          patchutils
-          pbzx
-          perl
-          pkg-config
-          python3Minimal
-          scons
-          sed
-          serf
-          sharutils
-          sqlite
-          subversion
-          texinfo
-          unzip
-          which
-          xz
-          zlib
-          zstd
-          ;
-
-        # Avoid pulling in openldap just to run Meson’s tests.
-        meson = super.meson.overrideAttrs { doInstallCheck = false; };
-
-        # The bootstrap Python needs its own `pythonAttr` to make sure the override works properly.
-        python3 = self.python3-bootstrap;
-        python3-bootstrap = super.python3.override {
-          self = self.python3-bootstrap;
-          pythonAttr = "python3-bootstrap";
-          enableLTO = false;
-        };
-
-        darwin = super.darwin.overrideScope (
-          _: superDarwin: {
-            inherit (prevStage.darwin)
-              CF
-              sdkRoot
-              Libsystem
-              binutils
-              binutils-unwrapped
-              configd
-              darwin-stubs
-              dtrace
-              dyld
-              launchd
-              libclosure
-              libdispatch
-              libobjc
-              locale
-              objc4
-              postLinkSignHook
-              print-reexports
-              rewrite-tbd
-              signingUtils
-              sigtool
-              ;
-
-            apple_sdk = superDarwin.apple_sdk // {
-              inherit (prevStage.darwin.apple_sdk) sdkRoot;
-            };
-          }
-        );
-
-        llvmPackages =
-          super.llvmPackages
-          // (
-            let
-              tools = super.llvmPackages.tools.extend (
-                _: _: {
-                  inherit (prevStage.llvmPackages)
-                    clang-unwrapped
-                    libclang
-                    libllvm
-                    llvm
-                    ;
-                  clang = prevStage.stdenv.cc;
-                }
-              );
-              libraries = super.llvmPackages.libraries.extend (
-                _: _: { inherit (prevStage.llvmPackages) compiler-rt libcxx; }
-              );
-            in
-            {
-              inherit tools libraries;
-              inherit (prevStage.llvmPackages) release_version;
-            }
-            // tools
-            // libraries
-          );
+          let
+            tools = super.llvmPackages.tools.extend (_: _: llvmToolsPackages prevStage);
+            libraries = super.llvmPackages.libraries.extend (_: _: llvmLibrariesPackages prevStage);
+          in
+          super.llvmPackages // { inherit tools libraries; } // tools // libraries;
       };
 
       extraNativeBuildInputs = lib.optionals localSystem.isAarch64 [
@@ -984,275 +715,62 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
   )
 
   # First rebuild of LLVM. While this LLVM is linked to a bunch of junk from the bootstrap tools,
-  # the libc++ and libc++abi it produces are not. The compiler will be rebuilt in a later stage,
-  # but those libraries will be used in the final stdenv.
-  #
-  # Rebuild coreutils and gnugrep to avoid unwanted references to the bootstrap tools on `PATH`.
-  #
-  # The first build of cctools is deferred until this stage because it depends on LLVM headers
-  # that are not included in the bootstrap tools tarball.
+  # the compiler-rt, libc++, and libc++abi it produces are not. The compiler will be
+  # rebuilt in a later stage, but those libraries will be used in the final stdenv.
   (
     prevStage:
-    # previous stage-sysctl stdenv:
-    assert lib.all isFromBootstrapFiles (
-      with prevStage;
-      [
-        cctools
-        coreutils
-        gnugrep
-        ld64
-      ]
-    );
-
-    assert lib.all isBuiltByBootstrapFilesCompiler (
-      with prevStage;
-      [
-        atf
-        autoconf
-        automake
-        bash
-        bison
-        brotli
-        cmake
-        cpio
-        cyrus_sasl
-        db
-        ed
-        expat
-        flex
-        gettext
-        gmp
-        groff
-        icu
-        kyua
-        libedit
-        libffi
-        libiconv
-        libidn2
-        libkrb5
-        libssh2
-        libtapi
-        libtool
-        libunistring
-        libxml2
-        m4
-        meson
-        ncurses
-        nghttp2
-        ninja
-        openldap
-        openssh
-        openssl
-        patchutils
-        pbzx
-        perl
-        pkg-config.pkg-config
-        python3
-        python3Minimal
-        scons
-        serf
-        sqlite
-        subversion
-        sysctl.provider
-        texinfo
-        unzip
-        which
-        xz
-        zlib
-        zstd
-      ]
-    );
-
-    assert lib.all isBuiltByBootstrapFilesCompiler (
-      with prevStage.darwin;
-      [
-        locale
-        print-reexports
-        rewrite-tbd
-        sigtool
-      ]
-    );
-
-    assert
-      (!useAppleSDKLibs)
-      -> lib.all isBuiltByBootstrapFilesCompiler (
-        with prevStage.darwin;
-        [
-          Libsystem
-          configd
-        ]
-      );
-    assert (!useAppleSDKLibs) -> lib.all isFromNixpkgs (with prevStage.darwin; [ CF ]);
-    assert
-      useAppleSDKLibs
-      -> lib.all isFromNixpkgs (
-        with prevStage.darwin;
-        [
-          CF
-          Libsystem
-          libobjc
-        ]
-      );
-    assert lib.all isFromNixpkgs (
-      with prevStage.darwin;
-      [
-        binutils-unwrapped
-        dyld
-        launchd
-        xnu
-      ]
-    );
-
-    assert lib.all isFromBootstrapFiles (
-      with prevStage.llvmPackages;
-      [
-        clang-unwrapped
-        libclang
-        libllvm
-        llvm
-        compiler-rt
-        libcxx
-      ]
-    );
+    # previous stage1 stdenv:
+    assert allDeps isFromBootstrapFiles [
+      (llvmLibrariesPackages prevStage)
+      (llvmToolsPackages prevStage)
+      { inherit (prevStage) ld64; }
+    ];
+
+    assert allDeps isBuiltByBootstrapFilesCompiler [
+      (stage1Packages prevStage)
+      (darwinPackages prevStage)
+      (llvmLibrariesDeps prevStage)
+      (llvmToolsDeps prevStage)
+      (sdkPackages prevStage)
+      (sdkDarwinPackages prevStage)
+    ];
+
+    assert allDeps isFromNixpkgs [
+      (darwinPackagesNoCC prevStage)
+      (sdkPackagesNoCC prevStage)
+    ];
 
     stageFun prevStage {
       name = "bootstrap-stage-xclang";
 
-      overrides = self: super: {
-        inherit (prevStage)
-          ccWrapperStdenv
-          atf
-          autoconf
-          automake
-          bash
-          binutils-unwrapped
-          bison
-          brotli
-          cmake
-          cmakeMinimal
-          cpio
-          curl
-          cyrus_sasl
-          db
-          ed
-          expat
-          flex
-          gettext
-          gmp
-          groff
-          icu
-          kyua
-          libedit
-          libffi
-          libiconv
-          libidn2
-          libkrb5
-          libssh2
-          libtool
-          libunistring
-          libxml2
-          m4
-          meson
-          ncurses
-          nghttp2
-          ninja
-          openldap
-          openssh
-          openssl
-          patchutils
-          pbzx
-          perl
-          pkg-config
-          python3
-          python3Minimal
-          scons
-          sed
-          serf
-          sharutils
-          sqlite
-          subversion
-          sysctl
-          texinfo
-          unzip
-          which
-          xz
-          zlib
-          zstd
-          ;
-
-        # Disable ld64’s install check phase because the required LTO libraries are not built yet.
-        ld64 = super.ld64.overrideAttrs { doInstallCheck = false; };
-
-        darwin = super.darwin.overrideScope (
-          selfDarwin: superDarwin: {
-            inherit (prevStage.darwin)
-              CF
-              Libsystem
-              configd
-              darwin-stubs
-              dyld
-              launchd
-              libclosure
-              libdispatch
-              libobjc
-              locale
-              objc4
-              postLinkSignHook
-              print-reexports
-              rewrite-tbd
-              signingUtils
-              sigtool
-              ;
-
-            apple_sdk = superDarwin.apple_sdk // {
-              inherit (prevStage.darwin.apple_sdk) sdkRoot;
-            };
+      overrides =
+        self: super:
+        mergeDisjointAttrs [
+          (stage1Packages prevStage)
+          (disallowedPackages prevStage)
+          # Only cctools and ld64 are rebuilt from `bintoolsPackages` to avoid rebuilding their dependencies
+          # again in this stage after building them in stage 1.
+          (lib.filterAttrs (name: _: name != "ld64" && name != "cctools") (bintoolsPackages prevStage))
+          (llvmToolsDeps prevStage)
+          (sdkPackages prevStage)
+          (sdkPackagesNoCC prevStage)
+          {
+            inherit (prevStage) ccWrapperStdenv;
 
-            binutils = superDarwin.binutils.override {
-              inherit (prevStage) expand-response-params;
-              libc = selfDarwin.Libsystem;
-            };
+            # Disable ld64’s install check phase because the required LTO libraries are not built yet.
+            ld64 = super.ld64.overrideAttrs { doInstallCheck = false; };
 
-            # Avoid building unnecessary Python dependencies due to building LLVM manpages.
-            binutils-unwrapped = superDarwin.binutils-unwrapped.override { enableManpages = false; };
+            darwin = super.darwin.overrideScope (
+              selfDarwin: superDarwin:
+              darwinPackages prevStage
+              // sdkDarwinPackages prevStage
+              // {
+                inherit (prevStage.darwin) libSystem;
+                binutils-unwrapped = superDarwin.binutils-unwrapped.override { enableManpages = false; };
+              }
+            );
           }
-        );
-
-        llvmPackages =
-          super.llvmPackages
-          // (
-            let
-              llvmMajor = lib.versions.major super.llvmPackages.release_version;
-
-              # libc++, and libc++abi do not need CoreFoundation. Avoid propagating the CF from prior
-              # stages to the final stdenv via rpath by dropping it from `extraBuildInputs`.
-              stdenvNoCC = super.stdenvNoCC.override { extraBuildInputs = [ ]; };
-              stdenvNoCF = self.stdenv.override { extraBuildInputs = [ ]; };
-
-              libcxxBootstrapStdenv = self.overrideCC stdenvNoCF (
-                self.llvmPackages.clangNoCompilerRtWithLibc.override {
-                  nixSupport.cc-cflags = [ "-nostdlib" ];
-                  nixSupport.cc-ldflags = [ "-lSystem" ];
-                }
-              );
-
-              tools = super.llvmPackages.tools.extend (
-                selfTools: superTools: {
-                  # LLVM’s check phase takes a while to run, so disable it in the first LLVM build to speed up the bootstrap.
-                  libllvm = superTools.libllvm.override { doCheck = false; };
-                }
-              );
-
-              libraries = super.llvmPackages.libraries.extend (
-                selfLib: superLib: {
-                  compiler-rt = null;
-                  libcxx = superLib.libcxx.override ({ stdenv = libcxxBootstrapStdenv; });
-                }
-              );
-            in
-            { inherit tools libraries; } // tools // libraries
-          );
-      };
+        ];
 
       extraNativeBuildInputs = lib.optionals localSystem.isAarch64 [
         prevStage.updateAutotoolsGnuConfigScriptsHook
@@ -1265,295 +783,79 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
     }
   )
 
-  # This stage rebuilds Libsystem. It also rebuilds bash, which will be needed in later stages
+  # This stage rebuilds the SDK. It also rebuilds bash, which will be needed in later stages
   # to use in patched shebangs (e.g., to make sure `icu-config` uses bash from nixpkgs).
   (
     prevStage:
     # previous stage-xclang stdenv:
-    assert lib.all isBuiltByBootstrapFilesCompiler (
-      with prevStage;
-      [
-        atf
-        autoconf
-        automake
-        bash
-        bison
-        cctools
-        cmake
-        cmakeMinimal
-        coreutils
-        cpio
-        cyrus_sasl
-        db
-        ed
-        expat
-        flex
-        gettext
-        gmp
-        gnugrep
-        groff
-        icu
-        kyua
-        ld64
-        libedit
-        libtapi
-        libtool
-        m4
-        meson
-        ninja
-        openbsm
-        openldap
-        openpam
-        openssh
-        patchutils
-        pbzx
-        perl
-        pkg-config.pkg-config
-        python3
-        python3Minimal
-        scons
-        serf
-        sqlite
-        subversion
-        sysctl.provider
-        texinfo
-        unzip
-        which
-        xz
-      ]
-    );
-
-    assert lib.all isBuiltByBootstrapFilesCompiler (
-      with prevStage;
-      [
-        brotli
-        libffi
-        libiconv
-        libidn2
-        libkrb5
-        libssh2
-        libunistring
-        libxml2
-        ncurses
-        nghttp2
-        openssl
-        zlib
-        zstd
-      ]
-    );
-
-    assert lib.all isBuiltByBootstrapFilesCompiler (
-      with prevStage.darwin;
-      [
-        locale
-        print-reexports
-        rewrite-tbd
-        sigtool
-      ]
-    );
-
-    assert
-      (!useAppleSDKLibs)
-      -> lib.all isBuiltByBootstrapFilesCompiler (
-        with prevStage.darwin;
-        [
-          Libsystem
-          configd
-        ]
-      );
-    assert (!useAppleSDKLibs) -> lib.all isFromNixpkgs (with prevStage.darwin; [ CF ]);
-    assert
-      useAppleSDKLibs
-      -> lib.all isFromNixpkgs (
-        with prevStage.darwin;
-        [
-          CF
-          Libsystem
-          libobjc
-        ]
-      );
-    assert lib.all isFromNixpkgs (
-      with prevStage.darwin;
-      [
-        binutils-unwrapped
-        dyld
-        launchd
-        libclosure
-        libdispatch
-        xnu
-      ]
-    );
-
-    assert lib.all isBuiltByBootstrapFilesCompiler (
-      with prevStage.llvmPackages;
-      [
-        clang-unwrapped
-        libclang
-        libllvm
-        llvm
-      ]
-    );
-    assert lib.all isBuiltByNixpkgsCompiler (with prevStage.llvmPackages; [ libcxx ]);
-    assert prevStage.llvmPackages.compiler-rt == null;
+    assert allDeps isBuiltByBootstrapFilesCompiler [
+      (stage1Packages prevStage)
+      (bintoolsPackages prevStage)
+      (darwinPackages prevStage)
+      (llvmToolsDeps prevStage)
+      (llvmToolsPackages prevStage)
+      (sdkPackages prevStage)
+      (sdkDarwinPackages prevStage)
+    ];
+
+    assert allDeps isBuiltByNixpkgsCompiler [
+      (llvmLibrariesDeps prevStage)
+      (llvmLibrariesPackages prevStage)
+    ];
+
+    assert allDeps isFromNixpkgs [
+      (darwinPackagesNoCC prevStage)
+      (sdkPackagesNoCC prevStage)
+    ];
 
     stageFun prevStage {
-
       name = "bootstrap-stage2";
 
-      overrides = self: super: {
-        inherit (prevStage)
-          ccWrapperStdenv
-          atf
-          autoconf
-          automake
-          binutils-unwrapped
-          bison
-          brotli
-          cctools
-          cmake
-          cmakeMinimal
-          coreutils
-          cpio
-          curl
-          cyrus_sasl
-          db
-          ed
-          expat
-          flex
-          gettext
-          gmp
-          gnugrep
-          groff
-          icu
-          kyua
-          ld64
-          libedit
-          libffi
-          libiconv
-          libidn2
-          libkrb5
-          libssh2
-          libtapi
-          libtool
-          libunistring
-          libxml2
-          m4
-          meson
-          ncurses
-          nghttp2
-          ninja
-          openbsm
-          openldap
-          openpam
-          openssh
-          openssl
-          patchutils
-          pbzx
-          perl
-          pkg-config
-          python3
-          python3Minimal
-          scons
-          serf
-          sqlite
-          subversion
-          sysctl
-          texinfo
-          unzip
-          which
-          xz
-          zlib
-          zstd
-          ;
+      overrides =
+        self: super:
+        mergeDisjointAttrs [
+          (stage1Packages prevStage)
+          (disallowedPackages prevStage)
+          (bintoolsPackages prevStage)
+          (llvmLibrariesDeps prevStage)
+          (llvmToolsDeps prevStage)
+          {
+            inherit (prevStage) ccWrapperStdenv;
 
-        # Bash must be linked against the system CoreFoundation instead of the open-source one.
-        # Otherwise, there will be a dependency cycle: bash -> CF -> icu -> bash (for icu^dev).
-        bash = super.bash.overrideAttrs (super: {
-          buildInputs = super.buildInputs ++ [ self.darwin.apple_sdk.frameworks.CoreFoundation ];
-        });
+            # Avoid an infinite recursion due to the SDK’s including ncurses, which depends on bash in its `dev` output.
+            bash = super.bash.override { stdenv = self.darwin.bootstrapStdenv; };
 
-        darwin = super.darwin.overrideScope (
-          selfDarwin: superDarwin: {
-            inherit (prevStage.darwin)
-              binutils-unwrapped
-              configd
-              darwin-stubs
-              launchd
-              locale
-              postLinkSignHook
-              print-reexports
-              rewrite-tbd
-              signingUtils
-              sigtool
-              ;
-
-            apple_sdk = superDarwin.apple_sdk // {
-              inherit (prevStage.darwin.apple_sdk) sdkRoot;
+            # Avoid pulling in a full python and its extra dependencies for the llvm/clang builds.
+            libxml2 = super.libxml2.override { pythonSupport = false; };
+
+            # Use Bash from this stage to avoid propagating Bash from a previous stage to the final stdenv.
+            ncurses = super.ncurses.override {
+              stdenv = self.darwin.bootstrapStdenv.override { shell = lib.getExe self.bash; };
             };
 
-            # Rewrap binutils so it uses the rebuilt Libsystem.
-            binutils =
-              superDarwin.binutils.override {
-                inherit (prevStage) expand-response-params;
-                libc = selfDarwin.Libsystem;
-              }
+            darwin = super.darwin.overrideScope (
+              selfDarwin: superDarwin:
+              darwinPackages prevStage
               // {
-                passthru = {
-                  inherit (prevStage.bintools.passthru) isFromBootstrapFiles;
+                inherit (prevStage.darwin) binutils-unwrapped;
+                # Rewrap binutils so it uses the rebuilt Libsystem.
+                binutils = superDarwin.binutils.override {
+                  inherit (prevStage) expand-response-params;
+                  libc = selfDarwin.libSystem;
                 };
-              };
-          }
-        );
-
-        llvmPackages =
-          super.llvmPackages
-          // (
-            let
-              tools = super.llvmPackages.tools.extend (
-                _: _: {
-                  inherit (prevStage.llvmPackages)
-                    clang-unwrapped
-                    clangNoCompilerRtWithLibc
-                    libclang
-                    lld
-                    libllvm
-                    llvm
-                    ;
-                }
-              );
-
-              libraries = super.llvmPackages.libraries.extend (
-                selfLib: superLib: {
-                  inherit (prevStage.llvmPackages) libcxx;
-
-                  # Make sure compiler-rt is linked against the CF from this stage, which can be
-                  # propagated to the final stdenv. CF is required by ASAN.
-                  compiler-rt = superLib.compiler-rt.override ({
-                    inherit (self.llvmPackages) libllvm;
-                    stdenv = self.stdenv.override { extraBuildInputs = [ self.darwin.CF ]; };
-                  });
-                }
-              );
-            in
-            {
-              inherit tools libraries;
-              inherit (prevStage.llvmPackages) release_version;
-            }
-            // tools
-            // libraries
-          );
+              }
+            );
 
-        # Don’t link anything in this stage against CF to prevent propagating CF from prior stages to
-        # the final stdenv, which happens because of the rpath hook.
-        stdenvNoCC = super.stdenvNoCC.override { extraBuildInputs = [ ]; };
-        stdenv =
-          let
-            stdenvNoCF = super.stdenv.override { extraBuildInputs = [ ]; };
-          in
-          self.overrideCC stdenvNoCF (
-            self.llvmPackages.clangNoCompilerRtWithLibc.override { inherit (self.llvmPackages) libcxx; }
-          );
-      };
+            llvmPackages =
+              let
+                tools = super.llvmPackages.tools.extend (
+                  _: _: llvmToolsPackages prevStage // { inherit (prevStage.llvmPackages) clangNoCompilerRtWithLibc; }
+                );
+                libraries = super.llvmPackages.libraries.extend (_: _: llvmLibrariesPackages prevStage);
+              in
+              super.llvmPackages // { inherit tools libraries; } // tools // libraries;
+          }
+        ];
 
       extraNativeBuildInputs = lib.optionals localSystem.isAarch64 [
         prevStage.updateAutotoolsGnuConfigScriptsHook
@@ -1567,231 +869,79 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
   )
 
   # Rebuild LLVM with LLVM. This stage also rebuilds certain dependencies needed by LLVM.
-  #
-  # LLVM requires: libcxx libffi libiconv libxml2 ncurses python3 zlib
+  # The SDK (but not its other inputs) is also rebuilt this stage to pick up the rebuilt cctools for `libtool`.
   (
     prevStage:
     # previous stage2 stdenv:
-    assert lib.all isBuiltByBootstrapFilesCompiler (
-      with prevStage;
-      [
-        autoconf
-        automake
-        bison
-        brotli
-        cctools
-        cmake
-        cmakeMinimal
-        coreutils
-        cpio
-        cyrus_sasl
-        db
-        ed
-        expat
-        flex
-        gettext
-        gmp
-        gnugrep
-        groff
-        icu
-        ld64
-        libedit
-        libffi
-        libiconv
-        libidn2
-        libkrb5
-        libssh2
-        libtool
-        libtapi
-        libunistring
-        libxml2
-        m4
-        meson
-        ncurses
-        nghttp2
-        ninja
-        openbsm
-        openldap
-        openpam
-        openssh
-        openssl
-        patchutils
-        pbzx
-        perl
-        pkg-config.pkg-config
-        python3
-        python3Minimal
-        scons
-        serf
-        sqlite
-        subversion
-        sysctl.provider
-        texinfo
-        unzip
-        which
-        xz
-        zstd
-        zlib
-      ]
-    );
-    assert lib.all isBuiltByNixpkgsCompiler (with prevStage; [ bash ]);
-
-    assert lib.all isBuiltByBootstrapFilesCompiler (
-      with prevStage.darwin;
-      [
-        locale
-        print-reexports
-        rewrite-tbd
-        sigtool
-      ]
-    );
-
-    assert
-      (!useAppleSDKLibs) -> lib.all isBuiltByBootstrapFilesCompiler (with prevStage.darwin; [ configd ]);
-    assert
-      (!useAppleSDKLibs) -> lib.all isBuiltByNixpkgsCompiler (with prevStage.darwin; [ Libsystem ]);
-    assert (!useAppleSDKLibs) -> lib.all isFromNixpkgs (with prevStage.darwin; [ CF ]);
-    assert
-      useAppleSDKLibs
-      -> lib.all isFromNixpkgs (
-        with prevStage.darwin;
-        [
-          CF
-          Libsystem
-          libobjc
-        ]
-      );
-    assert lib.all isFromNixpkgs (
-      with prevStage.darwin;
-      [
-        binutils-unwrapped
-        dyld
-        launchd
-        libclosure
-        libdispatch
-        xnu
-      ]
-    );
-
-    assert lib.all isBuiltByBootstrapFilesCompiler (
-      with prevStage.llvmPackages;
-      [
-        clang-unwrapped
-        libclang
-        libllvm
-        llvm
-      ]
-    );
-    assert lib.all isBuiltByNixpkgsCompiler (with prevStage.llvmPackages; [ libcxx ]);
+    assert allDeps isBuiltByBootstrapFilesCompiler [
+      (stage1Packages prevStage)
+      (bintoolsPackages prevStage)
+      (darwinPackages prevStage)
+      (llvmToolsPackages prevStage)
+      (llvmToolsDeps prevStage)
+    ];
+
+    assert allDeps isBuiltByNixpkgsCompiler [
+      (llvmLibrariesDeps prevStage)
+      (llvmLibrariesPackages prevStage)
+      (sdkPackages prevStage)
+      (sdkDarwinPackages prevStage)
+    ];
+
+    assert allDeps isFromNixpkgs [
+      (darwinPackagesNoCC prevStage)
+      (sdkPackagesNoCC prevStage)
+    ];
 
     stageFun prevStage {
-
       name = "bootstrap-stage3";
 
-      overrides = self: super: {
-        inherit (prevStage)
-          ccWrapperStdenv
-          autoconf
-          automake
-          bash
-          binutils-unwrapped
-          bison
-          brotli
-          cmake
-          cmakeMinimal
-          coreutils
-          cpio
-          curl
-          cyrus_sasl
-          db
-          ed
-          expat
-          flex
-          gettext
-          gmp
-          gnugrep
-          groff
-          libedit
-          libidn2
-          libkrb5
-          libssh2
-          libtool
-          libunistring
-          m4
-          meson
-          nghttp2
-          ninja
-          openbsm
-          openldap
-          openpam
-          openssh
-          openssl
-          patchutils
-          pbzx
-          perl
-          pkg-config
-          python3
-          python3Minimal
-          scons
-          sed
-          serf
-          sharutils
-          sqlite
-          subversion
-          sysctl
-          texinfo
-          unzip
-          which
-          xz
-          zstd
-          ;
+      overrides =
+        self: super:
+        mergeDisjointAttrs [
+          (stage1Packages prevStage)
+          (disallowedPackages prevStage)
+          (llvmLibrariesDeps prevStage)
+          (sdkPackages prevStage)
+          {
+            inherit (prevStage) ccWrapperStdenv;
 
-        # Disable tests because they use dejagnu, which fails to run.
-        libffi = super.libffi.override { doCheck = false; };
+            # Disable tests because they use dejagnu, which fails to run.
+            libffi = super.libffi.override { doCheck = false; };
 
-        # Avoid pulling in a full python and its extra dependencies for the llvm/clang builds.
-        libxml2 = super.libxml2.override { pythonSupport = false; };
+            darwin = super.darwin.overrideScope (
+              selfDarwin: superDarwin:
+              darwinPackages prevStage
+              // sdkDarwinPackages prevStage
+              // {
+                inherit (prevStage.darwin) libSystem;
+
+                # binutils-unwrapped needs to build the LLVM man pages, which requires a lot of Python stuff
+                # that ultimately ends up depending on git. Fortunately, the git dependency is only for check
+                # inputs. The following set of overrides allow the LLVM documentation to be built without
+                # pulling curl (and other packages like ffmpeg) into the stdenv bootstrap.
+                binutils-unwrapped = superDarwin.binutils-unwrapped.override (old: {
+                  llvm-manpages = super.llvmPackages.llvm-manpages.override {
+                    python3Packages = self.python3.pkgs.overrideScope (
+                      _: superPython: {
+                        hatch-vcs = superPython.hatch-vcs.overrideAttrs { doInstallCheck = false; };
+                        markdown-it-py = superPython.markdown-it-py.overrideAttrs { doInstallCheck = false; };
+                        mdit-py-plugins = superPython.mdit-py-plugins.overrideAttrs { doInstallCheck = false; };
+                        myst-parser = superPython.myst-parser.overrideAttrs { doInstallCheck = false; };
+                      }
+                    );
+                  };
+                });
+              }
+            );
 
-        darwin = super.darwin.overrideScope (
-          selfDarwin: superDarwin: {
-            inherit (prevStage.darwin)
-              CF
-              Libsystem
-              binutils
-              binutils-unwrapped
-              configd
-              darwin-stubs
-              dyld
-              launchd
-              libclosure
-              libdispatch
-              libobjc
-              locale
-              objc4
-              postLinkSignHook
-              print-reexports
-              rewrite-tbd
-              signingUtils
-              sigtool
-              ;
-
-            apple_sdk = superDarwin.apple_sdk // {
-              inherit (prevStage.darwin.apple_sdk) sdkRoot;
-            };
+            llvmPackages =
+              let
+                libraries = super.llvmPackages.libraries.extend (_: _: llvmLibrariesPackages prevStage);
+              in
+              super.llvmPackages // { inherit libraries; } // libraries;
           }
-        );
-
-        llvmPackages =
-          super.llvmPackages
-          // (
-            let
-              libraries = super.llvmPackages.libraries.extend (
-                _: _: { inherit (prevStage.llvmPackages) compiler-rt libcxx; }
-              );
-            in
-            { inherit libraries; } // libraries
-          );
-      };
+        ];
 
       extraNativeBuildInputs = lib.optionals localSystem.isAarch64 [
         prevStage.updateAutotoolsGnuConfigScriptsHook
@@ -1809,287 +959,99 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
   (
     prevStage:
     # previous stage3 stdenv:
-    assert lib.all isBuiltByBootstrapFilesCompiler (
-      with prevStage;
-      [
-        autoconf
-        automake
-        bison
-        brotli
-        cmake
-        cmakeMinimal
-        coreutils
-        cpio
-        cyrus_sasl
-        db
-        ed
-        expat
-        flex
-        gettext
-        gmp
-        gnugrep
-        groff
-        libedit
-        libidn2
-        libkrb5
-        libssh2
-        libtool
-        libunistring
-        m4
-        meson
-        nghttp2
-        ninja
-        openbsm
-        openldap
-        openpam
-        openssh
-        openssl
-        patchutils
-        pbzx
-        perl
-        pkg-config.pkg-config
-        python3
-        python3Minimal
-        scons
-        serf
-        sqlite
-        subversion
-        sysctl.provider
-        texinfo
-        unzip
-        which
-        xz
-        zstd
-      ]
-    );
-
-    assert lib.all isBuiltByNixpkgsCompiler (
-      with prevStage;
-      [
-        bash
-        cctools
-        icu
-        ld64
-        libtapi
-        libffi
-        libiconv
-        libxml2
-        zlib
-      ]
-    );
-
-    assert lib.all isBuiltByBootstrapFilesCompiler (
-      with prevStage.darwin;
-      [
-        locale
-        print-reexports
-        rewrite-tbd
-        sigtool
-      ]
-    );
-
-    assert
-      (!useAppleSDKLibs) -> lib.all isBuiltByBootstrapFilesCompiler (with prevStage.darwin; [ configd ]);
-    assert
-      (!useAppleSDKLibs) -> lib.all isBuiltByNixpkgsCompiler (with prevStage.darwin; [ Libsystem ]);
-    assert (!useAppleSDKLibs) -> lib.all isFromNixpkgs (with prevStage.darwin; [ CF ]);
-    assert
-      useAppleSDKLibs
-      -> lib.all isFromNixpkgs (
-        with prevStage.darwin;
-        [
-          CF
-          Libsystem
-          libobjc
-        ]
-      );
-    assert lib.all isFromNixpkgs (
-      with prevStage.darwin;
-      [
-        binutils-unwrapped
-        dyld
-        launchd
-        libclosure
-        libdispatch
-        xnu
-      ]
-    );
-
-    assert lib.all isBuiltByNixpkgsCompiler (
-      with prevStage.llvmPackages;
-      [
-        clang-unwrapped
-        libclang
-        libllvm
-        llvm
-        compiler-rt
-        libcxx
-      ]
-    );
+    assert allDeps isBuiltByBootstrapFilesCompiler [
+      (stage1Packages prevStage)
+      (darwinPackages prevStage)
+    ];
+
+    assert allDeps isBuiltByNixpkgsCompiler [
+      (bintoolsPackages prevStage)
+      (llvmLibrariesDeps prevStage)
+      (llvmLibrariesPackages prevStage)
+      (llvmToolsDeps prevStage)
+      (llvmToolsPackages prevStage)
+      (sdkPackages prevStage)
+      (sdkDarwinPackages prevStage)
+    ];
+
+    assert allDeps isFromNixpkgs [
+      (darwinPackagesNoCC prevStage)
+      (sdkPackagesNoCC prevStage)
+    ];
 
     stageFun prevStage {
-
       name = "bootstrap-stage4";
 
-      overrides = self: super: {
-        inherit (prevStage)
-          ccWrapperStdenv
-          autoconf
-          automake
-          bash
-          binutils-unwrapped
-          bison
-          cmake
-          cmakeMinimal
-          curl
-          cyrus_sasl
-          db
-          expat
-          flex
-          groff
-          libedit
-          libtool
-          m4
-          meson
-          ninja
-          openldap
-          openssh
-          patchutils
-          perl
-          pkg-config
-          python3
-          python3Minimal
-          scons
-          serf
-          sqlite
-          subversion
-          sysctl
-          texinfo
-          unzip
-          which
-
-          # CF dependencies - don’t rebuild them.
-          icu
-
-          # LLVM dependencies - don’t rebuild them.
-          libffi
-          libiconv
-          libiconv-darwin
-          libxml2
-          ncurses
-          zlib
-          ;
-
-        darwin = super.darwin.overrideScope (
-          selfDarwin: superDarwin: {
-            inherit (prevStage.darwin)
-              dyld
-              CF
-              Libsystem
-              darwin-stubs
-              # CF dependencies - don’t rebuild them.
-              libobjc
-              objc4
-              ;
-
-            apple_sdk = superDarwin.apple_sdk // {
-              inherit (prevStage.darwin.apple_sdk) sdkRoot;
-            };
+      overrides =
+        self: super:
+        mergeDisjointAttrs [
+          (bintoolsPackages prevStage)
+          (disallowedPackages prevStage)
+          (llvmLibrariesDeps prevStage)
+          (llvmToolsDeps prevStage)
+          (sdkPackages prevStage)
+          (sdkPackagesNoCC prevStage)
+          {
+            inherit (prevStage) ccWrapperStdenv;
 
-            signingUtils = superDarwin.signingUtils.override { inherit (selfDarwin) sigtool; };
+            # Rebuild locales and sigtool with the new clang.
+            darwin = super.darwin.overrideScope (
+              _: superDarwin:
+              sdkDarwinPackages prevStage
+              // {
+                inherit (prevStage.darwin) binutils-unwrapped libSystem;
+                binutils = superDarwin.binutils.override {
+                  # Build expand-response-params with last stage like below
+                  inherit (prevStage) expand-response-params;
+                };
+              }
+            );
 
-            binutils = superDarwin.binutils.override {
-              inherit (prevStage) expand-response-params;
+            llvmPackages =
+              let
+                tools = super.llvmPackages.tools.extend (
+                  _: _:
+                  llvmToolsPackages prevStage
+                  // {
+                    libcxxClang = super.wrapCCWith rec {
+                      nativeTools = false;
+                      nativeLibc = false;
 
-              bintools = selfDarwin.binutils-unwrapped;
-              libc = selfDarwin.Libsystem;
-            };
+                      inherit (prevStage) expand-response-params;
 
-            # binutils-unwrapped needs to build the LLVM man pages, which requires a lot of Python stuff
-            # that ultimately ends up depending on git. Fortunately, the git dependency is only for check
-            # inputs. The following set of overrides allow the LLVM documentation to be built without
-            # pulling curl (and other packages like ffmpeg) into the stdenv bootstrap.
-            binutils-unwrapped = superDarwin.binutils-unwrapped.override (old: {
-              llvm-manpages = super.llvmPackages.llvm-manpages.override {
-                python3Packages = self.python3.pkgs.overrideScope (
-                  _: superPython: {
-                    hatch-vcs = superPython.hatch-vcs.overrideAttrs { doInstallCheck = false; };
-                    markdown-it-py = superPython.markdown-it-py.overrideAttrs { doInstallCheck = false; };
-                    mdit-py-plugins = superPython.mdit-py-plugins.overrideAttrs { doInstallCheck = false; };
-                    myst-parser = superPython.myst-parser.overrideAttrs { doInstallCheck = false; };
-                  }
-                );
-              };
-            });
-          }
-        );
+                      extraPackages = [ self.llvmPackages.compiler-rt ];
 
-        llvmPackages =
-          super.llvmPackages
-          // (
-            let
-              tools = super.llvmPackages.tools.extend (
-                _: _: {
-                  inherit (prevStage.llvmPackages)
-                    clang-unwrapped
-                    libclang
-                    libllvm
-                    llvm
-                    ;
-                  libcxxClang = lib.makeOverridable (import ../../build-support/cc-wrapper) {
-                    nativeTools = false;
-                    nativeLibc = false;
-
-                    inherit (prevStage) expand-response-params;
-
-                    extraPackages = [ self.llvmPackages.compiler-rt ];
-
-                    extraBuildCommands =
-                      let
-                        inherit (self.llvmPackages) clang-unwrapped compiler-rt release_version;
-
-                        # Clang 16+ uses only the major version in resource-root, but older versions use the complete one.
-                        clangResourceRootIncludePath =
-                          clangLib: clangRelease:
-                          let
-                            clangVersion =
-                              if lib.versionAtLeast clangRelease "16" then lib.versions.major clangRelease else clangRelease;
-                          in
-                          "${clangLib}/lib/clang/${clangVersion}/include";
-                      in
-                      ''
+                      extraBuildCommands = ''
                         rsrc="$out/resource-root"
                         mkdir "$rsrc"
-                        ln -s "${clangResourceRootIncludePath clang-unwrapped.lib release_version}" "$rsrc"
-                        ln -s "${compiler-rt.out}/lib"   "$rsrc/lib"
-                        ln -s "${compiler-rt.out}/share" "$rsrc/share"
+                        ln -s "${cc.lib}/lib/clang/${lib.versions.major (lib.getVersion cc)}/include" "$rsrc"
                         echo "-resource-dir=$rsrc" >> $out/nix-support/cc-cflags
+                        ln -s "${prevStage.llvmPackages.compiler-rt.out}/lib" "$rsrc/lib"
+                        ln -s "${prevStage.llvmPackages.compiler-rt.out}/share" "$rsrc/share"
                       '';
 
-                    cc = self.llvmPackages.clang-unwrapped;
-                    bintools = self.darwin.binutils;
+                      cc = self.llvmPackages.clang-unwrapped;
+                      bintools = self.darwin.binutils;
 
-                    isClang = true;
-                    libc = self.darwin.Libsystem;
-                    inherit (self.llvmPackages) libcxx;
+                      isClang = true;
+                      libc = self.darwin.libSystem;
+                      inherit (self.llvmPackages) libcxx;
 
-                    inherit lib;
-                    inherit (self)
-                      stdenvNoCC
-                      coreutils
-                      gnugrep
-                      runtimeShell
-                      ;
-                  };
-                }
-              );
-              libraries = super.llvmPackages.libraries.extend (
-                _: _: { inherit (prevStage.llvmPackages) compiler-rt libcxx; }
-              );
-            in
-            { inherit tools libraries; } // tools // libraries
-          );
-      };
+                      inherit lib;
+                      inherit (self)
+                        stdenvNoCC
+                        coreutils
+                        gnugrep
+                        runtimeShell
+                        ;
+                    };
+                  }
+                );
+                libraries = super.llvmPackages.libraries.extend (_: _: llvmLibrariesPackages prevStage);
+              in
+              super.llvmPackages // { inherit tools libraries; } // tools // libraries;
+          }
+        ];
 
       extraNativeBuildInputs = lib.optionals localSystem.isAarch64 [
         prevStage.updateAutotoolsGnuConfigScriptsHook
@@ -2111,141 +1073,24 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
   (
     prevStage:
     # previous stage4 stdenv:
-    assert lib.all isBuiltByNixpkgsCompiler (
-      with prevStage;
-      [
-        bash
-        brotli
-        bzip2
-        cctools
-        cpio
-        diffutils
-        ed
-        file
-        findutils
-        gawk
-        gettext
-        gmp
-        gnugrep
-        gnumake
-        gnused
-        gnutar
-        gzip
-        icu
-        ld64
-        libffi
-        libiconv
-        libidn2
-        libkrb5
-        libssh2
-        libtapi
-        libunistring
-        libxml2
-        libyaml
-        ncurses
-        nghttp2
-        openbsm
-        openpam
-        openssl
-        patch
-        pbzx
-        pcre
-        xar
-        xz
-        zlib
-        zstd
-      ]
-    );
-
-    assert lib.all isBuiltByNixpkgsCompiler (
-      with prevStage.darwin;
-      [
-        locale
-        print-reexports
-        rewrite-tbd
-        sigtool
-      ]
-    );
-
-    assert
-      (!useAppleSDKLibs)
-      -> lib.all isBuiltByNixpkgsCompiler (
-        with prevStage.darwin;
-        [
-          Libsystem
-          configd
-        ]
-      );
-    assert (!useAppleSDKLibs) -> lib.all isFromNixpkgs (with prevStage.darwin; [ CF ]);
-    assert
-      useAppleSDKLibs
-      -> lib.all isFromNixpkgs (
-        with prevStage.darwin;
-        [
-          CF
-          Libsystem
-          libobjc
-        ]
-      );
-    assert lib.all isFromNixpkgs (
-      with prevStage.darwin;
-      [
-        binutils-unwrapped
-        dyld
-        launchd
-        libclosure
-        libdispatch
-        xnu
-      ]
-    );
-
-    assert lib.all isBuiltByNixpkgsCompiler (
-      with prevStage.llvmPackages;
-      [
-        clang-unwrapped
-        libclang
-        libllvm
-        llvm
-        compiler-rt
-        libcxx
-      ]
-    );
-
-    assert lib.all isBuiltByBootstrapFilesCompiler (
-      with prevStage;
-      [
-        autoconf
-        automake
-        bison
-        cmake
-        cmakeMinimal
-        cyrus_sasl
-        db
-        expat
-        flex
-        groff
-        libedit
-        libtool
-        m4
-        meson
-        ninja
-        openldap
-        openssh
-        patchutils
-        perl
-        pkg-config.pkg-config
-        python3
-        python3Minimal
-        scons
-        serf
-        sqlite
-        subversion
-        sysctl.provider
-        texinfo
-        unzip
-        which
-      ]
-    );
+
+    assert allDeps isBuiltByNixpkgsCompiler [
+      (lib.filterAttrs (_: pkg: lib.getName pkg != "pkg-config-wrapper") (stage1Packages prevStage)) # pkg-config is a wrapper
+      (bintoolsPackages prevStage)
+      (darwinPackages prevStage)
+      (llvmLibrariesDeps prevStage)
+      (llvmLibrariesPackages prevStage)
+      (llvmToolsDeps prevStage)
+      (llvmToolsPackages prevStage)
+      (sdkPackages prevStage)
+      (sdkDarwinPackages prevStage)
+      { inherit (prevStage.pkg-config) pkg-config; }
+    ];
+
+    assert allDeps isFromNixpkgs [
+      (darwinPackagesNoCC prevStage)
+      (sdkPackagesNoCC prevStage)
+    ];
 
     let
       cc = prevStage.llvmPackages.clang;
@@ -2269,11 +1114,11 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
 
         initialPath = ((import ../generic/common-path.nix) { pkgs = prevStage; });
 
-        extraNativeBuildInputs =
-          lib.optionals localSystem.isAarch64 [ prevStage.updateAutotoolsGnuConfigScriptsHook ]
-          ++ [ prevStage.darwin.apple_sdk.sdkRoot ];
+        extraNativeBuildInputs = lib.optionals localSystem.isAarch64 [
+          prevStage.updateAutotoolsGnuConfigScriptsHook
+        ];
 
-        extraBuildInputs = [ prevStage.darwin.CF ];
+        extraBuildInputs = [ prevStage.apple-sdk ];
 
         inherit cc;
 
@@ -2281,69 +1126,76 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
 
         inherit (prevStage.stdenv) fetchurlBoot;
 
-        extraAttrs =
-          {
-            inherit bootstrapTools;
-            libc = prevStage.darwin.Libsystem;
-            shellPackage = prevStage.bash;
-          }
-          // lib.optionalAttrs useAppleSDKLibs {
-            # This objc4 will be propagated to all builds using the final stdenv,
-            # and we shouldn't mix different builds, because they would be
-            # conflicting LLVM modules. Export it here so we can grab it later.
-            inherit (prevStage.darwin) objc4;
-          };
+        extraAttrs = {
+          inherit bootstrapTools;
+          libc = prevStage.darwin.libSystem;
+          shellPackage = prevStage.bash;
+        };
 
         disallowedRequisites = [ bootstrapTools.out ];
 
         allowedRequisites =
-          (with prevStage; [
-            bash
-            bzip2.bin
-            bzip2.out
-            cc.expand-response-params
-            cctools
-            ld64.out
-            ld64.lib
-            libtapi.out
-            coreutils
-            darwin.binutils
-            darwin.binutils.bintools
-            diffutils
-            ed
-            file
-            findutils
-            gawk
-            gettext
-            gmp.out
-            gnugrep
-            gnugrep.pcre2.out
-            gnumake
-            gnused
-            gnutar
-            gzip
-            icu.out
-            libffi.out
-            libiconv
-            libunistring.out
-            libxml2.out
-            ncurses.dev
-            ncurses.man
-            ncurses.out
-            openbsm
-            openpam
-            openssl.out
-            patch
-            xar.lib
-            xz.bin
-            xz.out
-            zlib.dev
-            zlib.out
-          ])
+          (
+            with prevStage;
+            [
+              apple-sdk
+              bash
+              bzip2.bin
+              bzip2.out
+              cc.expand-response-params
+              cctools
+              cctools.libtool
+              coreutils
+              darwin.binutils
+              darwin.binutils.bintools
+              diffutils
+              ed
+              file
+              findutils
+              gawk
+              gettext
+              gmp.out
+              gnugrep
+              gnugrep.pcre2.out
+              gnumake
+              gnused
+              gnutar
+              gzip
+              ld64.lib
+              ld64.out
+              libffi.out
+              libtapi.out
+              libunistring.out
+              libxml2.out
+              ncurses.dev
+              ncurses.man
+              ncurses.out
+              openbsm
+              openpam
+              openssl.out
+              patch
+              xar.lib
+              xcbuild
+              xcbuild.xcrun
+              xz.bin
+              xz.out
+              zlib.dev
+              zlib.out
+            ]
+            ++ apple-sdk.propagatedBuildInputs
+          )
           ++ lib.optionals localSystem.isAarch64 [
             prevStage.updateAutotoolsGnuConfigScriptsHook
             prevStage.gnu-config
           ]
+          ++ lib.optionals localSystem.isx86_64 [ prevStage.darwin.Csu ]
+          ++ (with prevStage.darwin; [
+            libiconv.out
+            libresolv.out
+            libsbuf.out
+            libSystem
+            locale
+          ])
           ++ (with prevStage.llvmPackages; [
             bintools-unwrapped
             clang-unwrapped
@@ -2355,117 +1207,65 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
             lld
             llvm
             llvm.lib
-          ])
-          ++ (
-            with prevStage.darwin;
-            [
-              CF
-              Libsystem
-              dyld
-              locale
-              apple_sdk.sdkRoot
-            ]
-            ++ lib.optionals useAppleSDKLibs [ objc4 ]
-          );
+          ]);
 
         __stdenvImpureHostDeps = commonImpureHostDeps;
         __extraImpureHostDeps = commonImpureHostDeps;
 
         overrides =
           self: super:
-          {
-            inherit (prevStage)
-              bash
-              brotli
-              bzip2
-              coreutils
-              cpio
-              diffutils
-              ed
-              file
-              findutils
-              gawk
-              gettext
-              gmp
-              gnugrep
-              gnumake
-              gnused
-              gnutar
-              gzip
-              icu
-              libffi
-              libiconv
-              libiconv-darwin
-              libidn2
-              libssh2
-              libunistring
-              libxml2
-              libyaml
-              ncurses
-              nghttp2
-              openbsm
-              openpam
-              openssl
-              patch
-              pbzx
-              pcre
-              python3Minimal
-              xar
-              xz
-              zlib
-              zstd
-              ;
-
-            darwin = super.darwin.overrideScope (
-              _: superDarwin:
-              {
-                inherit (prevStage.darwin)
-                  CF
-                  Libsystem
-                  darwin-stubs
-                  dyld
-                  locale
-                  libobjc
-                  rewrite-tbd
-                  xnu
-                  ;
-
-                apple_sdk = superDarwin.apple_sdk // {
-                  inherit (prevStage.darwin.apple_sdk) sdkRoot;
-                };
-              }
-              // lib.optionalAttrs (super.stdenv.targetPlatform == localSystem) {
-                inherit (prevStage.darwin) binutils binutils-unwrapped;
-              }
-            );
-          }
-          // lib.optionalAttrs (super.stdenv.targetPlatform == localSystem) {
-            inherit (prevStage) cctools ld64 libtapi;
-            inherit (prevStage.llvmPackages) clang llvm;
-
-            # Need to get rid of these when cross-compiling.
-            llvmPackages =
-              super.llvmPackages
-              // (
-                let
-                  tools = super.llvmPackages.tools.extend (
-                    _: _: {
-                      inherit (prevStage.llvmPackages)
-                        clang
-                        clang-unwrapped
-                        libclang
-                        libllvm
-                        llvm
-                        ;
-                    }
-                  );
-                  libraries = super.llvmPackages.libraries.extend (
-                    _: _: { inherit (prevStage.llvmPackages) compiler-rt libcxx; }
-                  );
-                in
-                { inherit tools libraries; } // tools // libraries
+          mergeDisjointAttrs [
+            (llvmLibrariesDeps prevStage)
+            (llvmToolsDeps prevStage)
+            (sdkPackages prevStage)
+            (sdkPackagesNoCC prevStage)
+            {
+              inherit (prevStage)
+                diffutils
+                ed
+                file
+                findutils
+                gawk
+                gettext
+                gnumake
+                gnused
+                gnutar
+                gzip
+                patch
+                ;
+
+              "apple-sdk_${sdkMajorVersion}" = self.apple-sdk;
+
+              darwin = super.darwin.overrideScope (
+                _: _:
+                sdkDarwinPackages prevStage
+                // {
+                  inherit (prevStage.darwin) libSystem locale sigtool;
+                }
+                // lib.optionalAttrs (super.stdenv.targetPlatform == localSystem) {
+                  inherit (prevStage.darwin) binutils binutils-unwrapped;
+                }
               );
-          };
+            }
+            (lib.optionalAttrs (super.stdenv.targetPlatform == localSystem) (
+              (bintoolsPackages prevStage)
+              // {
+                inherit (prevStage.llvmPackages) clang;
+                # Need to get rid of these when cross-compiling.
+                "llvmPackages_${lib.versions.major prevStage.llvmPackages.release_version}" =
+                  let
+                    llvmVersion = lib.versions.major prevStage.llvmPackages.release_version;
+                    tools = super."llvmPackages_${llvmVersion}".tools.extend (
+                      _: _: llvmToolsPackages prevStage // { inherit (prevStage.llvmPackages) clang; }
+                    );
+                    libraries = super."llvmPackages_${llvmVersion}".libraries.extend (
+                      _: _: llvmLibrariesPackages prevStage
+                    );
+                  in
+                  super."llvmPackages_${llvmVersion}" // { inherit tools libraries; } // tools // libraries;
+              }
+            ))
+          ];
       };
     }
   )
@@ -2477,11 +1277,8 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
     assert isBuiltByNixpkgsCompiler prevStage.cctools;
     assert isBuiltByNixpkgsCompiler prevStage.ld64;
     assert isBuiltByNixpkgsCompiler prevStage.darwin.sigtool;
-    assert isBuiltByNixpkgsCompiler prevStage.darwin.print-reexports;
-    assert isBuiltByNixpkgsCompiler prevStage.darwin.rewrite-tbd;
 
-    assert isFromNixpkgs prevStage.darwin.CF;
-    assert isFromNixpkgs prevStage.darwin.Libsystem;
+    assert isFromNixpkgs prevStage.darwin.libSystem;
     assert isFromNixpkgs prevStage.darwin.binutils-unwrapped;
 
     assert isBuiltByNixpkgsCompiler prevStage.llvmPackages.clang-unwrapped;
@@ -2494,6 +1291,9 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
     assert isFromNixpkgs prevStage.binutils-unwrapped.src;
     assert isBuiltByNixpkgsCompiler prevStage.curl;
 
+    # libiconv should be an alias for darwin.libiconv
+    assert prevStage.libiconv == prevStage.darwin.libiconv;
+
     {
       inherit (prevStage) config overlays stdenv;
     }
