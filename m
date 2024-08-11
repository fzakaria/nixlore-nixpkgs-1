From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] cc-wrapper: add support for ibt hardening flag on aarch64
Date: Sun, 11 Aug 2024 11:30:54 +0000
Message-ID: <333895.patch.15a8f97c90ae@nixpkgs.nixlore.dev>
In-Reply-To: <333895@nixpkgs.nixlore.dev>
References: <333895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333895/commits/15a8f97c90ae8bb59c41328b790e432ec702ac79
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

despite the feature being known as "bti" (Branch Target
Identification) on aarch64, using "ibt" (Indirect Branch
Tracking, intel's preferred term) as the hardening flag
name because bti has an unfortunate acronym collision with
Branch Target Injection, a spectre variant.
---
 .../manual/release-notes/rl-2411.section.md   |  2 ++
 .../build-support/cc-wrapper/add-hardening.sh | 19 +++++++++++++++++--
 pkgs/development/compilers/gcc/default.nix    |  1 +
 .../compilers/llvm/common/clang/default.nix   |  5 +++++
 pkgs/stdenv/darwin/default.nix                |  1 +
 pkgs/stdenv/generic/make-derivation.nix       |  1 +
 pkgs/stdenv/linux/bootstrap-tools/glibc.nix   |  1 +
 pkgs/stdenv/linux/bootstrap-tools/musl.nix    |  1 +
 pkgs/top-level/stage.nix                      |  1 +
 9 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 1f2b0795208b..9e41c201b230 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -332,6 +332,8 @@
 
 - `lib.misc.mapAttrsFlatten` is now formally deprecated and will be removed in future releases; use the identical [`lib.attrsets.mapAttrsToList`](https://nixos.org/manual/nixpkgs/unstable#function-library-lib.attrsets.mapAttrsToList) instead.
 
+- The `ibt` hardening flag has been added, though disabled by default.
+
 - `nixosTests` now provide a working IPv6 setup for VLAN 1 by default.
 
 - To facilitate dependency injection, the `imgui` package now builds a static archive using vcpkg' CMake rules.
diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
index 4440d99ccaba..cd27086397b2 100644
--- a/pkgs/build-support/cc-wrapper/add-hardening.sh
+++ b/pkgs/build-support/cc-wrapper/add-hardening.sh
@@ -32,7 +32,7 @@ if [[ -n "${hardeningEnableMap[fortify3]-}" ]]; then
 fi
 
 if (( "${NIX_DEBUG:-0}" >= 1 )); then
-  declare -a allHardeningFlags=(fortify fortify3 shadowstack stackprotector stackclashprotection pacret pie pic strictoverflow format trivialautovarinit zerocallusedregs)
+  declare -a allHardeningFlags=(fortify fortify3 shadowstack stackprotector stackclashprotection pacret ibt pie pic strictoverflow format trivialautovarinit zerocallusedregs)
   declare -A hardeningDisableMap=()
 
   # Determine which flags were effectively disabled so we can report below.
@@ -81,7 +81,22 @@ for flag in "${!hardeningEnableMap[@]}"; do
       ;;
     pacret)
       if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling pacret >&2; fi
-      hardeningCFlagsBefore+=('-mbranch-protection=pac-ret')
+      # helpfully, multiple uses of -mbranch-protection= aren't composed, so if
+      # both pac-ret and ibt are to be enabled, we need to handle them together.
+      if [[ -n "${hardeningEnableMap[ibt]-}" ]] ; then
+        if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling ibt >&2; fi
+        hardeningCFlagsBefore+=('-mbranch-protection=standard')
+      else
+        hardeningCFlagsBefore+=('-mbranch-protection=pac-ret')
+      fi
+      ;;
+    ibt)
+      if [[ -z "${hardeningEnableMap[pacret]-}" ]] ; then
+        if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling ibt >&2; fi
+        hardeningCFlagsBefore+=('-mbranch-protection=bti')
+
+        # else bti will be enabled during the handling of pacret
+      fi
       ;;
     stackprotector)
       if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling stackprotector >&2; fi
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 2b806301bd1c..4c4b7c5eeb64 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -442,6 +442,7 @@ pipe ((callFile ./common/builder.nix {}) ({
         && targetPlatform.libc == "glibc"
       )) "shadowstack"
       ++ optional (!(atLeast9 && targetPlatform.isLinux && targetPlatform.isAarch64)) "pacret"
+      ++ optional (!(atLeast9 && targetPlatform.isLinux && targetPlatform.isAarch64)) "ibt"
       ++ optionals (langFortran) [ "fortify" "format" ];
   };
 
diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index 5a6d775804b6..7ef9e1704f79 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -148,6 +148,11 @@ let
           || !targetPlatform.isAarch64
           || !targetPlatform.isLinux
         ) "pacret"
+        ++ lib.optional (
+          (lib.versionOlder release_version "8")
+          || !targetPlatform.isAarch64
+          || !targetPlatform.isLinux
+        ) "ibt"
         ++ lib.optional (
           (lib.versionOlder release_version "11")
           || (targetPlatform.isAarch64 && (lib.versionOlder release_version "18.1"))
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 57e4a9c4987f..e152dce3680c 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -434,6 +434,7 @@ in
                 hardeningUnsupportedFlags = [
                   "fortify3"
                   "shadowstack"
+                  "ibt"
                   "stackclashprotection"
                   "zerocallusedregs"
                 ];
diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 3068ad726658..faf22d1dceb1 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -116,6 +116,7 @@ let
     "fortify"
     "fortify3"
     "shadowstack"
+    "ibt"
     "pacret"
     "pic"
     "pie"
diff --git a/pkgs/stdenv/linux/bootstrap-tools/glibc.nix b/pkgs/stdenv/linux/bootstrap-tools/glibc.nix
index a4cc15fb4e0d..efb4f62f58a9 100644
--- a/pkgs/stdenv/linux/bootstrap-tools/glibc.nix
+++ b/pkgs/stdenv/linux/bootstrap-tools/glibc.nix
@@ -27,6 +27,7 @@ derivation (
     hardeningUnsupportedFlags = [
       "fortify3"
       "shadowstack"
+      "ibt"
       "pacret"
       "stackclashprotection"
       "trivialautovarinit"
diff --git a/pkgs/stdenv/linux/bootstrap-tools/musl.nix b/pkgs/stdenv/linux/bootstrap-tools/musl.nix
index cc892451b62e..590bd08927ce 100644
--- a/pkgs/stdenv/linux/bootstrap-tools/musl.nix
+++ b/pkgs/stdenv/linux/bootstrap-tools/musl.nix
@@ -27,6 +27,7 @@ derivation (
     hardeningUnsupportedFlags = [
       "fortify3"
       "shadowstack"
+      "ibt"
       "pacret"
       "zerocallusedregs"
       "trivialautovarinit"
diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
index 956f194ffd56..94c8b6ac285e 100644
--- a/pkgs/top-level/stage.nix
+++ b/pkgs/top-level/stage.nix
@@ -323,6 +323,7 @@ let
           stdenv = super'.withDefaultHardeningFlags (
             super'.stdenv.cc.defaultHardeningFlags ++ [
               "shadowstack"
+              "ibt"
               "pacret"
               "stackclashprotection"
               "trivialautovarinit"
