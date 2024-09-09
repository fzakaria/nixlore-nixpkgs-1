From: "jf-uu" <jf-uu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] overseerr: init at 1.33.2
Date: Mon, 09 Sep 2024 20:05:04 +0000
Message-ID: <278526.c2338983566@nixpkgs.nixlore.dev>
In-Reply-To: <278526@nixpkgs.nixlore.dev>
References: <278526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278526#issuecomment-2338983566
X-GitHub-Login: jf-uu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up adding `dataDir` and `user`/`group` options in my local version of this - it'd be nice to see these supported:

```diff
--- /dev/fd/63	2024-09-09 21:03:59.746049505 +0100
+++ modules/services/misc/overseerr.nix	2024-09-09 21:03:58.179092709 +0100
@@ -18,21 +18,44 @@
       default = 5055;
       description = ''The port which the Overseerr web UI should listen to.'';
     };
+
+    dataDir = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/lib/overseerr";
+      description = lib.mdDoc "The directory where Overseerr stores its data files.";
+    };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "overseerr";
+      description = lib.mdDoc "User account under which Overseerr runs.";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "overseerr";
+      description = lib.mdDoc "Group under which Overseerr runs.";
+    };
   };
 
   config = lib.mkIf cfg.enable {
+    systemd.tmpfiles.settings."10-overseerr".${cfg.dataDir}.d = {
+      inherit (cfg) user group;
+      mode = "0700";
+    };
+
     systemd.services.overseerr = {
       description = "Request management and media discovery tool for the Plex ecosystem";
       after = [ "network.target" ];
       wantedBy = [ "multi-user.target" ];
-      environment.PORT = toString cfg.port;
+      environment = {
+        CONFIG_DIRECTORY = cfg.dataDir;
+        PORT = toString cfg.port;
+      };
       serviceConfig = {
         Type = "exec";
-        StateDirectory = "overseerr";
         WorkingDirectory = "${cfg.package}/libexec/overseerr/deps/overseerr";
-        DynamicUser = true;
         ExecStart = lib.getExe cfg.package;
-        BindPaths = [ "/var/lib/overseerr/:${cfg.package}/libexec/overseerr/deps/overseerr/config/" ];
         Restart = "on-failure";
         ProtectHome = true;
         ProtectSystem = "strict";
@@ -49,11 +72,26 @@
         RestrictSUIDSGID = true;
         RemoveIPC = true;
         PrivateMounts = true;
+        ReadWritePaths = [ cfg.dataDir ];
+        User = cfg.user;
+        Group = cfg.group;
       };
     };
 
     networking.firewall = lib.mkIf cfg.openFirewall {
       allowedTCPPorts = [ cfg.port ];
     };
+
+    users.users = lib.mkIf (cfg.user == "overseerr") {
+      overseerr = {
+        group = cfg.group;
+        home = cfg.dataDir;
+        uid = config.ids.uids.overseerr;
+      };
+    };
+
+    users.groups = lib.mkIf (cfg.group == "overseerr") {
+      overseerr.gid = config.ids.gids.overseerr;
+    };
   };
 }

```
