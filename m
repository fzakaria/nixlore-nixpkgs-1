From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] cc-wrapper: add support for hardbackedgecfi hardening flag on x86_64 and aarch64
Date: Mon, 17 Jun 2024 19:17:20 +0000
Message-ID: <320597.patch.55dbe170007a@nixpkgs.nixlore.dev>
In-Reply-To: <320597@nixpkgs.nixlore.dev>
References: <320597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/320597/commits/55dbe170007a098fabfe350a98205ed4fc500862
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/add-hardening.sh         | 10 +++++++++-
 pkgs/build-support/cc-wrapper/default.nix              |  1 +
 pkgs/development/compilers/gcc/default.nix             |  4 ++++
 .../compilers/llvm/common/clang/default.nix            |  6 ++++++
 pkgs/stdenv/darwin/default.nix                         |  1 +
 pkgs/stdenv/generic/make-derivation.nix                |  1 +
 pkgs/stdenv/linux/bootstrap-tools/default.nix          |  1 +
 pkgs/top-level/stage.nix                               |  1 +
 8 files changed, 24 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
index 0dca3b3347e5..da649fcaa6af 100644
--- a/pkgs/build-support/cc-wrapper/add-hardening.sh
+++ b/pkgs/build-support/cc-wrapper/add-hardening.sh
@@ -32,7 +32,7 @@ if [[ -n "${hardeningEnableMap[fortify3]-}" ]]; then
 fi
 
 if (( "${NIX_DEBUG:-0}" >= 1 )); then
-  declare -a allHardeningFlags=(fortify fortify3 stackprotector stackclashprotection pie pic strictoverflow format trivialautovarinit zerocallusedregs)
+  declare -a allHardeningFlags=(fortify fortify3 hardbackedgecfi stackprotector stackclashprotection pie pic strictoverflow format trivialautovarinit zerocallusedregs)
   declare -A hardeningDisableMap=()
 
   # Determine which flags were effectively disabled so we can report below.
@@ -75,6 +75,14 @@ for flag in "${!hardeningEnableMap[@]}"; do
           ;;
       esac
       ;;
+    hardbackedgecfi)
+      if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling hardbackedgecfi >&2; fi
+      if (( @isPacRetTarget@ )); then
+        hardeningCFlagsBefore+=('-mbranch-protection=pac-ret')
+      else
+        hardeningCFlagsBefore+=('-fcf-protection=return')
+      fi
+      ;;
     stackprotector)
       if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling stackprotector >&2; fi
       hardeningCFlagsBefore+=('-fstack-protector-strong' '--param' 'ssp-buffer-size=4')
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 4adc1dcb1f8d..006fdffbc5a8 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -752,6 +752,7 @@ stdenvNoCC.mkDerivation {
     inherit libc_bin libc_dev libc_lib;
     inherit darwinPlatformForCC darwinMinVersion darwinMinVersionVariable;
     default_hardening_flags_str = builtins.toString defaultHardeningFlags;
+    isPacRetTarget = targetPlatform.isAarch64;
   };
 
   meta =
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 5eb92fd701da..28f549f395ec 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -430,6 +430,10 @@ pipe ((callFile ./common/builder.nix {}) ({
       ) "stackclashprotection"
       ++ optional (!atLeast11) "zerocallusedregs"
       ++ optionals (!atLeast12) [ "fortify3" "trivialautovarinit" ]
+      ++ optional (!(
+        (atLeast8 && targetPlatform.isLinux && targetPlatform.isx86_64)
+        || (atLeast9 && targetPlatform.isLinux && targetPlatform.isAarch64)
+      )) "hardbackedgecfi"
       ++ optionals (langFortran) [ "fortify" "format" ];
   };
 
diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index 202c626da89f..61b9ff61a666 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -136,6 +136,12 @@ let
       isClang = true;
       hardeningUnsupportedFlagsByTargetPlatform = targetPlatform:
         [ "fortify3" ]
+        ++ lib.optional (
+          (targetPlatform.isx86_64 && (lib.versionOlder release_version "7"))
+          || (targetPlatform.isAarch64 && (lib.versionOlder release_version "8"))
+          || !targetPlatform.isLinux
+          || !(targetPlatform.isx86_64 || targetPlatform.isAarch64)
+        ) "hardbackedgecfi"
         ++ lib.optional (
           (lib.versionOlder release_version "11")
           || (targetPlatform.isAarch64 && (lib.versionOlder release_version "18.1"))
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 787c48898ac6..24b1f2829d80 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -329,6 +329,7 @@ in
                 isFromBootstrapFiles = true;
                 hardeningUnsupportedFlags = [
                   "fortify3"
+                  "hardbackedgecfi"
                   "stackclashprotection"
                   "zerocallusedregs"
                 ];
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index f03c68a4c5cb..8ee7ef836134 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -115,6 +115,7 @@ let
     "format"
     "fortify"
     "fortify3"
+    "hardbackedgecfi"
     "pic"
     "pie"
     "relro"
diff --git a/pkgs/stdenv/linux/bootstrap-tools/default.nix b/pkgs/stdenv/linux/bootstrap-tools/default.nix
index 4450679983ff..4f9d85f0c051 100644
--- a/pkgs/stdenv/linux/bootstrap-tools/default.nix
+++ b/pkgs/stdenv/linux/bootstrap-tools/default.nix
@@ -17,6 +17,7 @@ derivation ({
   isGNU = true;
   hardeningUnsupportedFlags = [
     "fortify3"
+    "hardbackedgecfi"
     "stackclashprotection"
     "trivialautovarinit"
     "zerocallusedregs"
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index b0c7ec03827b..ce1dd55a3d89 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -292,6 +292,7 @@ let
           pkgsExtraHardening = super';
           stdenv = super'.withDefaultHardeningFlags (
             super'.stdenv.cc.defaultHardeningFlags ++ [
+              "hardbackedgecfi"
               "stackclashprotection"
               "trivialautovarinit"
             ]
