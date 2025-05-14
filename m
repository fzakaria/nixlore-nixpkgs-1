From: "Florian Sesser" <florian@leastauthority.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] tahoe: Run under own users & closer to systemd recommendations
Date: Wed, 14 May 2025 21:33:45 +0000
Message-ID: <407172.patch.df85cd304c21@nixpkgs.nixlore.dev>
In-Reply-To: <407172@nixpkgs.nixlore.dev>
References: <407172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/407172/commits/df85cd304c21fbd686a375645288c5caba6be39f
X-GitHub-Login: hacklschorsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Create system users for tahoe servers and run
the servers as these users.

Run tahoe in the foreground and without a pidfile.
---
 .../services/network-filesystems/tahoe.nix    | 78 +++++++++----------
 1 file changed, 39 insertions(+), 39 deletions(-)

diff --git a/nixos/modules/services/network-filesystems/tahoe.nix b/nixos/modules/services/network-filesystems/tahoe.nix
index 1da9d64f0f59..ad5975dcefd9 100644
--- a/nixos/modules/services/network-filesystems/tahoe.nix
+++ b/nixos/modules/services/network-filesystems/tahoe.nix
@@ -210,56 +210,63 @@ in
       #   (node: settings: settings.tub.port);
       systemd.services = lib.flip lib.mapAttrs' cfg.introducers (
         node: settings:
-        let
-          pidfile = "/run/tahoe.introducer-${node}.pid";
-          # This is a directory, but it has no trailing slash. Tahoe commands
-          # get antsy when there's a trailing slash.
-          nodedir = "/var/db/tahoe-lafs/introducer-${node}";
-        in
         lib.nameValuePair "tahoe.introducer-${node}" {
           description = "Tahoe LAFS node ${node}";
           documentation = [ "info:tahoe-lafs" ];
           wantedBy = [ "multi-user.target" ];
           path = [ settings.package ];
-          restartTriggers = [
-            config.environment.etc."tahoe-lafs/introducer-${node}.cfg".source
-          ];
+          restartTriggers = [ config.environment.etc."tahoe-lafs/introducer-${node}.cfg".source ];
           serviceConfig = {
             Type = "simple";
-            PIDFile = pidfile;
             # Believe it or not, Tahoe is very brittle about the order of
             # arguments to $(tahoe run). The node directory must come first,
             # and arguments which alter Twisted's behavior come afterwards.
+            #
+            #   --allow-stdin-close Do not exit when stdin closes ("tahoe run"
+            #   otherwise will exit).
+            #
+            #   --nodaemon makes twistd run in the foreground. Systemd works
+            #   best with child processes that remain in the foreground.
+            #
+            #   --pidfile= prevents twistd from writing a pidfile. A pidfile is
+            #   not necessary when Twisted runs as a foreground process.
+            #
             ExecStart = ''
-              ${settings.package}/bin/tahoe run ${lib.escapeShellArg nodedir} --pidfile=${lib.escapeShellArg pidfile}
+              ${settings.package}/bin/tahoe run --allow-stdin-close $STATE_DIRECTORY --nodaemon --pidfile=
             '';
+            StateDirectory = "tahoe-lafs/introducer-${node}";
+            User = "tahoe.introducer-${node}";
+            Group = "tahoe.introducer-${node}";
           };
           preStart = ''
-            if [ ! -d ${lib.escapeShellArg nodedir} ]; then
-              mkdir -p /var/db/tahoe-lafs
+            if [ ! -d $STATE_DIRECTORY/private ]; then
               # See https://github.com/NixOS/nixpkgs/issues/25273
               tahoe create-introducer \
                 --hostname="${config.networking.hostName}" \
-                ${lib.escapeShellArg nodedir}
+                $STATE_DIRECTORY
             fi
 
             # Tahoe has created a predefined tahoe.cfg which we must now
             # scribble over.
             # XXX I thought that a symlink would work here, but it doesn't, so
             # we must do this on every prestart. Fixes welcome.
-            # rm ${nodedir}/tahoe.cfg
-            # ln -s /etc/tahoe-lafs/introducer-${node}.cfg ${nodedir}/tahoe.cfg
-            cp /etc/tahoe-lafs/introducer-"${node}".cfg ${lib.escapeShellArg nodedir}/tahoe.cfg
+            # rm $STATE_DIRECTORY/tahoe.cfg
+            # ln -s /etc/tahoe-lafs/introducer-${node}.cfg $STATE_DIRECTORY/tahoe.cfg
+            cp /etc/tahoe-lafs/introducer-"${node}".cfg $STATE_DIRECTORY/tahoe.cfg
           '';
         }
       );
       users.users = lib.flip lib.mapAttrs' cfg.introducers (
         node: _:
         lib.nameValuePair "tahoe.introducer-${node}" {
-          description = "Tahoe node user for introducer ${node}";
           isSystemUser = true;
+          group = "tahoe.introducer-${node}";
+          home = "/var/db/tahoe-lafs/introducer-${node}";
         }
       );
+      users.groups = lib.flip lib.mapAttrs' cfg.introducers (
+        node: _: lib.nameValuePair "tahoe.introducer-${node}" { }
+      );
     })
     (lib.mkIf (cfg.nodes != { }) {
       environment = {
@@ -322,53 +329,46 @@ in
       #   (node: settings: settings.tub.port);
       systemd.services = lib.flip lib.mapAttrs' cfg.nodes (
         node: settings:
-        let
-          pidfile = "/run/tahoe.${node}.pid";
-          # This is a directory, but it has no trailing slash. Tahoe commands
-          # get antsy when there's a trailing slash.
-          nodedir = "/var/db/tahoe-lafs/${node}";
-        in
         lib.nameValuePair "tahoe.${node}" {
           description = "Tahoe LAFS node ${node}";
           documentation = [ "info:tahoe-lafs" ];
           wantedBy = [ "multi-user.target" ];
           path = [ settings.package ];
-          restartTriggers = [
-            config.environment.etc."tahoe-lafs/${node}.cfg".source
-          ];
+          restartTriggers = [ config.environment.etc."tahoe-lafs/${node}.cfg".source ];
           serviceConfig = {
             Type = "simple";
-            PIDFile = pidfile;
-            # Believe it or not, Tahoe is very brittle about the order of
-            # arguments to $(tahoe run). The node directory must come first,
-            # and arguments which alter Twisted's behavior come afterwards.
+            # The comments for the introducer ExecStart config above apply here as well.
             ExecStart = ''
-              ${settings.package}/bin/tahoe run ${lib.escapeShellArg nodedir} --pidfile=${lib.escapeShellArg pidfile}
+              ${settings.package}/bin/tahoe run --allow-stdin-close $STATE_DIRECTORY --nodaemon --pidfile=
             '';
+            StateDirectory = "tahoe-lafs/${node}";
+            User = "tahoe.${node}";
+            Group = "tahoe.${node}";
           };
           preStart = ''
-            if [ ! -d ${lib.escapeShellArg nodedir} ]; then
-              mkdir -p /var/db/tahoe-lafs
-              tahoe create-node --hostname=localhost ${lib.escapeShellArg nodedir}
+            if [ ! -d $STATE_DIRECTORY/private ]; then
+              tahoe create-node --hostname=localhost $STATE_DIRECTORY
             fi
 
             # Tahoe has created a predefined tahoe.cfg which we must now
             # scribble over.
             # XXX I thought that a symlink would work here, but it doesn't, so
             # we must do this on every prestart. Fixes welcome.
-            # rm ${nodedir}/tahoe.cfg
-            # ln -s /etc/tahoe-lafs/${lib.escapeShellArg node}.cfg ${nodedir}/tahoe.cfg
-            cp /etc/tahoe-lafs/${lib.escapeShellArg node}.cfg ${lib.escapeShellArg nodedir}/tahoe.cfg
+            # rm $STATE_DIRECTORY/tahoe.cfg
+            # ln -s /etc/tahoe-lafs/${lib.escapeShellArg node}.cfg $STATE_DIRECTORY/tahoe.cfg
+            cp /etc/tahoe-lafs/${lib.escapeShellArg node}.cfg $STATE_DIRECTORY/tahoe.cfg
           '';
         }
       );
       users.users = lib.flip lib.mapAttrs' cfg.nodes (
         node: _:
         lib.nameValuePair "tahoe.${node}" {
-          description = "Tahoe node user for node ${node}";
           isSystemUser = true;
+          group = "tahoe.${node}";
+          home = "/var/db/tahoe-lafs/${node}";
         }
       );
+      users.groups = lib.flip lib.mapAttrs' cfg.nodes (node: _: lib.nameValuePair "tahoe.${node}" { });
     })
   ];
 }
