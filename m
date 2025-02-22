From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide/nixos: use config.security.wrapperDir
Date: Sat, 22 Feb 2025 16:43:27 +0000
Message-ID: <384290.patch.5aff93d8ac9a@nixpkgs.nixlore.dev>
In-Reply-To: <384290@nixpkgs.nixlore.dev>
References: <384290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/384290/commits/5aff93d8ac9a1afaaa2e02904f7934aa46b2514e
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/misc/man-db.nix                 |  2 +-
 nixos/modules/programs/firejail.nix           |  2 +-
 nixos/modules/programs/k3b.nix                |  6 +--
 nixos/modules/programs/singularity.nix        | 10 ++---
 nixos/modules/programs/wayland/hyprland.nix   |  2 +-
 .../modules/services/logging/journalwatch.nix |  3 +-
 nixos/modules/services/logging/logcheck.nix   |  4 +-
 nixos/modules/services/mail/dovecot.nix       |  2 +-
 nixos/modules/services/mail/exim.nix          |  2 +-
 nixos/modules/services/mail/mailman.nix       |  2 +-
 nixos/modules/services/misc/gitlab.nix        | 20 +++++----
 nixos/modules/services/misc/omnom.nix         |  2 +-
 .../modules/services/monitoring/librenms.nix  |  4 +-
 nixos/modules/services/monitoring/netdata.nix | 20 ++++-----
 nixos/modules/services/monitoring/smartd.nix  |  3 +-
 .../services/monitoring/zabbix-proxy.nix      |  2 +-
 .../services/monitoring/zabbix-server.nix     |  2 +-
 .../services/network-filesystems/samba.nix    | 44 ++++++++++++-------
 .../services/networking/gns3-server.nix       |  2 +-
 .../modules/services/networking/smokeping.nix |  2 +-
 nixos/modules/services/scheduling/cron.nix    |  2 +-
 nixos/modules/services/scheduling/fcron.nix   |  7 ++-
 nixos/modules/services/web-apps/agorakit.nix  |  2 +-
 nixos/modules/services/web-apps/bookstack.nix |  2 +-
 .../services/web-apps/healthchecks.nix        |  2 +-
 nixos/modules/services/web-apps/mastodon.nix  |  2 +-
 .../modules/services/web-apps/mediagoblin.nix |  2 +-
 nixos/modules/services/web-apps/mediawiki.nix |  2 +-
 nixos/modules/services/web-apps/monica.nix    |  2 +-
 nixos/modules/services/web-apps/nextcloud.nix |  4 +-
 nixos/modules/services/web-apps/pixelfed.nix  |  2 +-
 nixos/modules/services/web-apps/pretalx.nix   |  2 +-
 nixos/modules/services/web-apps/pretix.nix    |  2 +-
 nixos/modules/services/web-apps/snipe-it.nix  |  2 +-
 nixos/modules/services/web-apps/sogo.nix      |  2 +-
 nixos/modules/virtualisation/incus.nix        |  2 +-
 36 files changed, 97 insertions(+), 78 deletions(-)

diff --git a/nixos/modules/misc/man-db.nix b/nixos/modules/misc/man-db.nix
index 56b935c97597..9de02c2e5d12 100644
--- a/nixos/modules/misc/man-db.nix
+++ b/nixos/modules/misc/man-db.nix
@@ -82,7 +82,7 @@ in
       ''
         # Manual pages paths for NixOS
         MANPATH_MAP /run/current-system/sw/bin /run/current-system/sw/share/man
-        MANPATH_MAP /run/wrappers/bin          /run/current-system/sw/share/man
+        MANPATH_MAP ${config.security.wrapperDir} /run/current-system/sw/share/man
 
         ${lib.optionalString config.documentation.man.generateCaches ''
           # Generated manual pages cache for NixOS (immutable)
diff --git a/nixos/modules/programs/firejail.nix b/nixos/modules/programs/firejail.nix
index 8276f2394fd9..a3133c42d980 100644
--- a/nixos/modules/programs/firejail.nix
+++ b/nixos/modules/programs/firejail.nix
@@ -41,7 +41,7 @@ let
             ''
               cat <<_EOF >$out/bin/${command}
               #! ${pkgs.runtimeShell} -e
-              exec /run/wrappers/bin/firejail ${args} -- ${builtins.toString opts.executable} "\$@"
+              exec ${config.security.wrapperDir}/firejail ${args} -- ${builtins.toString opts.executable} "\$@"
               _EOF
               chmod 0755 $out/bin/${command}
 
diff --git a/nixos/modules/programs/k3b.nix b/nixos/modules/programs/k3b.nix
index 3e9435d3dc60..5cd3bcd6c3c3 100644
--- a/nixos/modules/programs/k3b.nix
+++ b/nixos/modules/programs/k3b.nix
@@ -10,11 +10,11 @@
         Whether to enable k3b, the KDE disk burning application.
 
         Additionally to installing `k3b` enabling this will
-        add `setuid` wrappers in `/run/wrappers/bin`
-        for both `cdrdao` and `cdrecord`. On first
+        add `setuid` wrappers in {option}`config.security.wrapperDir`
+        (`/run/wrappers/bin`) for both `cdrdao` and `cdrecord`. On first
         run you must manually configure the path of `cdrdae` and
         `cdrecord` to correspond to the appropriate paths under
-        `/run/wrappers/bin` in the "Setup External Programs" menu.
+        {option}`config.security.wrapperDir` in the "Setup External Programs" menu.
       '';
     };
   };
diff --git a/nixos/modules/programs/singularity.nix b/nixos/modules/programs/singularity.nix
index d1115b361593..48c36152c4d6 100644
--- a/nixos/modules/programs/singularity.nix
+++ b/nixos/modules/programs/singularity.nix
@@ -61,7 +61,7 @@ in
 
         This option is deprecated and has no effect.
         `--fakeroot` support is enabled automatically,
-        as `systemBinPaths = [ "/run/wrappers/bin" ]` is always specified.
+        as `systemBinPaths = [ config.security.wrapperDir ]` is always specified.
       '';
     };
     enableSuid = lib.mkOption {
@@ -84,8 +84,8 @@ in
         (Extra) system-wide /**/bin paths
         for Apptainer/Singularity to find command-line utilities in.
 
-        `"/run/wrappers/bin"` is included by default to make
-        utilities with SUID bit set available to Apptainer/Singularity.
+        {option}`config.security.wrapperDir` (`/run/wrappers/bin`) is included by
+        default to make utilities with SUID bit set available to Apptainer/Singularity.
         Use `lib.mkForce` to shadow the default values.
       '';
     };
@@ -100,11 +100,11 @@ in
         // lib.optionalAttrs cfg.enableExternalLocalStateDir { externalLocalStateDir = "/var/lib"; }
         // lib.optionalAttrs cfg.enableSuid {
           enableSuid = true;
-          starterSuidPath = "/run/wrappers/bin/${cfg.package.projectName}-suid";
+          starterSuidPath = "${config.security.wrapperDir}/${cfg.package.projectName}-suid";
         }
       )
     );
-    programs.singularity.systemBinPaths = [ "/run/wrappers/bin" ];
+    programs.singularity.systemBinPaths = [ config.security.wrapperDir ];
     environment.systemPackages = [ cfg.packageOverriden ];
     security.wrappers."${cfg.packageOverriden.projectName}-suid" = lib.mkIf cfg.enableSuid {
       setuid = true;
diff --git a/nixos/modules/programs/wayland/hyprland.nix b/nixos/modules/programs/wayland/hyprland.nix
index 21f8266d4292..824a04a43e35 100644
--- a/nixos/modules/programs/wayland/hyprland.nix
+++ b/nixos/modules/programs/wayland/hyprland.nix
@@ -91,7 +91,7 @@ in
 
         systemd = lib.mkIf cfg.systemd.setPath.enable {
           user.extraConfig = ''
-            DefaultEnvironment="PATH=/run/wrappers/bin:/etc/profiles/per-user/%u/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:$PATH"
+            DefaultEnvironment="PATH=${config.security.wrapperDir}:/etc/profiles/per-user/%u/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:$PATH"
           '';
         };
       }
diff --git a/nixos/modules/services/logging/journalwatch.nix b/nixos/modules/services/logging/journalwatch.nix
index 19ec7f76af8c..384813f58ae4 100644
--- a/nixos/modules/services/logging/journalwatch.nix
+++ b/nixos/modules/services/logging/journalwatch.nix
@@ -105,7 +105,8 @@ in
 
       mailBinary = lib.mkOption {
         type = lib.types.path;
-        default = "/run/wrappers/bin/sendmail";
+        default = "${config.security.wrapperDir}/sendmail";
+        defaultText = lib.literalExpression ''"''${config.security.wrapperDir}/sendmail"'';
         description = ''
           Sendmail-compatible binary to be used to send the messages.
         '';
diff --git a/nixos/modules/services/logging/logcheck.nix b/nixos/modules/services/logging/logcheck.nix
index 81b8ccb3f15f..0f8aad73d22e 100644
--- a/nixos/modules/services/logging/logcheck.nix
+++ b/nixos/modules/services/logging/logcheck.nix
@@ -31,8 +31,8 @@ let
   };
 
   cronJob = ''
-    @reboot   logcheck env PATH=/run/wrappers/bin:$PATH nice -n10 ${pkgs.logcheck}/sbin/logcheck -R ${flags}
-    2 ${cfg.timeOfDay} * * * logcheck env PATH=/run/wrappers/bin:$PATH nice -n10 ${pkgs.logcheck}/sbin/logcheck ${flags}
+    @reboot   logcheck env PATH=${config.security.wrapperDir}:$PATH nice -n10 ${pkgs.logcheck}/sbin/logcheck -R ${flags}
+    2 ${cfg.timeOfDay} * * * logcheck env PATH=${config.security.wrapperDir}:$PATH nice -n10 ${pkgs.logcheck}/sbin/logcheck ${flags}
   '';
 
   writeIgnoreRule =
diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index c513ee9173df..ed7d11ac98bf 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -110,7 +110,7 @@ let
     ''
       base_dir = ${baseDir}
       protocols = ${concatStringsSep " " cfg.protocols}
-      sendmail_path = /run/wrappers/bin/sendmail
+      sendmail_path = ${config.security.wrapperDir}/sendmail
       # defining mail_plugins must be done before the first protocol {} filter because of https://doc.dovecot.org/configuration_manual/config_file/config_file_syntax/#variable-expansion
       mail_plugins = $mail_plugins ${concatStringsSep " " cfg.mailPlugins.globally.enable}
     ''
diff --git a/nixos/modules/services/mail/exim.nix b/nixos/modules/services/mail/exim.nix
index 77f8bd4b0dca..9efa65c9d0b4 100644
--- a/nixos/modules/services/mail/exim.nix
+++ b/nixos/modules/services/mail/exim.nix
@@ -94,7 +94,7 @@ in
       etc."exim.conf".text = ''
         exim_user = ${cfg.user}
         exim_group = ${cfg.group}
-        exim_path = /run/wrappers/bin/exim
+        exim_path = ${config.security.wrapperDir}/exim
         spool_directory = ${cfg.spoolDir}
         ${cfg.config}
       '';
diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
index 3aa1c65a8d26..b3548673bcb0 100644
--- a/nixos/modules/services/mail/mailman.nix
+++ b/nixos/modules/services/mail/mailman.nix
@@ -471,7 +471,7 @@ in {
         echo '#!${pkgs.runtimeShell}
         sudo=exec
         if [[ "$USER" != mailman ]]; then
-          sudo="exec /run/wrappers/bin/sudo -u mailman"
+          sudo="exec ${config.security.wrapperDir}/sudo -u mailman"
         fi
         $sudo ${placeholder "out"}/bin/.mailman-wrapped "$@"
         ' > $out/bin/mailman
diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
index 245ced135c51..97a2e38f3594 100644
--- a/nixos/modules/services/misc/gitlab.nix
+++ b/nixos/modules/services/misc/gitlab.nix
@@ -465,15 +465,17 @@ in {
       extraGitlabRb = mkOption {
         type = types.str;
         default = "";
-        example = ''
-          if Rails.env.production?
-            Rails.application.config.action_mailer.delivery_method = :sendmail
-            ActionMailer::Base.delivery_method = :sendmail
-            ActionMailer::Base.sendmail_settings = {
-              location: "/run/wrappers/bin/sendmail",
-              arguments: "-i -t"
-            }
-          end
+        example = literalExpression ''
+          '''
+            if Rails.env.production?
+              Rails.application.config.action_mailer.delivery_method = :sendmail
+              ActionMailer::Base.delivery_method = :sendmail
+              ActionMailer::Base.sendmail_settings = {
+                location: "''${config.security.wrapperDir}/sendmail",
+                arguments: "-i -t"
+              }
+            end
+          '''
         '';
         description = ''
           Extra configuration to be placed in config/extra-gitlab.rb. This can
diff --git a/nixos/modules/services/misc/omnom.nix b/nixos/modules/services/misc/omnom.nix
index da21648105e3..b03d0e44d184 100644
--- a/nixos/modules/services/misc/omnom.nix
+++ b/nixos/modules/services/misc/omnom.nix
@@ -241,7 +241,7 @@ in
           cd ${cfg.dataDir}
           sudo=exec
           if [[ "$USER" != ${cfg.user} ]]; then
-            sudo='exec /run/wrappers/bin/sudo -u ${cfg.user}'
+            sudo='exec ${config.security.wrapperDir}/sudo -u ${cfg.user}'
           fi
           $sudo ${lib.getExe cfg.package} "$@"
         '';
diff --git a/nixos/modules/services/monitoring/librenms.nix b/nixos/modules/services/monitoring/librenms.nix
index 599117b07356..f8cd074e12b3 100644
--- a/nixos/modules/services/monitoring/librenms.nix
+++ b/nixos/modules/services/monitoring/librenms.nix
@@ -31,7 +31,7 @@ let
     cd ${package}
     sudo=exec
     if [[ "$USER" != ${cfg.user} ]]; then
-      sudo='exec /run/wrappers/bin/sudo -u ${cfg.user}'
+      sudo='exec ${config.security.wrapperDir}/sudo -u ${cfg.user}'
     fi
     $sudo ${package}/artisan "$@"
   '';
@@ -40,7 +40,7 @@ let
     cd ${package}
     sudo=exec
     if [[ "$USER" != ${cfg.user} ]]; then
-    sudo='exec /run/wrappers/bin/sudo -u ${cfg.user}'
+    sudo='exec ${config.security.wrapperDir}/sudo -u ${cfg.user}'
     fi
     $sudo ${package}/lnms "$@"
   '';
diff --git a/nixos/modules/services/monitoring/netdata.nix b/nixos/modules/services/monitoring/netdata.nix
index 19b73f5cdf30..c4814a270367 100644
--- a/nixos/modules/services/monitoring/netdata.nix
+++ b/nixos/modules/services/monitoring/netdata.nix
@@ -4,15 +4,15 @@ let
 
   wrappedPlugins = pkgs.runCommand "wrapped-plugins" { preferLocalBuild = true; } ''
     mkdir -p $out/libexec/netdata/plugins.d
-    ln -s /run/wrappers/bin/apps.plugin $out/libexec/netdata/plugins.d/apps.plugin
-    ln -s /run/wrappers/bin/cgroup-network $out/libexec/netdata/plugins.d/cgroup-network
-    ln -s /run/wrappers/bin/perf.plugin $out/libexec/netdata/plugins.d/perf.plugin
-    ln -s /run/wrappers/bin/slabinfo.plugin $out/libexec/netdata/plugins.d/slabinfo.plugin
-    ln -s /run/wrappers/bin/freeipmi.plugin $out/libexec/netdata/plugins.d/freeipmi.plugin
-    ln -s /run/wrappers/bin/systemd-journal.plugin $out/libexec/netdata/plugins.d/systemd-journal.plugin
-    ln -s /run/wrappers/bin/logs-management.plugin $out/libexec/netdata/plugins.d/logs-management.plugin
-    ln -s /run/wrappers/bin/network-viewer.plugin $out/libexec/netdata/plugins.d/network-viewer.plugin
-    ln -s /run/wrappers/bin/debugfs.plugin $out/libexec/netdata/plugins.d/debugfs.plugin
+    ln -s ${config.security.wrapperDir}/apps.plugin $out/libexec/netdata/plugins.d/apps.plugin
+    ln -s ${config.security.wrapperDir}/cgroup-network $out/libexec/netdata/plugins.d/cgroup-network
+    ln -s ${config.security.wrapperDir}/perf.plugin $out/libexec/netdata/plugins.d/perf.plugin
+    ln -s ${config.security.wrapperDir}/slabinfo.plugin $out/libexec/netdata/plugins.d/slabinfo.plugin
+    ln -s ${config.security.wrapperDir}/freeipmi.plugin $out/libexec/netdata/plugins.d/freeipmi.plugin
+    ln -s ${config.security.wrapperDir}/systemd-journal.plugin $out/libexec/netdata/plugins.d/systemd-journal.plugin
+    ln -s ${config.security.wrapperDir}/logs-management.plugin $out/libexec/netdata/plugins.d/logs-management.plugin
+    ln -s ${config.security.wrapperDir}/network-viewer.plugin $out/libexec/netdata/plugins.d/network-viewer.plugin
+    ln -s ${config.security.wrapperDir}/debugfs.plugin $out/libexec/netdata/plugins.d/debugfs.plugin
   '';
 
   plugins = [
@@ -262,7 +262,7 @@ in {
 
         "/var/lib/netdata/ndsudo/ndsudo" = {
           "L+" = {
-            argument = "/run/wrappers/bin/ndsudo";
+            argument = "${config.security.wrapperDir}/ndsudo";
           };
         };
 
diff --git a/nixos/modules/services/monitoring/smartd.nix b/nixos/modules/services/monitoring/smartd.nix
index 388b0829f742..016084fb082e 100644
--- a/nixos/modules/services/monitoring/smartd.nix
+++ b/nixos/modules/services/monitoring/smartd.nix
@@ -162,7 +162,8 @@ in
           };
 
           mailer = lib.mkOption {
-            default = "/run/wrappers/bin/sendmail";
+            default = "${config.security.wrapperDir}/sendmail";
+            defaultText = lib.literalExpression ''"''${config.security.wrapperDir}/sendmail"'';
             type = lib.types.path;
             description = ''
               Sendmail-compatible binary to be used to send the messages.
diff --git a/nixos/modules/services/monitoring/zabbix-proxy.nix b/nixos/modules/services/monitoring/zabbix-proxy.nix
index 2336446d6f47..e0dd1c703e35 100644
--- a/nixos/modules/services/monitoring/zabbix-proxy.nix
+++ b/nixos/modules/services/monitoring/zabbix-proxy.nix
@@ -271,7 +271,7 @@ in
         DBName = cfg.database.name;
         DBUser = cfg.database.user;
         SocketDir = runtimeDir;
-        FpingLocation = "/run/wrappers/bin/fping";
+        FpingLocation = "${config.security.wrapperDir}/fping";
         LoadModule = builtins.attrNames cfg.modules;
       }
       (mkIf (cfg.database.createLocally != true) { DBPort = cfg.database.port; })
diff --git a/nixos/modules/services/monitoring/zabbix-server.nix b/nixos/modules/services/monitoring/zabbix-server.nix
index 3fd18ce2d6d1..84b9171eddca 100644
--- a/nixos/modules/services/monitoring/zabbix-server.nix
+++ b/nixos/modules/services/monitoring/zabbix-server.nix
@@ -262,7 +262,7 @@ in
         DBUser = cfg.database.user;
         PidFile = "${runtimeDir}/zabbix_server.pid";
         SocketDir = runtimeDir;
-        FpingLocation = "/run/wrappers/bin/fping";
+        FpingLocation = "${config.security.wrapperDir}/fping";
         LoadModule = builtins.attrNames cfg.modules;
       }
       (mkIf (cfg.database.createLocally != true) { DBPort = cfg.database.port; })
diff --git a/nixos/modules/services/network-filesystems/samba.nix b/nixos/modules/services/network-filesystems/samba.nix
index 9cc5a49168f6..1fde6415528e 100644
--- a/nixos/modules/services/network-filesystems/samba.nix
+++ b/nixos/modules/services/network-filesystems/samba.nix
@@ -170,7 +170,8 @@ in
             };
             global."passwd program" = lib.mkOption {
               type = lib.types.str;
-              default = "/run/wrappers/bin/passwd %u";
+              default = "${config.security.wrapperDir}/passwd %u";
+              defaultText = lib.literalExpression ''"''${config.security.wrapperDir}/passwd %u"'';
               description = "Path to a program that can be used to set UNIX user passwords.";
             };
           };
@@ -178,24 +179,35 @@ in
         default = {
           "global" = {
             "security" = "user";
-            "passwd program" = "/run/wrappers/bin/passwd %u";
+            "passwd program" = "${config.security.wrapperDir}/passwd %u";
             "invalid users" = [ "root" ];
           };
         };
-        example = {
-          "global" = {
-            "security" = "user";
-            "passwd program" = "/run/wrappers/bin/passwd %u";
-            "invalid users" = [ "root" ];
-          };
-          "public" = {
-            "path" = "/srv/public";
-            "read only" = "yes";
-            "browseable" = "yes";
-            "guest ok" = "yes";
-            "comment" = "Public samba share.";
-          };
-        };
+        defaultText = lib.literalExpression ''
+          {
+            "global" = {
+              "security" = "user";
+              "passwd program" = "''${config.security.wrapperDir}/passwd %u";
+              "invalid users" = [ "root" ];
+            };
+          }
+        '';
+        example = lib.literalExpression ''
+          {
+            "global" = {
+              "security" = "user";
+              "passwd program" = "''${config.security.wrapperDir}/passwd %u";
+              "invalid users" = [ "root" ];
+            };
+            "public" = {
+              "path" = "/srv/public";
+              "read only" = "yes";
+              "browseable" = "yes";
+              "guest ok" = "yes";
+              "comment" = "Public samba share.";
+            };
+          }
+        '';
         description = ''
           Configuration file for the Samba suite in ini format.
           This file is located in /etc/samba/smb.conf
diff --git a/nixos/modules/services/networking/gns3-server.nix b/nixos/modules/services/networking/gns3-server.nix
index 769cde21bc20..77b48f80a5c3 100644
--- a/nixos/modules/services/networking/gns3-server.nix
+++ b/nixos/modules/services/networking/gns3-server.nix
@@ -168,7 +168,7 @@ in
           };
         }
         (lib.mkIf (cfg.ubridge.enable) {
-          Server.ubridge_path = lib.mkDefault "/run/wrappers/bin/ubridge";
+          Server.ubridge_path = lib.mkDefault "${config.security.wrapperDir}/ubridge";
         })
         (lib.mkIf (cfg.auth.enable) {
           Server = {
diff --git a/nixos/modules/services/networking/smokeping.nix b/nixos/modules/services/networking/smokeping.nix
index 483f579b354a..2044976ebeb9 100644
--- a/nixos/modules/services/networking/smokeping.nix
+++ b/nixos/modules/services/networking/smokeping.nix
@@ -249,7 +249,7 @@ in
       sendmail = mkOption {
         type = types.nullOr types.path;
         default = null;
-        example = "/run/wrappers/bin/sendmail";
+        example = literalExpression ''"''${config.security.wrapperDir}/sendmail"'';
         description = "Use this sendmail compatible script to deliver alerts";
       };
       smokeMailTemplate = mkOption {
diff --git a/nixos/modules/services/scheduling/cron.nix b/nixos/modules/services/scheduling/cron.nix
index b6e43097f2d6..e4d8ee805b68 100644
--- a/nixos/modules/services/scheduling/cron.nix
+++ b/nixos/modules/services/scheduling/cron.nix
@@ -24,7 +24,7 @@ let
   cronNixosPkg = pkgs.cron.override {
     # The mail.nix nixos module, if there is any local mail system enabled,
     # should have sendmail in this path.
-    sendmailPath = "/run/wrappers/bin/sendmail";
+    sendmailPath = "${config.security.wrapperDir}/sendmail";
   };
 
   allFiles =
diff --git a/nixos/modules/services/scheduling/fcron.nix b/nixos/modules/services/scheduling/fcron.nix
index 9beebb6dba6c..628b876423b3 100644
--- a/nixos/modules/services/scheduling/fcron.nix
+++ b/nixos/modules/services/scheduling/fcron.nix
@@ -104,7 +104,10 @@ in
               let
                 isSendmailWrapped = lib.hasAttr "sendmail" config.security.wrappers;
                 sendmailPath =
-                  if isSendmailWrapped then "/run/wrappers/bin/sendmail" else "${config.system.path}/bin/sendmail";
+                  if isSendmailWrapped then
+                    "${config.security.wrapperDir}/sendmail"
+                  else
+                    "${config.system.path}/bin/sendmail";
               in
               pkgs.writeText "fcron.conf" ''
                 fcrontabs   =       /var/spool/fcron
@@ -166,7 +169,7 @@ in
           --group fcron \
           --directory /var/spool/fcron
         # load system crontab file
-        /run/wrappers/bin/fcrontab -u systab - < ${pkgs.writeText "systab" cfg.systab}
+        ${config.security.wrapperDir}/fcrontab -u systab - < ${pkgs.writeText "systab" cfg.systab}
       '';
 
       serviceConfig = {
diff --git a/nixos/modules/services/web-apps/agorakit.nix b/nixos/modules/services/web-apps/agorakit.nix
index 583f68ee5881..2a375c0d4e2f 100644
--- a/nixos/modules/services/web-apps/agorakit.nix
+++ b/nixos/modules/services/web-apps/agorakit.nix
@@ -20,7 +20,7 @@ let
     cd ${agorakit}
     sudo() {
       if [[ "$USER" != ${user} ]]; then
-        exec /run/wrappers/bin/sudo -u ${user} "$@"
+        exec ${config.security.wrapperDir}/sudo -u ${user} "$@"
       else
         exec "$@"
       fi
diff --git a/nixos/modules/services/web-apps/bookstack.nix b/nixos/modules/services/web-apps/bookstack.nix
index 8c9a776c56f7..0a8ef6342584 100644
--- a/nixos/modules/services/web-apps/bookstack.nix
+++ b/nixos/modules/services/web-apps/bookstack.nix
@@ -19,7 +19,7 @@ let
     cd ${bookstack}
     sudo=exec
     if [[ "$USER" != ${user} ]]; then
-      sudo='exec /run/wrappers/bin/sudo -u ${user}'
+      sudo='exec ${config.security.wrapperDir}/sudo -u ${user}'
     fi
     $sudo ${pkgs.php}/bin/php artisan $*
   '';
diff --git a/nixos/modules/services/web-apps/healthchecks.nix b/nixos/modules/services/web-apps/healthchecks.nix
index 866e59ffbf83..8fe206e3099a 100644
--- a/nixos/modules/services/web-apps/healthchecks.nix
+++ b/nixos/modules/services/web-apps/healthchecks.nix
@@ -27,7 +27,7 @@ let
   healthchecksManageScript = pkgs.writeShellScriptBin "healthchecks-manage" ''
     sudo=exec
     if [[ "$USER" != "${cfg.user}" ]]; then
-      sudo='exec /run/wrappers/bin/sudo -u ${cfg.user} --preserve-env --preserve-env=PYTHONPATH'
+      sudo='exec ${config.security.wrapperDir}/sudo -u ${cfg.user} --preserve-env --preserve-env=PYTHONPATH'
     fi
     export $(cat ${environmentFile} | xargs)
     ${lib.optionalString (cfg.settingsFile != null) "export $(cat ${cfg.settingsFile} | xargs)"}
diff --git a/nixos/modules/services/web-apps/mastodon.nix b/nixos/modules/services/web-apps/mastodon.nix
index 532202497e73..e12fa59bab4c 100644
--- a/nixos/modules/services/web-apps/mastodon.nix
+++ b/nixos/modules/services/web-apps/mastodon.nix
@@ -117,7 +117,7 @@ let
 
     sudo=exec
     if [[ "$USER" != ${cfg.user} ]]; then
-      sudo='exec /run/wrappers/bin/sudo -u ${cfg.user} --preserve-env'
+      sudo='exec ${config.security.wrapperDir}/sudo -u ${cfg.user} --preserve-env'
     fi
     $sudo ${cfg.package}/bin/tootctl "$@"
   '';
diff --git a/nixos/modules/services/web-apps/mediagoblin.nix b/nixos/modules/services/web-apps/mediagoblin.nix
index a6f2e5cdd0a3..6dfb789320f5 100644
--- a/nixos/modules/services/web-apps/mediagoblin.nix
+++ b/nixos/modules/services/web-apps/mediagoblin.nix
@@ -187,7 +187,7 @@ in
       (pkgs.writeShellScriptBin "mediagoblin-gmg" ''
         sudo=exec
         if [[ "$USER" != mediagoblin ]]; then
-         sudo='exec /run/wrappers/bin/sudo -u mediagoblin'
+         sudo='exec ${config.security.wrapperDir}/sudo -u mediagoblin'
         fi
         $sudo sh -c "cd /var/lib/mediagoblin; env GI_TYPELIB_PATH=${GI_TYPELIB_PATH} ${lib.getExe' finalPackage "gmg"} $@"
       '')
diff --git a/nixos/modules/services/web-apps/mediawiki.nix b/nixos/modules/services/web-apps/mediawiki.nix
index 45ebc544a834..6c564569ddba 100644
--- a/nixos/modules/services/web-apps/mediawiki.nix
+++ b/nixos/modules/services/web-apps/mediawiki.nix
@@ -58,7 +58,7 @@ let
     #!${pkgs.runtimeShell}
     become=(exec)
     if [[ "$(id -u)" != ${user} ]]; then
-      become=(exec /run/wrappers/bin/sudo -u ${user} --)
+      become=(exec ${config.security.wrapperDir}/sudo -u ${user} --)
     fi
     "${"$"}{become[@]}" ${placeholder "out"}/bin/mediawiki-maintenance \
     EOF
diff --git a/nixos/modules/services/web-apps/monica.nix b/nixos/modules/services/web-apps/monica.nix
index 16263e70c2e8..f397ca14849a 100644
--- a/nixos/modules/services/web-apps/monica.nix
+++ b/nixos/modules/services/web-apps/monica.nix
@@ -21,7 +21,7 @@ with lib; let
     cd ${monica}
     sudo() {
       if [[ "$USER" != ${user} ]]; then
-        exec /run/wrappers/bin/sudo -u ${user} "$@"
+        exec ${config.security.wrapperDir}/sudo -u ${user} "$@"
       else
         exec "$@"
       fi
diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index b8e79022588d..1d8dc4a049fd 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -90,7 +90,7 @@ let
     cd ${webroot}
     sudo=exec
     if [[ "$USER" != nextcloud ]]; then
-      sudo='exec /run/wrappers/bin/sudo -u nextcloud'
+      sudo='exec ${config.security.wrapperDir}/sudo -u nextcloud'
     fi
     $sudo ${pkgs.coreutils}/bin/env \
       NEXTCLOUD_CONFIG_DIR="${datadir}/config" \
@@ -1085,7 +1085,7 @@ in {
           phpPackage = phpPackage;
           phpEnv = {
             NEXTCLOUD_CONFIG_DIR = "${datadir}/config";
-            PATH = "/run/wrappers/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/usr/bin:/bin";
+            PATH = "${config.security.wrapperDir}:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/usr/bin:/bin";
           };
           settings = mapAttrs (name: mkDefault) {
             "listen.owner" = config.services.nginx.user;
diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
index 41416e5e529e..2b07dc75cc92 100644
--- a/nixos/modules/services/web-apps/pixelfed.nix
+++ b/nixos/modules/services/web-apps/pixelfed.nix
@@ -22,7 +22,7 @@ let
     cd ${pixelfed}
     sudo=exec
     if [[ "$USER" != ${user} ]]; then
-      sudo='exec /run/wrappers/bin/sudo -u ${user}'
+      sudo='exec ${config.security.wrapperDir}/sudo -u ${user}'
     fi
     $sudo ${phpPackage}/bin/php artisan "$@"
   '';
diff --git a/nixos/modules/services/web-apps/pretalx.nix b/nixos/modules/services/web-apps/pretalx.nix
index c7d35d029963..eeb49493ff5a 100644
--- a/nixos/modules/services/web-apps/pretalx.nix
+++ b/nixos/modules/services/web-apps/pretalx.nix
@@ -306,7 +306,7 @@ in
         cd ${cfg.settings.filesystem.data}
         sudo=exec
         if [[ "$USER" != ${cfg.user} ]]; then
-          sudo='exec /run/wrappers/bin/sudo -u ${cfg.user} --preserve-env=PRETALX_CONFIG_FILE'
+          sudo='exec ${config.security.wrapperDir}/sudo -u ${cfg.user} --preserve-env=PRETALX_CONFIG_FILE'
         fi
         export PRETALX_CONFIG_FILE=${configFile}
         $sudo ${lib.getExe' pythonEnv "pretalx-manage"} "$@"
diff --git a/nixos/modules/services/web-apps/pretix.nix b/nixos/modules/services/web-apps/pretix.nix
index 75c95464d6fa..c8f0f7be0257 100644
--- a/nixos/modules/services/web-apps/pretix.nix
+++ b/nixos/modules/services/web-apps/pretix.nix
@@ -400,7 +400,7 @@ in
         cd ${cfg.settings.pretix.datadir}
         sudo=exec
         if [[ "$USER" != ${cfg.user} ]]; then
-          sudo='exec /run/wrappers/bin/sudo -u ${cfg.user} ${optionalString withRedis "-g redis-pretix"} --preserve-env=PRETIX_CONFIG_FILE'
+          sudo='exec ${config.security.wrapperDir}/sudo -u ${cfg.user} ${optionalString withRedis "-g redis-pretix"} --preserve-env=PRETIX_CONFIG_FILE'
         fi
         export PRETIX_CONFIG_FILE=${configFile}
         $sudo ${getExe' pythonEnv "pretix-manage"} "$@"
diff --git a/nixos/modules/services/web-apps/snipe-it.nix b/nixos/modules/services/web-apps/snipe-it.nix
index 07163d08d9b6..822098db1d27 100644
--- a/nixos/modules/services/web-apps/snipe-it.nix
+++ b/nixos/modules/services/web-apps/snipe-it.nix
@@ -23,7 +23,7 @@ let
     cd "${snipe-it}/share/php/snipe-it"
     sudo=exec
     if [[ "$USER" != ${user} ]]; then
-      sudo='exec /run/wrappers/bin/sudo -u ${user}'
+      sudo='exec ${config.security.wrapperDir}/sudo -u ${user}'
     fi
     $sudo ${phpPackage}/bin/php artisan $*
   '').overrideAttrs (old: {
diff --git a/nixos/modules/services/web-apps/sogo.nix b/nixos/modules/services/web-apps/sogo.nix
index c34896d1112e..d9c975b58867 100644
--- a/nixos/modules/services/web-apps/sogo.nix
+++ b/nixos/modules/services/web-apps/sogo.nix
@@ -90,7 +90,7 @@ in
         SOGoTimeZone = "${cfg.timezone}";
         SOGoLanguage = "${cfg.language}";
         // Paths
-        WOSendMail = "/run/wrappers/bin/sendmail";
+        WOSendMail = "${config.security.wrapperDir}/sendmail";
         SOGoMailSpoolPath = "/var/lib/sogo/spool";
         // Enable CSRF protection
         SOGoXSRFValidationEnabled = YES;
diff --git a/nixos/modules/virtualisation/incus.nix b/nixos/modules/virtualisation/incus.nix
index 76378ed90438..6dbd97e4a4db 100644
--- a/nixos/modules/virtualisation/incus.nix
+++ b/nixos/modules/virtualisation/incus.nix
@@ -11,7 +11,7 @@ let
 
   nvidiaEnabled = (lib.elem "nvidia" config.services.xserver.videoDrivers);
 
-  serverBinPath = ''/run/wrappers/bin:${pkgs.qemu_kvm}/libexec:${
+  serverBinPath = ''${config.security.wrapperDir}:${pkgs.qemu_kvm}/libexec:${
     lib.makeBinPath (
       with pkgs;
       [
