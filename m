From: "Alexander Ou" <alexou@femtodata.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/buildbot: add environmentFiles option
Date: Sun, 24 Mar 2024 17:31:04 +0000
Message-ID: <298693.patch.de8859abec6d@nixpkgs.nixlore.dev>
In-Reply-To: <298693@nixpkgs.nixlore.dev>
References: <298693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/298693/commits/de8859abec6d74b8f2713d6d17eaba23ad4ea536
X-GitHub-Login: aou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows secrets management solutions for e.g. worker passwords
---
 .../continuous-integration/buildbot/master.nix  | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/continuous-integration/buildbot/master.nix b/nixos/modules/services/continuous-integration/buildbot/master.nix
index 9f702b17937c..0bd86d847561 100644
--- a/nixos/modules/services/continuous-integration/buildbot/master.nix
+++ b/nixos/modules/services/continuous-integration/buildbot/master.nix
@@ -45,7 +45,7 @@ let
 
     basedir = '${cfg.buildbotDir}'
 
-    configfile = '${cfg.masterCfg}'
+    configfile = 'master.cfg'
 
     # Default umask for server
     umask = None
@@ -247,6 +247,18 @@ in {
         description = lib.mdDoc "Packages to add the to the PYTHONPATH of the buildbot process.";
         example = literalExpression "pythonPackages: with pythonPackages; [ requests ]";
       };
+
+      environmentFiles = mkOption {
+        type = types.listOf types.path;
+        default = [];
+        example = [ "/run/secrets/buildbot-master" ];
+        description = lib.mdDoc ''
+          File to load as environment file. Environment variables from this file
+          will be interpolated into the config file using envsubst with this
+          syntax: `$ENVIRONMENT` or `''${VARIABLE}`.
+          This is useful to avoid putting secrets into the nix store.
+        '';
+      };
     };
   };
 
@@ -276,6 +288,8 @@ in {
         mkdir -vp "${cfg.buildbotDir}"
         # Link the tac file so buildbot command line tools recognize the directory
         ln -sf "${tacFile}" "${cfg.buildbotDir}/buildbot.tac"
+        # substitute values as defined in environmentFiles
+        ${pkgs.envsubst}/bin/envsubst -i "${cfg.masterCfg}" > ${cfg.buildbotDir}/master.cfg
         ${cfg.package}/bin/buildbot create-master --db "${cfg.dbUrl}" "${cfg.buildbotDir}"
         rm -f buildbot.tac.new master.cfg.sample
       '';
@@ -285,6 +299,7 @@ in {
         User = cfg.user;
         Group = cfg.group;
         WorkingDirectory = cfg.home;
+        EnvironmentFile = config.services.buildbot-master.environmentFiles;
         # NOTE: call twistd directly with stdout logging for systemd
         ExecStart = "${python.pkgs.twisted}/bin/twistd -o --nodaemon --pidfile= --logfile - --python ${cfg.buildbotDir}/buildbot.tac";
         # To reload on upgrade, set the following in your configuration:
