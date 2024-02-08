From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] partially revert #269551
Date: Thu, 08 Feb 2024 13:02:44 +0000
Message-ID: <287246.patch.a98e860f86c4@nixpkgs.nixlore.dev>
In-Reply-To: <287246@nixpkgs.nixlore.dev>
References: <287246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287246/commits/a98e860f86c47d66f4e96bf015a85c85dbbad82c
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Remove the `environment.ldso32` option until it can be better thought
out.

The option creates a new instance of nixpkgs and doesn't work on all
architectures.

Fixes:

    error: i686 Linux package set can only be used with the x86 family.
---
 nixos/modules/config/ldso.nix    | 31 ++++---------------------------
 nixos/modules/config/stub-ld.nix |  4 ----
 nixos/tests/stub-ld.nix          | 15 ---------------
 3 files changed, 4 insertions(+), 46 deletions(-)

diff --git a/nixos/modules/config/ldso.nix b/nixos/modules/config/ldso.nix
index 72ae3958d886..4efeaf651eb0 100644
--- a/nixos/modules/config/ldso.nix
+++ b/nixos/modules/config/ldso.nix
@@ -5,11 +5,11 @@ let
 
   libDir = pkgs.stdenv.hostPlatform.libDir;
   ldsoBasename = builtins.unsafeDiscardStringContext (last (splitString "/" pkgs.stdenv.cc.bintools.dynamicLinker));
-
-  pkgs32 = pkgs.pkgsi686Linux;
-  libDir32 = pkgs32.stdenv.hostPlatform.libDir;
-  ldsoBasename32 = builtins.unsafeDiscardStringContext (last (splitString "/" pkgs32.stdenv.cc.bintools.dynamicLinker));
 in {
+  imports = [
+    (lib.mkRemovedOptionModule ["environment" "ldso32"] "removed as it didn't work on all architectures")
+  ];
+
   options = {
     environment.ldso = mkOption {
       type = types.nullOr types.path;
@@ -18,25 +18,9 @@ in {
         The executable to link into the normal FHS location of the ELF loader.
       '';
     };
-
-    environment.ldso32 = mkOption {
-      type = types.nullOr types.path;
-      default = null;
-      description = mdDoc ''
-        The executable to link into the normal FHS location of the 32-bit ELF loader.
-
-        This currently only works on x86_64 architectures.
-      '';
-    };
   };
 
   config = {
-    assertions = [
-      { assertion = isNull config.environment.ldso32 || pkgs.stdenv.isx86_64;
-        message = "Option environment.ldso32 currently only works on x86_64.";
-      }
-    ];
-
     systemd.tmpfiles.rules = (
       if isNull config.environment.ldso then [
         "r /${libDir}/${ldsoBasename} - - - - -"
@@ -44,13 +28,6 @@ in {
         "d /${libDir} 0755 root root - -"
         "L+ /${libDir}/${ldsoBasename} - - - - ${config.environment.ldso}"
       ]
-    ) ++ optionals pkgs.stdenv.isx86_64 (
-      if isNull config.environment.ldso32 then [
-        "r /${libDir32}/${ldsoBasename32} - - - - -"
-      ] else [
-        "d /${libDir32} 0755 root root - -"
-        "L+ /${libDir32}/${ldsoBasename32} - - - - ${config.environment.ldso32}"
-      ]
     );
   };
 
diff --git a/nixos/modules/config/stub-ld.nix b/nixos/modules/config/stub-ld.nix
index 14c07466d061..b013e24e22a4 100644
--- a/nixos/modules/config/stub-ld.nix
+++ b/nixos/modules/config/stub-ld.nix
@@ -27,10 +27,7 @@ let
     $CC -Os main.c -o $out
   '';
 
-  pkgs32 = pkgs.pkgsi686Linux;
-
   stub-ld = stub-ld-for pkgs message;
-  stub-ld32 = stub-ld-for pkgs32 message;
 in {
   options = {
     environment.stub-ld = {
@@ -49,7 +46,6 @@ in {
 
   config = mkIf cfg.enable {
     environment.ldso = mkDefault stub-ld;
-    environment.ldso32 = mkIf pkgs.stdenv.isx86_64 (mkDefault stub-ld32);
   };
 
   meta.maintainers = with lib.maintainers; [ tejing ];
diff --git a/nixos/tests/stub-ld.nix b/nixos/tests/stub-ld.nix
index 25161301741b..7b16ed7b7348 100644
--- a/nixos/tests/stub-ld.nix
+++ b/nixos/tests/stub-ld.nix
@@ -18,12 +18,6 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
     libDir = pkgs.stdenv.hostPlatform.libDir;
     ldsoBasename = lib.last (lib.splitString "/" pkgs.stdenv.cc.bintools.dynamicLinker);
 
-    check32 = pkgs.stdenv.isx86_64;
-    pkgs32 = pkgs.pkgsi686Linux;
-
-    libDir32 = pkgs32.stdenv.hostPlatform.libDir;
-    ldsoBasename32 = lib.last (lib.splitString "/" pkgs32.stdenv.cc.bintools.dynamicLinker);
-
     test-exec = builtins.mapAttrs (n: v: pkgs.runCommand "test-exec-${n}" { src = pkgs.fetchurl v; } "mkdir -p $out;cd $out;tar -xzf $src") {
       x86_64-linux.url = "https://github.com/rustic-rs/rustic/releases/download/v0.6.1/rustic-v0.6.1-x86_64-unknown-linux-gnu.tar.gz";
       x86_64-linux.hash = "sha256-3zySzx8MKFprMOi++yr2ZGASE0aRfXHQuG3SN+kWUCI=";
@@ -33,8 +27,6 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
       aarch64-linux.hash = "sha256-hnldbd2cctQIAhIKoEZLIWY8H3jiFBClkNy2UlyyvAs=";
     };
     exec-name = "rustic";
-
-    if32 = pythonStatement: if check32 then pythonStatement else "pass";
   in
     ''
       machine.start()
@@ -42,32 +34,25 @@ import ./make-test-python.nix ({ lib, pkgs, ... }: {
 
       with subtest("Check for stub (enabled, initial)"):
           machine.succeed('test -L /${libDir}/${ldsoBasename}')
-          ${if32 "machine.succeed('test -L /${libDir32}/${ldsoBasename32}')"}
 
       with subtest("Try FHS executable"):
           machine.copy_from_host('${test-exec.${pkgs.system}}','test-exec')
           machine.succeed('if test-exec/${exec-name} 2>outfile; then false; else [ $? -eq 127 ];fi')
           machine.succeed('grep -qi nixos outfile')
-          ${if32 "machine.copy_from_host('${test-exec.${pkgs32.system}}','test-exec32')"}
-          ${if32 "machine.succeed('if test-exec32/${exec-name} 2>outfile32; then false; else [ $? -eq 127 ];fi')"}
-          ${if32 "machine.succeed('grep -qi nixos outfile32')"}
 
       with subtest("Disable stub"):
           machine.succeed("/run/booted-system/specialisation/nostub/bin/switch-to-configuration test")
 
       with subtest("Check for stub (disabled)"):
           machine.fail('test -e /${libDir}/${ldsoBasename}')
-          ${if32 "machine.fail('test -e /${libDir32}/${ldsoBasename32}')"}
 
       with subtest("Create file in stub location (to be overwritten)"):
           machine.succeed('mkdir -p /${libDir};touch /${libDir}/${ldsoBasename}')
-          ${if32 "machine.succeed('mkdir -p /${libDir32};touch /${libDir32}/${ldsoBasename32}')"}
 
       with subtest("Re-enable stub"):
           machine.succeed("/run/booted-system/bin/switch-to-configuration test")
 
       with subtest("Check for stub (enabled, final)"):
           machine.succeed('test -L /${libDir}/${ldsoBasename}')
-          ${if32 "machine.succeed('test -L /${libDir32}/${ldsoBasename32}')"}
     '';
 })
