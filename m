From: "Sirio Balmelli" <sirio@b-ad.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/foundationdb: fix systemd service issues
Date: Mon, 03 Feb 2025 12:45:04 +0000
Message-ID: <379091.patch.1d59329c591a@nixpkgs.nixlore.dev>
In-Reply-To: <379091@nixpkgs.nixlore.dev>
References: <379091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/379091/commits/1d59329c591ab2019606c703fb109a67f5e6ee3a
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Taken from https://github.com/NixOS/nixpkgs/issues/378888

- The way the pidfile/lockfile option is coded creates 2 connected issues:
    - 'fdb' needs write permission to the parent of the file to be able to recreate it
      when needed but it is not done in the module
    - The PIDFile option in systemd, makes systemd delete the file when the service is stopped,
      which on the next start will make fdb try to create it,
      but won't be able to because it won't have the write permission on the parent dir.
      Also PIDFile is for forking services, not simple ones and it's also deprecated anyway.
- The line 'PermissionsStartOnly = true;' needs to be removed because otherwise
  the cluster file created on the first run is owned by root which then prevents fdb from changing the file when needed,
  like when updating the coordinators or the cluster description.
  Also, I think this option is deprecated too.

Author: Paul Grandperrin <paul.grandperrin@gmail.com>
Signed-off-by: Sirio Balmelli <sirio@b-ad.ch>
---
 nixos/modules/services/databases/foundationdb.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/nixos/modules/services/databases/foundationdb.nix b/nixos/modules/services/databases/foundationdb.nix
index 18f197890b79..183ed1570bd7 100644
--- a/nixos/modules/services/databases/foundationdb.nix
+++ b/nixos/modules/services/databases/foundationdb.nix
@@ -333,12 +333,6 @@ in
       '';
     };
 
-    pidfile = lib.mkOption {
-      type = lib.types.path;
-      default = "/run/foundationdb.pid";
-      description = "Path to pidfile for fdbmonitor.";
-    };
-
     traceFormat = lib.mkOption {
       type = lib.types.enum [
         "xml"
@@ -389,7 +383,7 @@ in
       "d /etc/foundationdb 0755 ${cfg.user} ${cfg.group} - -"
       "d '${cfg.dataDir}' 0770 ${cfg.user} ${cfg.group} - -"
       "d '${cfg.logDir}' 0770 ${cfg.user} ${cfg.group} - -"
-      "F '${cfg.pidfile}' - ${cfg.user} ${cfg.group} - -"
+      "d /run/foundationdb 0770 ${cfg.user} ${cfg.group} - -"
     ];
 
     systemd.services.foundationdb = {
@@ -406,7 +400,7 @@ in
           rwpaths = [
             cfg.dataDir
             cfg.logDir
-            cfg.pidfile
+            "/run/foundationdb"
             "/etc/foundationdb"
           ] ++ cfg.extraReadWritePaths;
         in
@@ -416,9 +410,7 @@ in
           RestartSec = 5;
           User = cfg.user;
           Group = cfg.group;
-          PIDFile = "${cfg.pidfile}";
 
-          PermissionsStartOnly = true; # setup needs root perms
           TimeoutSec = 120; # give reasonable time to shut down
 
           # Security options
@@ -448,7 +440,7 @@ in
         fi
       '';
 
-      script = "exec fdbmonitor --lockfile ${cfg.pidfile} --conffile ${configFile}";
+      script = "exec fdbmonitor --lockfile /run/foundationdb/fdbmonitor.pid --conffile ${configFile}";
 
       postStart = ''
         if [ -e "${cfg.dataDir}/.first_startup" ]; then
