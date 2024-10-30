From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/zfs: teach to override devNodes per pool
Date: Wed, 30 Oct 2024 14:39:28 +0000
Message-ID: <352393.patch.0f69b960b8c6@nixpkgs.nixlore.dev>
In-Reply-To: <352393@nixpkgs.nixlore.dev>
References: <352393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/352393/commits/0f69b960b8c665ae26555f925c6219aea36e2b68
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This may be useful if some pools use LUKS or some other intermediate
layer, while others do not.
---
 nixos/modules/tasks/filesystems/zfs.nix | 31 ++++++++++++++++++++-----
 1 file changed, 25 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/tasks/filesystems/zfs.nix b/nixos/modules/tasks/filesystems/zfs.nix
index d50b43b3777b..739b24c86d94 100644
--- a/nixos/modules/tasks/filesystems/zfs.nix
+++ b/nixos/modules/tasks/filesystems/zfs.nix
@@ -1,4 +1,4 @@
-{ config, lib, pkgs, utils, ... }:
+{ config, lib, options, pkgs, utils, ... }:
 #
 # TODO: zfs tunables
 
@@ -56,7 +56,9 @@ let
   # sufficient amount of time has passed that we can assume it won't be. In the
   # latter case it makes one last attempt at importing, allowing the system to
   # (eventually) boot even with a degraded pool.
-  importLib = {zpoolCmd, awkCmd, cfgZfs}: ''
+  importLib = {zpoolCmd, awkCmd, pool}: let
+    devNodes = if pool != null && cfgZfs.pools ? ${pool} then cfgZfs.pools.${pool}.devNodes else cfgZfs.devNodes;
+  in ''
     # shellcheck disable=SC2013
     for o in $(cat /proc/cmdline); do
       case $o in
@@ -67,7 +69,7 @@ let
     done
     poolReady() {
       pool="$1"
-      state="$("${zpoolCmd}" import -d "${cfgZfs.devNodes}" 2>/dev/null | "${awkCmd}" "/pool: $pool/ { found = 1 }; /state:/ { if (found == 1) { print \$2; exit } }; END { if (found == 0) { print \"MISSING\" } }")"
+      state="$("${zpoolCmd}" import -d "${devNodes}" 2>/dev/null | "${awkCmd}" "/pool: $pool/ { found = 1 }; /state:/ { if (found == 1) { print \$2; exit } }; END { if (found == 0) { print \"MISSING\" } }")"
       if [[ "$state" = "ONLINE" ]]; then
         return 0
       else
@@ -82,7 +84,7 @@ let
     poolImport() {
       pool="$1"
       # shellcheck disable=SC2086
-      "${zpoolCmd}" import -d "${cfgZfs.devNodes}" -N $ZFS_FORCE "$pool"
+      "${zpoolCmd}" import -d "${devNodes}" -N $ZFS_FORCE "$pool"
     }
   '';
 
@@ -143,7 +145,7 @@ let
         # See comments at importLib definition.
         zpoolCmd = "${cfgZfs.package}/sbin/zpool";
         awkCmd = "${pkgs.gawk}/bin/awk";
-        inherit cfgZfs;
+        inherit pool;
       }) + ''
         if ! poolImported "${pool}"; then
           echo -n "importing ZFS pool \"${pool}\"..."
@@ -329,6 +331,23 @@ in
         '';
       };
 
+      pools = lib.mkOption {
+        type = lib.types.attrsOf (lib.types.submodule {
+          options = {
+            devNodes = lib.mkOption {
+              type = lib.types.path;
+              default = cfgZfs.devNodes;
+              defaultText = "config.boot.zfs.devNodes";
+              description = options.boot.zfs.devNodes.description;
+            };
+          };
+        });
+        default = { };
+        description = ''
+          Configuration for individual pools to override global defaults.
+        '';
+      };
+
       removeLinuxDRM = lib.mkOption {
         type = lib.types.bool;
         default = false;
@@ -610,7 +629,7 @@ in
             # See comments at importLib definition.
             zpoolCmd = "zpool";
             awkCmd = "awk";
-            inherit cfgZfs;
+            pool = null;
           })] ++ (map (pool: ''
             echo -n "importing root ZFS pool \"${pool}\"..."
             # Loop across the import until it succeeds, because the devices needed may not be discovered yet.
