From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/44] nixos/services.corosync: remove `with lib;`
Date: Sun, 18 Aug 2024 17:18:04 +0000
Message-ID: <335647.patch.ddcd8d565e60@nixpkgs.nixlore.dev>
In-Reply-To: <335647@nixpkgs.nixlore.dev>
References: <335647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/335647/commits/ddcd8d565e60aaa7357f4aa148e05b6b4eedc8f3
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/cluster/corosync/default.nix     | 32 +++++++++----------
 1 file changed, 15 insertions(+), 17 deletions(-)

diff --git a/nixos/modules/services/cluster/corosync/default.nix b/nixos/modules/services/cluster/corosync/default.nix
index cf3448620a5d..d79ee832ff73 100644
--- a/nixos/modules/services/cluster/corosync/default.nix
+++ b/nixos/modules/services/cluster/corosync/default.nix
@@ -1,42 +1,40 @@
 { config, lib, pkgs, ... }:
-
-with lib;
 let
   cfg = config.services.corosync;
 in
 {
   # interface
   options.services.corosync = {
-    enable = mkEnableOption "corosync";
+    enable = lib.mkEnableOption "corosync";
 
-    package = mkPackageOption pkgs "corosync" { };
+    package = lib.mkPackageOption pkgs "corosync" { };
 
-    clusterName = mkOption {
-      type = types.str;
+    clusterName = lib.mkOption {
+      type = lib.types.str;
       default = "nixcluster";
       description = "Name of the corosync cluster.";
     };
 
-    extraOptions = mkOption {
-      type = with types; listOf str;
+    extraOptions = lib.mkOption {
+      type = with lib.types; listOf str;
       default = [];
       description = "Additional options with which to start corosync.";
     };
 
-    nodelist = mkOption {
+    nodelist = lib.mkOption {
       description = "Corosync nodelist: all cluster members.";
       default = [];
-      type = with types; listOf (submodule {
+      type = with lib.types; listOf (submodule {
         options = {
-          nodeid = mkOption {
+          nodeid = lib.mkOption {
             type = int;
             description = "Node ID number";
           };
-          name = mkOption {
+          name = lib.mkOption {
             type = str;
             description = "Node name";
           };
-          ring_addrs = mkOption {
+          ring_addrs = lib.mkOption {
             type = listOf str;
             description = "List of addresses, one for each ring.";
           };
@@ -46,7 +44,7 @@ in
   };
 
   # implementation
-  config = mkIf cfg.enable {
+  config = lib.mkIf cfg.enable {
     environment.systemPackages = [ cfg.package ];
 
     environment.etc."corosync/corosync.conf".text = ''
@@ -58,11 +56,11 @@ in
       }
 
       nodelist {
-        ${concatMapStrings ({ nodeid, name, ring_addrs }: ''
+        ${lib.concatMapStrings ({ nodeid, name, ring_addrs }: ''
           node {
             nodeid: ${toString nodeid}
             name: ${name}
-            ${concatStrings (imap0 (i: addr: ''
+            ${lib.concatStrings (lib.imap0 (i: addr: ''
               ring${toString i}_addr: ${addr}
             '') ring_addrs)}
           }
@@ -73,7 +71,7 @@ in
         # only corosync_votequorum is supported
         provider: corosync_votequorum
         wait_for_all: 0
-        ${optionalString (builtins.length cfg.nodelist < 3) ''
+        ${lib.optionalString (builtins.length cfg.nodelist < 3) ''
           two_node: 1
         ''}
       }
