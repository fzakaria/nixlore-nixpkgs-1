From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/48] nixos/networking.ucarp: remove `with lib;`
Date: Mon, 02 Dec 2024 23:49:25 +0000
Message-ID: <361257.patch.9114a3275b90@nixpkgs.nixlore.dev>
In-Reply-To: <361257@nixpkgs.nixlore.dev>
References: <361257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361257/commits/9114a3275b90c697689260c65c8ea54e8bcef559
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ucarp.nix | 91 ++++++++++-----------
 1 file changed, 44 insertions(+), 47 deletions(-)

diff --git a/nixos/modules/services/networking/ucarp.nix b/nixos/modules/services/networking/ucarp.nix
index dca99da263a8..6d62d71f6cc5 100644
--- a/nixos/modules/services/networking/ucarp.nix
+++ b/nixos/modules/services/networking/ucarp.nix
@@ -1,11 +1,8 @@
 { config, lib, pkgs, ... }:
-
-with lib;
-
 let
   cfg = config.networking.ucarp;
 
-  ucarpExec = concatStringsSep " " (
+  ucarpExec = lib.concatStringsSep " " (
     [
       "${cfg.package}/bin/ucarp"
       "--interface=${cfg.interface}"
@@ -19,42 +16,42 @@ let
       "--downscript=${cfg.downscript}"
       "--deadratio=${toString cfg.deadratio}"
     ]
-    ++ (optional cfg.preempt "--preempt")
-    ++ (optional cfg.neutral "--neutral")
-    ++ (optional cfg.shutdown "--shutdown")
-    ++ (optional cfg.ignoreIfState "--ignoreifstate")
-    ++ (optional cfg.noMcast "--nomcast")
-    ++ (optional (cfg.extraParam != null) "--xparam=${cfg.extraParam}")
+    ++ (lib.optional cfg.preempt "--preempt")
+    ++ (lib.optional cfg.neutral "--neutral")
+    ++ (lib.optional cfg.shutdown "--shutdown")
+    ++ (lib.optional cfg.ignoreIfState "--ignoreifstate")
+    ++ (lib.optional cfg.noMcast "--nomcast")
+    ++ (lib.optional (cfg.extraParam != null) "--xparam=${cfg.extraParam}")
   );
 in {
   options.networking.ucarp = {
-    enable = mkEnableOption "ucarp, userspace implementation of CARP";
+    enable = lib.mkEnableOption "ucarp, userspace implementation of CARP";
 
-    interface = mkOption {
-      type = types.str;
+    interface = lib.mkOption {
+      type = lib.types.str;
       description = "Network interface to bind to.";
       example = "eth0";
     };
 
-    srcIp = mkOption {
-      type = types.str;
+    srcIp = lib.mkOption {
+      type = lib.types.str;
       description = "Source (real) IP address of this host.";
     };
 
-    vhId = mkOption {
-      type = types.ints.between 1 255;
+    vhId = lib.mkOption {
+      type = lib.types.ints.between 1 255;
       description = "Virtual IP identifier shared between CARP hosts.";
       example = 1;
     };
 
-    passwordFile = mkOption {
-      type = types.str;
+    passwordFile = lib.mkOption {
+      type = lib.types.str;
       description = "File containing shared password between CARP hosts.";
       example = "/run/keys/ucarp-password";
     };
 
-    preempt = mkOption {
-      type = types.bool;
+    preempt = lib.mkOption {
+      type = lib.types.bool;
       description = ''
         Enable preemptive failover.
         Thus, this host becomes the CARP master as soon as possible.
@@ -62,36 +59,36 @@ in {
       default = false;
     };
 
-    neutral = mkOption {
-      type = types.bool;
+    neutral = lib.mkOption {
+      type = lib.types.bool;
       description = "Do not run downscript at start if the host is the backup.";
       default = false;
     };
 
-    addr = mkOption {
-      type = types.str;
+    addr = lib.mkOption {
+      type = lib.types.str;
       description = "Virtual shared IP address.";
     };
 
-    advBase = mkOption {
-      type = types.ints.unsigned;
+    advBase = lib.mkOption {
+      type = lib.types.ints.unsigned;
       description = "Advertisement frequency in seconds.";
       default = 1;
     };
 
-    advSkew = mkOption {
-      type = types.ints.unsigned;
+    advSkew = lib.mkOption {
+      type = lib.types.ints.unsigned;
       description = "Advertisement skew in seconds.";
       default = 0;
     };
 
-    upscript = mkOption {
-      type = types.path;
+    upscript = lib.mkOption {
+      type = lib.types.path;
       description = ''
         Command to run after become master, the interface name, virtual address
         and optional extra parameters are passed as arguments.
       '';
-      example = literalExpression ''
+      example = lib.literalExpression ''
         pkgs.writeScript "upscript" '''
           #!/bin/sh
           ''${pkgs.iproute2}/bin/ip addr add "$2"/24 dev "$1"
@@ -99,13 +96,13 @@ in {
       '';
     };
 
-    downscript = mkOption {
-      type = types.path;
+    downscript = lib.mkOption {
+      type = lib.types.path;
       description = ''
         Command to run after become backup, the interface name, virtual address
         and optional extra parameters are passed as arguments.
       '';
-      example = literalExpression ''
+      example = lib.literalExpression ''
         pkgs.writeScript "downscript" '''
           #!/bin/sh
           ''${pkgs.iproute2}/bin/ip addr del "$2"/24 dev "$1"
@@ -113,37 +110,37 @@ in {
       '';
     };
 
-    deadratio = mkOption {
-      type = types.ints.unsigned;
+    deadratio = lib.mkOption {
+      type = lib.types.ints.unsigned;
       description = "Ratio to consider a host as dead.";
       default = 3;
     };
 
-    shutdown = mkOption {
-      type = types.bool;
+    shutdown = lib.mkOption {
+      type = lib.types.bool;
       description = "Call downscript at exit.";
       default = false;
     };
 
-    ignoreIfState = mkOption {
-      type = types.bool;
+    ignoreIfState = lib.mkOption {
+      type = lib.types.bool;
       description = "Ignore interface state, e.g., down or no carrier.";
       default = false;
     };
 
-    noMcast = mkOption {
-      type = types.bool;
+    noMcast = lib.mkOption {
+      type = lib.types.bool;
       description = "Use broadcast instead of multicast advertisements.";
       default = false;
     };
 
-    extraParam = mkOption {
-      type = types.nullOr types.str;
+    extraParam = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
       description = "Extra parameter to pass to the up/down scripts.";
       default = null;
     };
 
-    package = mkPackageOption pkgs "ucarp" {
+    package = lib.mkPackageOption pkgs "ucarp" {
       extraDescription = ''
         Please note that the default package, pkgs.ucarp, has not received any
         upstream updates for a long time and can be considered as unmaintained.
@@ -151,7 +148,7 @@ in {
     };
   };
 
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     systemd.services.ucarp = {
       description = "ucarp, userspace implementation of CARP";
 
