From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] cc-wrapper: add support for ibt hardening flag on x86_64
Date: Sun, 11 Aug 2024 11:30:57 +0000
Message-ID: <333895.patch.2c99fc81b435@nixpkgs.nixlore.dev>
In-Reply-To: <333895@nixpkgs.nixlore.dev>
References: <333895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/333895/commits/2c99fc81b435e07eaa699af9b19675556ed3811b
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/cc-wrapper/add-hardening.sh | 27 +++++++++++++++----
 pkgs/build-support/cc-wrapper/default.nix     |  1 +
 pkgs/development/compilers/gcc/default.nix    |  7 ++++-
 .../compilers/llvm/common/clang/default.nix   |  5 ++--
 4 files changed, 32 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/add-hardening.sh b/pkgs/build-support/cc-wrapper/add-hardening.sh
index cd27086397b2..e4f2a183ecd2 100644
--- a/pkgs/build-support/cc-wrapper/add-hardening.sh
+++ b/pkgs/build-support/cc-wrapper/add-hardening.sh
@@ -77,7 +77,15 @@ for flag in "${!hardeningEnableMap[@]}"; do
       ;;
     shadowstack)
       if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling shadowstack >&2; fi
-      hardeningCFlagsBefore+=('-fcf-protection=return')
+      # helpfully, and despite the suggestions of the documentation, multiple
+      # uses of -fcf-protection don't appear to be composed, so if both shadowstack
+      # and ibt are to be enabled, we need to handle them together.
+      if [[ -n "${hardeningEnableMap[ibt]-}" ]] ; then
+        if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling ibt >&2; fi
+        hardeningCFlagsBefore+=('-fcf-protection=full')
+      else
+        hardeningCFlagsBefore+=('-fcf-protection=return')
+      fi
       ;;
     pacret)
       if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling pacret >&2; fi
@@ -91,11 +99,20 @@ for flag in "${!hardeningEnableMap[@]}"; do
       fi
       ;;
     ibt)
-      if [[ -z "${hardeningEnableMap[pacret]-}" ]] ; then
-        if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling ibt >&2; fi
-        hardeningCFlagsBefore+=('-mbranch-protection=bti')
+      if (( @isMBranchProtectionTarget@ )) ; then
+        if [[ -z "${hardeningEnableMap[pacret]-}" ]] ; then
+          if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling ibt >&2; fi
+          hardeningCFlagsBefore+=('-mbranch-protection=bti')
+
+          # else bti will be enabled during the handling of pacret
+        fi
+      else
+        if [[ -z "${hardeningEnableMap[shadowstack]-}" ]] ; then
+          if (( "${NIX_DEBUG:-0}" >= 1 )); then echo HARDENING: enabling ibt >&2; fi
+          hardeningCFlagsBefore+=('-fcf-protection=branch')
 
-        # else bti will be enabled during the handling of pacret
+          # else ibt will be enabled during the handling of shadowstack
+        fi
       fi
       ;;
     stackprotector)
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 542accd8fa11..85150be598a1 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -745,6 +745,7 @@ stdenvNoCC.mkDerivation {
     inherit libc_bin libc_dev libc_lib;
     inherit darwinPlatformForCC darwinMinVersion darwinMinVersionVariable;
     default_hardening_flags_str = builtins.toString defaultHardeningFlags;
+    isMBranchProtectionTarget = targetPlatform.isAarch64;
   };
 
   meta =
diff --git a/pkgs/development/compilers/gcc/default.nix b/pkgs/development/compilers/gcc/default.nix
index 4c4b7c5eeb64..65665e666f72 100644
--- a/pkgs/development/compilers/gcc/default.nix
+++ b/pkgs/development/compilers/gcc/default.nix
@@ -442,7 +442,12 @@ pipe ((callFile ./common/builder.nix {}) ({
         && targetPlatform.libc == "glibc"
       )) "shadowstack"
       ++ optional (!(atLeast9 && targetPlatform.isLinux && targetPlatform.isAarch64)) "pacret"
-      ++ optional (!(atLeast9 && targetPlatform.isLinux && targetPlatform.isAarch64)) "ibt"
+      ++ optional (
+        (!atLeast8)
+        || (targetPlatform.isAarch64 && !atLeast9)
+        || !(targetPlatform.isAarch64 || targetPlatform.isx86_64)
+        || !targetPlatform.isLinux
+      ) "ibt"
       ++ optionals (langFortran) [ "fortify" "format" ];
   };
 
diff --git a/pkgs/development/compilers/llvm/common/clang/default.nix b/pkgs/development/compilers/llvm/common/clang/default.nix
index 7ef9e1704f79..8129849dafec 100644
--- a/pkgs/development/compilers/llvm/common/clang/default.nix
+++ b/pkgs/development/compilers/llvm/common/clang/default.nix
@@ -149,8 +149,9 @@ let
           || !targetPlatform.isLinux
         ) "pacret"
         ++ lib.optional (
-          (lib.versionOlder release_version "8")
-          || !targetPlatform.isAarch64
+          (lib.versionOlder release_version "7")
+          || (targetPlatform.isAarch64 && (lib.versionOlder release_version "8"))
+          || !(targetPlatform.isAarch64 || targetPlatform.isx86_64)
           || !targetPlatform.isLinux
         ) "ibt"
         ++ lib.optional (
