From: "Audrey Dutcher" <audrey@rhelmot.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] openbsd.sys: pin compiler to clang 18
Date: Tue, 07 Jan 2025 06:02:49 +0000
Message-ID: <371695.patch.5d3564ed4c4b@nixpkgs.nixlore.dev>
In-Reply-To: <371695@nixpkgs.nixlore.dev>
References: <371695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/371695/commits/5d3564ed4c4bb0fb84f251643e1b011b379be9f4
X-GitHub-Login: rhelmot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise (clang 19), it fails to compile:

> --- locore.o ---
> /build/locore-e779a9.s:692:9: error: invalid number of bytes
>  .space (.Liretq_swapgs - XUsyscall_meltdown) - (. - Xsyscall_meltdown), 0xcc
>         ^
> *** [locore.o] Error code 1
>
> make: stopped in /build/sys-openbsd-filtered-src/sys/arch/amd64/compile/GENERIC/obj
> 1 error
>
> make: stopped in /build/sys-openbsd-filtered-src/sys/arch/amd64/compile/GENERIC/obj

Eventually, OpenBSD will fix this upstream. For now they are stuck on
clang 16.
---
 pkgs/os-specific/bsd/openbsd/pkgs/sys.nix | 108 ++++++++++++----------
 1 file changed, 57 insertions(+), 51 deletions(-)

diff --git a/pkgs/os-specific/bsd/openbsd/pkgs/sys.nix b/pkgs/os-specific/bsd/openbsd/pkgs/sys.nix
index 58f1a0be8430..ec91e20fed50 100644
--- a/pkgs/os-specific/bsd/openbsd/pkgs/sys.nix
+++ b/pkgs/os-specific/bsd/openbsd/pkgs/sys.nix
@@ -1,66 +1,72 @@
 {
+  buildPackages,
+  stdenvNoLibc,
+  overrideCC,
   mkDerivation,
   boot-config,
   pkgsBuildTarget,
   baseConfig ? "GENERIC",
 }:
-mkDerivation {
-  path = "sys/arch/amd64";
-  pname = "sys";
-  extraPaths = [ "sys" ];
-  noLibc = true;
+(mkDerivation.override {
+  stdenvNoLibc = overrideCC stdenvNoLibc buildPackages.llvmPackages_18.clangNoLibc;
+})
+  {
+    path = "sys/arch/amd64";
+    pname = "sys";
+    extraPaths = [ "sys" ];
+    noLibc = true;
 
-  extraNativeBuildInputs = [
-    boot-config
-  ];
+    extraNativeBuildInputs = [
+      boot-config
+    ];
 
-  postPatch =
-    # The in-kernel debugger (DDB) requires compiler flags not supported by clang, disable it
-    ''
-      sed -E -i -e '/DDB/d' $BSDSRCDIR/sys/conf/GENERIC
-      sed -E -i -e '/pseudo-device\tdt/d' $BSDSRCDIR/sys/arch/amd64/conf/GENERIC
-    ''
-    +
-      # Clang flags compatibility
+    postPatch =
+      # The in-kernel debugger (DDB) requires compiler flags not supported by clang, disable it
       ''
-        find $BSDSRCDIR -name 'Makefile*' -exec sed -E -i -e 's/-fno-ret-protector/-fno-stack-protector/g' -e 's/-nopie/-no-pie/g' {} +
-        sed -E -i -e 's_^\tinstall.*$_\tinstall bsd ''${out}/bsd_' -e s/update-link// $BSDSRCDIR/sys/arch/*/conf/Makefile.*
+        sed -E -i -e '/DDB/d' $BSDSRCDIR/sys/conf/GENERIC
+        sed -E -i -e '/pseudo-device\tdt/d' $BSDSRCDIR/sys/arch/amd64/conf/GENERIC
       ''
-    +
-      # Remove randomness in build
-      ''
-        sed -E -i -e 's/^PAGE_SIZE=.*$/PAGE_SIZE=4096/g' -e '/^random_uniform/a echo 0; return 0;' $BSDSRCDIR/sys/conf/makegap.sh
-        sed -E -i -e 's/^v=.*$/v=0 u=nixpkgs h=nixpkgs t=`date -d @1`/g' $BSDSRCDIR/sys/conf/newvers.sh
-      '';
+      +
+        # Clang flags compatibility
+        ''
+          find $BSDSRCDIR -name 'Makefile*' -exec sed -E -i -e 's/-fno-ret-protector/-fno-stack-protector/g' -e 's/-nopie/-no-pie/g' {} +
+          sed -E -i -e 's_^\tinstall.*$_\tinstall bsd ''${out}/bsd_' -e s/update-link// $BSDSRCDIR/sys/arch/*/conf/Makefile.*
+        ''
+      +
+        # Remove randomness in build
+        ''
+          sed -E -i -e 's/^PAGE_SIZE=.*$/PAGE_SIZE=4096/g' -e '/^random_uniform/a echo 0; return 0;' $BSDSRCDIR/sys/conf/makegap.sh
+          sed -E -i -e 's/^v=.*$/v=0 u=nixpkgs h=nixpkgs t=`date -d @1`/g' $BSDSRCDIR/sys/conf/newvers.sh
+        '';
 
-  postConfigure = ''
-    export BSDOBJDIR=$TMP/obj
-    mkdir $BSDOBJDIR
-    make obj
+    postConfigure = ''
+      export BSDOBJDIR=$TMP/obj
+      mkdir $BSDOBJDIR
+      make obj
 
-    cd conf
-    config ${baseConfig}
-    cd -
-  '';
+      cd conf
+      config ${baseConfig}
+      cd -
+    '';
 
-  preBuild =
-    # A lot of files insist on calling unprefixed GNU `ld` and `objdump`.
-    # It's easier to add them to PATH than patch and substitute.
-    ''
-      mkdir $TMP/bin
-      export PATH=$TMP/bin:$PATH
-      ln -s ${pkgsBuildTarget.binutils}/bin/${pkgsBuildTarget.binutils.targetPrefix}objdump $TMP/bin/objdump
-      ln -s ${pkgsBuildTarget.binutils}/bin/${pkgsBuildTarget.binutils.targetPrefix}ld $TMP/bin/ld
-    ''
-    +
-      # The Makefile claims it needs includes, but it really doesn't.
-      # Tell it includes aren't real and can't hurt it.
+    preBuild =
+      # A lot of files insist on calling unprefixed GNU `ld` and `objdump`.
+      # It's easier to add them to PATH than patch and substitute.
+      ''
+        mkdir $TMP/bin
+        export PATH=$TMP/bin:$PATH
+        ln -s ${pkgsBuildTarget.binutils}/bin/${pkgsBuildTarget.binutils.targetPrefix}objdump $TMP/bin/objdump
+        ln -s ${pkgsBuildTarget.binutils}/bin/${pkgsBuildTarget.binutils.targetPrefix}ld $TMP/bin/ld
       ''
-        cd compile/${baseConfig}/obj
-        echo 'includes:' >>Makefile
-      '';
+      +
+        # The Makefile claims it needs includes, but it really doesn't.
+        # Tell it includes aren't real and can't hurt it.
+        ''
+          cd compile/${baseConfig}/obj
+          echo 'includes:' >>Makefile
+        '';
 
-  # stand is in a separate package
-  env.SKIPDIR = "stand";
-  env.NIX_CFLAGS_COMPILE = "-Wno-unused-command-line-argument -Wno-visibility";
-}
+    # stand is in a separate package
+    env.SKIPDIR = "stand";
+    env.NIX_CFLAGS_COMPILE = "-Wno-unused-command-line-argument -Wno-visibility";
+  }
