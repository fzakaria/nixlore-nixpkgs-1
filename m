From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cc-wrapper: add support for spectrev2 hardening flag
Date: Wed, 27 Mar 2024 23:08:41 +0000
Message-ID: <299608.patch.ee0314123d8a@nixpkgs.nixlore.dev>
In-Reply-To: <299608@nixpkgs.nixlore.dev>
References: <299608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/299608/commits/ee0314123d8a0ea517c33dfcd7d016e9adc3b42c
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this enables the "retpoline" protection on supported compilers
---
 pkgs/build-support/cc-wrapper/add-hardening.sh        | 10 +++++++++-
 pkgs/development/compilers/gcc/default.nix            |  3 ++-
 pkgs/development/compilers/llvm/12/clang/default.nix  |  5 ++++-
 pkgs/development/compilers/llvm/13/clang/default.nix  |  5 ++++-
 pkgs/development/compilers/llvm/14/clang/default.nix  |  5 ++++-
 pkgs/development/compilers/llvm/15/clang/default.nix  |  1 +
 pkgs/development/compilers/llvm/16/clang/default.nix  |  1 +
 pkgs/development/compilers/llvm/17/clang/default.nix  |  1 +
 pkgs/development/compilers/llvm/9/clang/default.nix   |  5 ++++-
 pkgs/development/compilers/llvm/git/clang/default.nix |  1 +
 pkgs/development/libraries/glibc/default.nix          |  2 +-
 pkgs/os-specific/linux/kexec-tools/default.nix        |  2 +-
 pkgs/stdenv/darwin/default.nix                        |  2 +-
 pkgs/stdenv/generic/make-derivation.nix               |  1 +
 pkgs/stdenv/linux/bootstrap-tools-musl/default.nix    |  2 +-
 pkgs/stdenv/linux/bootstrap-tools/default.nix         |  2 +-
 16 files changed, 37 insertions(+), 11 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
index ef166e2f50c5..a3ea62f71a93 100644
--- a/pkgs/build-support/cc-wrapper/add-hardening.sh
+++ b/pkgs/build-support/cc-wrapper/add-hardening.sh
@@ -32,7 +32,7 @@ if [[ -n "${hardeningEnableMap[fortify3]-}" ]]; then
 fi
 
 if (( "${NIX_DEBUG:-0}" >= 1 )); then
-  declare -a allHardeningFlags=(fortify fortify3 stackprotector pie pic strictoverflow format trivialautovarinit zerocallusedregs)
+  declare -a allHardeningFlags=(fortify fortify3 stackprotector pie pic spectrev2 strictoverflow format trivialautovarinit zerocallusedregs)
   declare -A hardeningDisableMap=()
 
   # Determine which flags were effectively disabled so we can report below.
@@ -92,6 +92,14 @@ for flag in "${!hardeningEnableMap[@]}"; do
       if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling pic >&2; fi
       hardeningCFlagsBefore+=('-fPIC')
       ;;
+    spectrev2)
+      if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling spectrev2 >&2; fi
+      if (( @isClang@ )); then
+        hardeningCFlagsBefore+=('-mretpoline')
+      else
+        hardeningCFlagsBefore+=('-mindirect-branch=thunk' '-mfunction-return=thunk')
+      fi
+      ;;
     strictoverflow)
       if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling strictoverflow >&2; fi
       if (( @isClang@ )); then
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index c3a0efe6aaa1..f3485a184c98 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -424,7 +424,8 @@ pipe ((callFile ./common/builder.nix {}) ({
     hardeningUnsupportedFlags = optional is48 "stackprotector"
       ++ optional (!atLeast11) "zerocallusedregs"
       ++ optionals (!atLeast12) [ "fortify3" "trivialautovarinit" ]
-      ++ optionals (langFortran) [ "fortify" "format" ];
+      ++ optionals (langFortran) [ "fortify" "format" ]
+      ++ optional (!(targetPlatform.isx86_64 && atLeast8)) "spectrev2";
   };
 
   enableParallelBuilding = true;
diff --git a/pkgs/development/compilers/llvm/12/clang/default.nix b/pkgs/development/compilers/llvm/12/clang/default.nix
index c482a8ee6875..f5903e27b121 100644
--- a/pkgs/development/compilers/llvm/12/clang/default.nix
+++ b/pkgs/development/compilers/llvm/12/clang/default.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  self = stdenv.mkDerivation ({
+  self = stdenv.mkDerivation (finalAttrs: {
     pname = "clang";
     inherit version;
 
@@ -90,6 +90,9 @@ let
       inherit libllvm;
       isClang = true;
       hardeningUnsupportedFlags = [ "fortify3" "zerocallusedregs" ];
+      hardeningUnsupportedFlagsByTargetPlatform = targetPlatform:
+        lib.optional (targetPlatform.isDarwin || !targetPlatform.isx86_64) "spectrev2"
+        ++ (finalAttrs.passthru.hardeningUnsupportedFlags or []);
     };
 
     meta = llvm_meta // {
diff --git a/pkgs/development/compilers/llvm/13/clang/default.nix b/pkgs/development/compilers/llvm/13/clang/default.nix
index 2d02ffb60b36..672ae64bb717 100644
--- a/pkgs/development/compilers/llvm/13/clang/default.nix
+++ b/pkgs/development/compilers/llvm/13/clang/default.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  self = stdenv.mkDerivation ({
+  self = stdenv.mkDerivation (finalAttrs: {
     pname = "clang";
     inherit version;
 
@@ -84,6 +84,9 @@ let
       inherit libllvm;
       isClang = true;
       hardeningUnsupportedFlags = [ "fortify3" "zerocallusedregs" ];
+      hardeningUnsupportedFlagsByTargetPlatform = targetPlatform:
+        lib.optional (targetPlatform.isDarwin || !targetPlatform.isx86_64) "spectrev2"
+        ++ (finalAttrs.passthru.hardeningUnsupportedFlags or []);
     };
 
     meta = llvm_meta // {
diff --git a/pkgs/development/compilers/llvm/14/clang/default.nix b/pkgs/development/compilers/llvm/14/clang/default.nix
index 829edb15d600..f2c542566dc6 100644
--- a/pkgs/development/compilers/llvm/14/clang/default.nix
+++ b/pkgs/development/compilers/llvm/14/clang/default.nix
@@ -7,7 +7,7 @@
 }:
 
 let
-  self = stdenv.mkDerivation (rec {
+  self = stdenv.mkDerivation (finalAttrs: rec {
     pname = "clang";
     inherit version;
 
@@ -87,6 +87,9 @@ let
       inherit libllvm;
       isClang = true;
       hardeningUnsupportedFlags = [ "fortify3" "zerocallusedregs" ];
+      hardeningUnsupportedFlagsByTargetPlatform = targetPlatform:
+        lib.optional (targetPlatform.isDarwin || !targetPlatform.isx86_64) "spectrev2"
+        ++ (finalAttrs.passthru.hardeningUnsupportedFlags or []);
     };
 
     meta = llvm_meta // {
diff --git a/pkgs/development/compilers/llvm/15/clang/default.nix b/pkgs/development/compilers/llvm/15/clang/default.nix
index de789edaa9ff..9c711e819ab5 100644
--- a/pkgs/development/compilers/llvm/15/clang/default.nix
+++ b/pkgs/development/compilers/llvm/15/clang/default.nix
@@ -102,6 +102,7 @@ let
       ];
       hardeningUnsupportedFlagsByTargetPlatform = targetPlatform:
         lib.optional (!(targetPlatform.isx86_64 || targetPlatform.isAarch64)) "zerocallusedregs"
+        ++ lib.optional (targetPlatform.isDarwin || !targetPlatform.isx86_64) "spectrev2"
         ++ (finalAttrs.passthru.hardeningUnsupportedFlags or []);
     };
 
diff --git a/pkgs/development/compilers/llvm/16/clang/default.nix b/pkgs/development/compilers/llvm/16/clang/default.nix
index c5d9af356d9e..b336ee3e2175 100644
--- a/pkgs/development/compilers/llvm/16/clang/default.nix
+++ b/pkgs/development/compilers/llvm/16/clang/default.nix
@@ -96,6 +96,7 @@ let
       ];
       hardeningUnsupportedFlagsByTargetPlatform = targetPlatform:
         lib.optional (!(targetPlatform.isx86_64 || targetPlatform.isAarch64)) "zerocallusedregs"
+        ++ lib.optional (targetPlatform.isDarwin || !targetPlatform.isx86_64) "spectrev2"
         ++ (finalAttrs.passthru.hardeningUnsupportedFlags or []);
     };
 
diff --git a/pkgs/development/compilers/llvm/17/clang/default.nix b/pkgs/development/compilers/llvm/17/clang/default.nix
index f7922f3d9951..9dea7bd2410e 100644
--- a/pkgs/development/compilers/llvm/17/clang/default.nix
+++ b/pkgs/development/compilers/llvm/17/clang/default.nix
@@ -100,6 +100,7 @@ let
       ];
       hardeningUnsupportedFlagsByTargetPlatform = targetPlatform:
         lib.optional (!(targetPlatform.isx86_64 || targetPlatform.isAarch64)) "zerocallusedregs"
+        ++ lib.optional (targetPlatform.isDarwin || !targetPlatform.isx86_64) "spectrev2"
         ++ (finalAttrs.passthru.hardeningUnsupportedFlags or []);
     };
 
diff --git a/pkgs/development/compilers/llvm/9/clang/default.nix b/pkgs/development/compilers/llvm/9/clang/default.nix
index 37138b13bd4c..6585626e02a8 100644
--- a/pkgs/development/compilers/llvm/9/clang/default.nix
+++ b/pkgs/development/compilers/llvm/9/clang/default.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  self = stdenv.mkDerivation ({
+  self = stdenv.mkDerivation (finalAttrs: {
     pname = "clang";
     inherit version;
 
@@ -98,6 +98,9 @@ let
       inherit libllvm;
       isClang = true;
       hardeningUnsupportedFlags = [ "fortify3" "zerocallusedregs" ];
+      hardeningUnsupportedFlagsByTargetPlatform = targetPlatform:
+        lib.optional (targetPlatform.isDarwin || !targetPlatform.isx86_64) "spectrev2"
+        ++ (finalAttrs.passthru.hardeningUnsupportedFlags or []);
     };
 
     meta = llvm_meta // {
diff --git a/pkgs/development/compilers/llvm/git/clang/default.nix b/pkgs/development/compilers/llvm/git/clang/default.nix
index 1e777c6132e4..fec4784575b7 100644
--- a/pkgs/development/compilers/llvm/git/clang/default.nix
+++ b/pkgs/development/compilers/llvm/git/clang/default.nix
@@ -98,6 +98,7 @@ let
       ];
       hardeningUnsupportedFlagsByTargetPlatform = targetPlatform:
         lib.optional (!(targetPlatform.isx86_64 || targetPlatform.isAarch64)) "zerocallusedregs"
+        ++ lib.optional (targetPlatform.isDarwin || !targetPlatform.isx86_64) "spectrev2"
         ++ (finalAttrs.passthru.hardeningUnsupportedFlags or []);
     };
 
diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
index 3f7331461fea..b88fd3db6ee0 100644
--- a/pkgs/development/libraries/glibc/default.nix
+++ b/pkgs/development/libraries/glibc/default.nix
@@ -48,7 +48,7 @@ in
     # The pie, stackprotector and fortify hardening flags are autodetected by
     # glibc and enabled by default if supported. Setting it for every gcc
     # invocation does not work.
-    hardeningDisable = [ "fortify" "pie" "stackprotector" ];
+    hardeningDisable = [ "fortify" "pie" "spectrev2" "stackprotector" ];
 
     env = (previousAttrs.env or { }) // {
       NIX_CFLAGS_COMPILE = (previousAttrs.env.NIX_CFLAGS_COMPILE or "") + lib.concatStringsSep " "
diff --git a/pkgs/os-specific/linux/kexec-tools/default.nix b/pkgs/os-specific/linux/kexec-tools/default.nix
index 530fd767bb90..2247cb35d65f 100644
--- a/pkgs/os-specific/linux/kexec-tools/default.nix
+++ b/pkgs/os-specific/linux/kexec-tools/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  hardeningDisable = [ "format" "pic" "relro" "pie" ];
+  hardeningDisable = [ "format" "pic" "spectrev2" "relro" "pie" ];
 
   # Prevent kexec-tools from using uname to detect target, which is wrong in
   # cases like compiling for aarch32 on aarch64
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index c0b6694bfd4e..3263cf54dfad 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -328,7 +328,7 @@ in
               '';
               passthru = {
                 isFromBootstrapFiles = true;
-                hardeningUnsupportedFlags = [ "fortify3" "zerocallusedregs" ];
+                hardeningUnsupportedFlags = [ "fortify3" "spectrev2" "zerocallusedregs" ];
               };
             };
             clang-unwrapped = selfTools.libclang;
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 08cded664254..e01313eebf8c 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -118,6 +118,7 @@ let
     "pic"
     "pie"
     "relro"
+    "spectrev2"
     "stackprotector"
     "strictoverflow"
     "trivialautovarinit"
diff --git a/pkgs/stdenv/linux/bootstrap-tools-musl/default.nix b/pkgs/stdenv/linux/bootstrap-tools-musl/default.nix
index 6d2490acfa47..0c25b9076f1b 100644
--- a/pkgs/stdenv/linux/bootstrap-tools-musl/default.nix
+++ b/pkgs/stdenv/linux/bootstrap-tools-musl/default.nix
@@ -15,5 +15,5 @@ derivation ({
   langC = true;
   langCC = true;
   isGNU = true;
-  hardeningUnsupportedFlags = [ "fortify3" "zerocallusedregs" "trivialautovarinit" ];
+  hardeningUnsupportedFlags = [ "fortify3" "spectrev2" "zerocallusedregs" "trivialautovarinit" ];
 } // extraAttrs)
diff --git a/pkgs/stdenv/linux/bootstrap-tools/default.nix b/pkgs/stdenv/linux/bootstrap-tools/default.nix
index 6d2490acfa47..0c25b9076f1b 100644
--- a/pkgs/stdenv/linux/bootstrap-tools/default.nix
+++ b/pkgs/stdenv/linux/bootstrap-tools/default.nix
@@ -15,5 +15,5 @@ derivation ({
   langC = true;
   langCC = true;
   isGNU = true;
-  hardeningUnsupportedFlags = [ "fortify3" "zerocallusedregs" "trivialautovarinit" ];
+  hardeningUnsupportedFlags = [ "fortify3" "spectrev2" "zerocallusedregs" "trivialautovarinit" ];
 } // extraAttrs)
