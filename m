From: "Christian Segundo" <christian.segundo@cabify.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/amuled: add systemd hardening options
Date: Fri, 08 Nov 2024 15:28:55 +0000
Message-ID: <354517.patch.7f8e01774763@nixpkgs.nixlore.dev>
In-Reply-To: <354517@nixpkgs.nixlore.dev>
References: <354517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354517/commits/7f8e017747635aafda8a5e05b5edc6a285e11182
X-GitHub-Login: someone-stole-my-name
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drops the script startup method in favor of directly executing the service under its own user, and adds general hardening to the systemd unit.
---
 nixos/modules/services/networking/amuled.nix | 44 +++++++++++++++-----
 1 file changed, 34 insertions(+), 10 deletions(-)

diff --git a/nixos/modules/services/networking/amuled.nix b/nixos/modules/services/networking/amuled.nix
index b41d4d629ec5..3a306ff70725 100644
--- a/nixos/modules/services/networking/amuled.nix
+++ b/nixos/modules/services/networking/amuled.nix
@@ -1,4 +1,4 @@
-{ config, lib, options, pkgs, ... }:
+{ config, lib, options, pkgs, utils, ... }:
 let
   cfg = config.services.amule;
   opt = options.services.amule;
@@ -40,6 +40,8 @@ in
         '';
       };
 
+      package = lib.mkPackageOption pkgs "amule-daemon" { };
+
     };
 
   };
@@ -66,15 +68,37 @@ in
       wantedBy = [ "multi-user.target" ];
       after = [ "network.target" ];
 
-      preStart = ''
-        mkdir -p ${cfg.dataDir}
-        chown ${user} ${cfg.dataDir}
-      '';
-
-      script = ''
-        ${pkgs.su}/bin/su -s ${pkgs.runtimeShell} ${user} \
-            -c 'HOME="${cfg.dataDir}" ${pkgs.amule-daemon}/bin/amuled'
-      '';
+      serviceConfig = {
+        Environment = [ "HOME=${cfg.dataDir}" ];
+        Type = "forking";
+        User = "${cfg.user}";
+        WorkingDirectory = cfg.dataDir;
+        PIDFile = "${cfg.dataDir}/muleLock";
+        ExecStart = utils.escapeSystemdExecArgs [
+          (lib.getExe' cfg.package "amuled")
+          "--config-dir=${config.services.amule.dataDir}"
+          "--full-daemon"
+        ];
+        Restart = "on-failure";
+        RestartSec = "5s";
+
+        # Hardening
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        DevicePolicy = "closed";
+        ProtectSystem = "strict";
+        ReadWritePaths = cfg.dataDir;
+        ProtectHome = "tmpfs";
+        ProtectControlGroups = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        RestrictAddressFamilies = "AF_INET";
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        LockPersonality = true;
+      };
     };
   };
 }
