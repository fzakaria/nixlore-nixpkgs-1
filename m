From: "Robin Schneider" <ypid@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/borgbackup: support to limit access to repos to read-only
Date: Sun, 24 Nov 2024 15:14:39 +0000
Message-ID: <358734.patch.8c78cbfaee9e@nixpkgs.nixlore.dev>
In-Reply-To: <358734@nixpkgs.nixlore.dev>
References: <358734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/358734/commits/8c78cbfaee9eae81b20d71acabb4ab4a903940d6
X-GitHub-Login: ypid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Example usage:

```
services.borgbackup.repos = {
  main = {
    umask = "0027";
    authorizedKeys = [
      "... read-write key"
    ] ;
  };
  main_readonly = {
    user = "borg-readonly";
    authorizedKeysAppendOnly = [
      "... read-only key"
    ] ;
    createPath = false;
  };
};
```
---
 nixos/modules/services/backup/borgbackup.nix | 56 ++++++++++++++------
 1 file changed, 41 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/backup/borgbackup.nix b/nixos/modules/services/backup/borgbackup.nix
index 36f2274d5eaa..fe9a0c937326 100644
--- a/nixos/modules/services/backup/borgbackup.nix
+++ b/nixos/modules/services/backup/borgbackup.nix
@@ -177,18 +177,22 @@ let
   };
 
   mkRepoService = name: cfg:
-    lib.nameValuePair "borgbackup-repo-${name}" {
-      description = "Create BorgBackup repository ${name} directory";
-      script = ''
-        mkdir -p ${lib.escapeShellArg cfg.path}
-        chown ${cfg.user}:${cfg.group} ${lib.escapeShellArg cfg.path}
-      '';
-      serviceConfig = {
-        # The service's only task is to ensure that the specified path exists
-        Type = "oneshot";
-      };
-      wantedBy = [ "multi-user.target" ];
-    };
+    lib.nameValuePair "borgbackup-repo-${name}" (
+      if cfg.createPath then
+        {
+          description = "Create BorgBackup repository ${name} directory";
+          script = ''
+            mkdir -p ${lib.escapeShellArg cfg.path}
+            chown ${cfg.user}:${cfg.group} ${lib.escapeShellArg cfg.path}
+          '';
+          serviceConfig = {
+            # The service's only task is to ensure that the specified path exists
+            Type = "oneshot";
+          };
+          wantedBy = [ "multi-user.target" ];
+        }
+      else { }
+    );
 
   mkAuthorizedKey = cfg: appendOnly: key:
     let
@@ -197,7 +201,8 @@ let
       restrictedArg = "--restrict-to-${if cfg.allowSubRepos then "path" else "repository"} .";
       appendOnlyArg = lib.optionalString appendOnly "--append-only";
       quotaArg = lib.optionalString (cfg.quota != null) "--storage-quota ${cfg.quota}";
-      serveCommand = "borg serve ${restrictedArg} ${appendOnlyArg} ${quotaArg}";
+      umaskArg = lib.optionalString (cfg.umask != null) "--umask=${cfg.umask}";
+      serveCommand = "borg serve ${restrictedArg} ${appendOnlyArg} ${quotaArg} ${umaskArg}";
     in
       ''command="${cdCommand} && ${serveCommand}",restrict ${key}'';
 
@@ -692,12 +697,20 @@ in {
           path = lib.mkOption {
             type = lib.types.path;
             description = ''
-              Where to store the backups. Note that the directory
-              is created automatically, with correct permissions.
+              Where to store the backups.
             '';
             default = "/var/lib/borgbackup";
           };
 
+          createPath = lib.mkOption {
+            type = lib.types.bool;
+            description = ''
+              Create {option}`path` directory automatically, with correct
+              permissions.
+            '';
+            default = true;
+          };
+
           user = lib.mkOption {
             type = lib.types.str;
             description = ''
@@ -764,6 +777,19 @@ in {
             example = "100G";
           };
 
+          umask = lib.mkOption {
+            type = with lib.types; nullOr str;
+            description = ''
+              umask value {command}`borg serve` should use when creating files.
+              Can be used to make the repository readable to members of the
+              {option}`group` which can be useful to give read only access to
+              the repository.
+              See also [Borg issue #4756](https://github.com/borgbackup/borg/issues/4756#issuecomment-1746754554).
+              '';
+            default = null;
+            example = "0027";
+          };
+
         };
       }
     ));
