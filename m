From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] nixos/ejabberd: add --config-dir option
Date: Mon, 02 Dec 2024 19:00:56 +0000
Message-ID: <361174.patch.177e012f7240@nixpkgs.nixlore.dev>
In-Reply-To: <361174@nixpkgs.nixlore.dev>
References: <361174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/361174/commits/177e012f7240cc19689aef0130c5545b8a43134f
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Files like vm.args are looked for here, & by default it process may try
to look create directories in the Nix store which causes OOM error.
---
 nixos/modules/services/networking/ejabberd.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/nixos/modules/services/networking/ejabberd.nix b/nixos/modules/services/networking/ejabberd.nix
index b71b38a47af4..4e2240a47407 100644
--- a/nixos/modules/services/networking/ejabberd.nix
+++ b/nixos/modules/services/networking/ejabberd.nix
@@ -15,6 +15,8 @@ let
 
   ectl = ''${cfg.package}/bin/ejabberdctl ${
     lib.optionalString (cfg.configFile != null) "--config ${cfg.configFile}"
+  } ${
+    lib.optionalString (cfg.configDir != null) "--config-dir ${lib.escapeShellArg cfg.configDir}"
   } --ctl-config "${ctlcfg}" --spool "${cfg.spoolDir}" --logs "${cfg.logsDir}"'';
 
   dumps = lib.escapeShellArgs cfg.loadDumps;
@@ -48,6 +50,13 @@ in
         description = "Group under which ejabberd is ran";
       };
 
+      configDir = lib.mkOption {
+        type = lib.types.nullOr lib.types.path;
+        default = null;
+        example = "/etc/ejabberd";
+        description = "Location of the configuration directory of ejabberd";
+      };
+
       spoolDir = lib.mkOption {
         type = lib.types.path;
         default = "/var/lib/ejabberd";
