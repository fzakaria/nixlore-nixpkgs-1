From: "Jappie3" <jappie3+git@jappie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixos/dovecot: update for 2.4
Date: Sun, 25 May 2025 20:12:38 +0000
Message-ID: <410912.patch.04d1b2269c2a@nixpkgs.nixlore.dev>
In-Reply-To: <410912@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912/commits/04d1b2269c2abd20836ae76f252760489a3e8fd6
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2605.section.md   |   2 +
 nixos/modules/services/mail/dovecot.nix       | 367 +++++++++++++-----
 2 files changed, 268 insertions(+), 101 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2605.section.md b/nixos/doc/manual/release-notes/rl-2605.section.md
index fc7801aa0c1c..9f2fd47c487e 100644
--- a/nixos/doc/manual/release-notes/rl-2605.section.md
+++ b/nixos/doc/manual/release-notes/rl-2605.section.md
@@ -63,6 +63,8 @@ of pulling the upstream container image from Docker Hub. If you want the old beh
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
+- `services.dovecot` now supports the Dovecot 2.4 configuration format while maintaining compatibility with Dovecot 2.3.
+
 - `services.frp` now supports multiple instances through `services.frp.instances` to make it possible to run multiple frp clients or servers at the same time.
 
 - `services.openssh` now supports generating host SSH keys by setting `services.openssh.generateHostKeys = true` while leaving `services.openssh.enable` disabled.  This is particularly useful for systems that have no need of an SSH daemon but want SSH host keys for other purposes such as using agenix or sops-nix.
diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index 94e92d233786..515878d6818a 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -9,6 +9,7 @@ let
   inherit (lib)
     attrValues
     concatMapStringsSep
+    concatMapAttrsStringSep
     concatStrings
     concatStringsSep
     flatten
@@ -16,6 +17,7 @@ let
     literalExpression
     mapAttrsToList
     mkEnableOption
+    mkPackageOption
     mkIf
     mkOption
     mkRemovedOptionModule
@@ -29,11 +31,19 @@ let
     mapAttrs'
     listToAttrs
     filter
+    versionOlder
+    versionAtLeast
     ;
   inherit (lib.strings) match;
 
   cfg = config.services.dovecot2;
-  dovecotPkg = pkgs.dovecot;
+  dovecotPkg = cfg.package;
+  pigeonHolePkg =
+    if lib.versionAtLeast cfg.package.version "2.4" then
+      pkgs.dovecot_pigeonhole_2_4
+    else
+      pkgs.dovecot_pigeonhole_2_3;
+  sievec = lib.getExe' pigeonHolePkg "sievec";
 
   baseDir = "/run/dovecot2";
   stateDir = "/var/lib/dovecot";
@@ -105,107 +115,208 @@ let
     }) cfg.sieve.pipeBins
   );
 
-  dovecotConf = concatStrings [
-    ''
-      base_dir = ${baseDir}
-      protocols = ${concatStringsSep " " cfg.protocols}
-      sendmail_path = /run/wrappers/bin/sendmail
-      mail_plugin_dir = /run/current-system/sw/lib/dovecot/modules
-      # defining mail_plugins must be done before the first protocol {} filter because of https://doc.dovecot.org/configuration_manual/config_file/config_file_syntax/#variable-expansion
-      mail_plugins = $mail_plugins ${concatStringsSep " " cfg.mailPlugins.globally.enable}
-    ''
+  dovecotConf =
+    if versionAtLeast cfg.package.version "2.4" then
+      concatStrings [
 
-    (concatStringsSep "\n" (
-      mapAttrsToList (protocol: plugins: ''
-        protocol ${protocol} {
-          mail_plugins = $mail_plugins ${concatStringsSep " " plugins.enable}
-        }
-      '') cfg.mailPlugins.perProtocol
-    ))
+        ''
+          dovecot_config_version = ${cfg.settings.configVersion}
+          dovecot_storage_version = ${cfg.settings.storageVersion}
+          base_dir = ${baseDir}
+          protocols = ${concatStringsSep " " cfg.protocols}
+          sendmail_path = /run/wrappers/bin/sendmail
+          mail_plugin_dir = /run/current-system/sw/lib/dovecot/modules
+          # defining mail_plugins must be done before the first protocol {} filter because of https://doc.dovecot.org/2.4.0/core/settings/syntax.html#variable-expansion
+          mail_plugins = ${concatStringsSep " " cfg.mailPlugins.globally.enable}
+        ''
+
+        (concatMapAttrsStringSep "\n" (protocol: plugins: ''
+          protocol ${protocol} {
+            mail_plugins = ${concatStringsSep " " cfg.mailPlugins.globally.enable} ${concatStringsSep " " plugins.enable}
+          }
+        '') cfg.mailPlugins.perProtocol)
+
+        (
+          if cfg.sslServerCert == null then
+            ''
+              ssl = no
+              auth_allow_cleartext = yes
+            ''
+          else
+            ''
+              ssl_server_cert_file = ${cfg.sslServerCert}
+              ssl_server_key_file = ${cfg.sslServerKey}
+              ${optionalString (cfg.sslCACert != null) "ssl_server_ca_file = ${cfg.sslCACert}"}
+              ${optionalString cfg.enableDHE "ssl_server_dh_file = ${config.security.dhparams.params.dovecot2.path}"}
+              auth_allow_cleartext = no
+            ''
+        )
 
-    (
-      if cfg.sslServerCert == null then
         ''
-          ssl = no
-          disable_plaintext_auth = no
+          default_internal_user = ${cfg.user}
+          default_internal_group = ${cfg.group}
+          ${optionalString (cfg.mailUser != null) "mail_uid = ${cfg.mailUser}"}
+          ${optionalString (cfg.mailGroup != null) "mail_gid = ${cfg.mailGroup}"}
+
+          mail_driver = ${cfg.mailDriver}
+          mail_path = ${cfg.mailLocation}
+
+          maildir_copy_with_hardlinks = yes
+          pop3_uidl_format = %{uidvalidity}%{uid}
+
+          auth_mechanisms = plain login
+
+          service auth {
+            user = root
+          }
         ''
-      else
+
+        (optionalString cfg.enablePAM ''
+          userdb passwd {
+            driver = passwd
+          }
+
+          passdb pam {
+            driver = pam
+            service_name = dovecot2
+            ${optionalString cfg.showPAMFailure "failure_show_msg=yes"}
+          }
+        '')
+
+        (optionalString (cfg.mailboxes != { }) ''
+          namespace inbox {
+            inbox=yes
+            ${concatStringsSep "\n" (map mailboxConfig (attrValues cfg.mailboxes))}
+          }
+        '')
+
+        (optionalString cfg.enableQuota ''
+          service quota-status {
+            executable = ${dovecotPkg}/libexec/dovecot/quota-status -p postfix
+            inet_listener quota-status {
+              port = ${cfg.quotaPort}
+            }
+            client_limit = 1
+          }
+
+          quota_storage_size = ${cfg.quotaGlobalPerUser}
+          quota_status_success = DUNNO
+          quota_status_nouser = DUNNO
+          quota_status_overquota = "552 5.2.2 Mailbox is full"
+          quota_storage_grace = 10 M
+        '')
+
+        # General plugin settings:
+        # - sieve is mostly generated here, refer to `pluginSettings` to follow
+        # the control flow.
+        (concatMapAttrsStringSep "\n" (key: value: ''
+          ${key} = ${value}
+        '') cfg.pluginSettings)
+
+        cfg.extraConfig
+      ]
+    else
+      concatStrings [
         ''
-          ssl_cert = <${cfg.sslServerCert}
-          ssl_key = <${cfg.sslServerKey}
-          ${optionalString (cfg.sslCACert != null) ("ssl_ca = <" + cfg.sslCACert)}
-          ${optionalString cfg.enableDHE ''ssl_dh = <${config.security.dhparams.params.dovecot2.path}''}
-          disable_plaintext_auth = yes
+          base_dir = ${baseDir}
+          protocols = ${concatStringsSep " " cfg.protocols}
+          sendmail_path = /run/wrappers/bin/sendmail
+          mail_plugin_dir = /run/current-system/sw/lib/dovecot/modules
+          # defining mail_plugins must be done before the first protocol {} filter because of https://doc.dovecot.org/configuration_manual/config_file/config_file_syntax/#variable-expansion
+          mail_plugins = $mail_plugins ${concatStringsSep " " cfg.mailPlugins.globally.enable}
         ''
-    )
 
-    ''
-      default_internal_user = ${cfg.user}
-      default_internal_group = ${cfg.group}
-      ${optionalString (cfg.mailUser != null) "mail_uid = ${cfg.mailUser}"}
-      ${optionalString (cfg.mailGroup != null) "mail_gid = ${cfg.mailGroup}"}
+        (concatStringsSep "\n" (
+          mapAttrsToList (protocol: plugins: ''
+            protocol ${protocol} {
+              mail_plugins = $mail_plugins ${concatStringsSep " " plugins.enable}
+            }
+          '') cfg.mailPlugins.perProtocol
+        ))
+
+        (
+          if cfg.sslServerCert == null then
+            ''
+              ssl = no
+              disable_plaintext_auth = no
+            ''
+          else
+            ''
+              ssl_cert = <${cfg.sslServerCert}
+              ssl_key = <${cfg.sslServerKey}
+              ${optionalString (cfg.sslCACert != null) ("ssl_ca = <" + cfg.sslCACert)}
+              ${optionalString cfg.enableDHE ''ssl_dh = <${config.security.dhparams.params.dovecot2.path}''}
+              disable_plaintext_auth = yes
+            ''
+        )
 
-      mail_location = ${cfg.mailLocation}
+        ''
+          default_internal_user = ${cfg.user}
+          default_internal_group = ${cfg.group}
+          ${optionalString (cfg.mailUser != null) "mail_uid = ${cfg.mailUser}"}
+          ${optionalString (cfg.mailGroup != null) "mail_gid = ${cfg.mailGroup}"}
 
-      maildir_copy_with_hardlinks = yes
-      pop3_uidl_format = %08Xv%08Xu
+          mail_location = ${cfg.mailLocation}
 
-      auth_mechanisms = plain login
+          maildir_copy_with_hardlinks = yes
+          pop3_uidl_format = %08Xv%08Xu
 
-      service auth {
-        user = root
-      }
-    ''
+          auth_mechanisms = plain login
 
-    (optionalString cfg.enablePAM ''
-      userdb {
-        driver = passwd
-      }
+          service auth {
+            user = root
+          }
+        ''
 
-      passdb {
-        driver = pam
-        args = ${optionalString cfg.showPAMFailure "failure_show_msg=yes"} dovecot2
-      }
-    '')
+        (optionalString cfg.enablePAM ''
+          userdb {
+            driver = passwd
+          }
 
-    (optionalString (cfg.mailboxes != { }) ''
-      namespace inbox {
-        inbox=yes
-        ${concatStringsSep "\n" (map mailboxConfig (attrValues cfg.mailboxes))}
-      }
-    '')
+          passdb {
+            driver = pam
+            args = ${optionalString cfg.showPAMFailure "failure_show_msg=yes"} dovecot2
+          }
+        '')
 
-    (optionalString cfg.enableQuota ''
-      service quota-status {
-        executable = ${dovecotPkg}/libexec/dovecot/quota-status -p postfix
-        inet_listener {
-          port = ${cfg.quotaPort}
-        }
-        client_limit = 1
-      }
+        (optionalString (cfg.mailboxes != { }) ''
+          namespace inbox {
+            inbox=yes
+            ${concatStringsSep "\n" (map mailboxConfig (attrValues cfg.mailboxes))}
+          }
+        '')
+
+        (optionalString cfg.enableQuota ''
+          service quota-status {
+            executable = ${dovecotPkg}/libexec/dovecot/quota-status -p postfix
+            inet_listener {
+              port = ${cfg.quotaPort}
+            }
+            client_limit = 1
+          }
 
-      plugin {
-        quota_rule = *:storage=${cfg.quotaGlobalPerUser}
-        quota = count:User quota # per virtual mail user quota
-        quota_status_success = DUNNO
-        quota_status_nouser = DUNNO
-        quota_status_overquota = "552 5.2.2 Mailbox is full"
-        quota_grace = 10%%
-        quota_vsizes = yes
-      }
-    '')
+          plugin {
+            quota_rule = *:storage=${cfg.quotaGlobalPerUser}
+            quota = count:User quota # per virtual mail user quota
+            quota_status_success = DUNNO
+            quota_status_nouser = DUNNO
+            quota_status_overquota = "552 5.2.2 Mailbox is full"
+            quota_grace = 10%%
+            quota_vsizes = yes
+          }
+        '')
 
-    # General plugin settings:
-    # - sieve is mostly generated here, refer to `pluginSettings` to follow
-    # the control flow.
-    ''
-      plugin {
-        ${concatStringsSep "\n" (mapAttrsToList (key: value: "  ${key} = ${value}") cfg.pluginSettings)}
-      }
-    ''
+        # General plugin settings:
+        # - sieve is mostly generated here, refer to `pluginSettings` to follow
+        # the control flow.
+        ''
+          plugin {
+            ${concatStringsSep "\n" (mapAttrsToList (key: value: "  ${key} = ${value}") cfg.pluginSettings)}
+          }
+        ''
 
-    cfg.extraConfig
-  ];
+        cfg.extraConfig
+      ];
 
   mailboxConfig =
     mailbox:
@@ -272,7 +383,6 @@ let
 in
 {
   imports = [
-    (mkRemovedOptionModule [ "services" "dovecot2" "package" ] "")
     (mkRemovedOptionModule [
       "services"
       "dovecot2"
@@ -287,6 +397,25 @@ in
   options.services.dovecot2 = {
     enable = mkEnableOption "the dovecot 2.x POP3/IMAP server";
 
+    package = mkPackageOption pkgs "dovecot" { } // {
+      default =
+        if versionAtLeast config.system.stateVersion "26.05" then pkgs.dovecot else pkgs.dovecot_2_3;
+    };
+
+    settings.configVersion = mkOption {
+      default = if versionAtLeast cfg.package.version "2.4" then cfg.package.version else null;
+      defaultText = lib.literalMD "Dovecot [{option}`package`](#opt-services.dovecot2.package)'s version or `null` when older than 2.4";
+      type = with lib.types; nullOr str;
+      description = "Dovecot configuration version, uses the same versioning as Dovecot.";
+    };
+
+    settings.storageVersion = mkOption {
+      default = if versionAtLeast cfg.package.version "2.4" then cfg.package.version else null;
+      defaultText = lib.literalMD "Dovecot [{option}`package`](#opt-services.dovecot2.package)'s version or `null` when older than 2.4";
+      type = with lib.types; nullOr str;
+      description = "Dovecot storage file format version, uses the same versioning as Dovecot.";
+    };
+
     enablePop3 = mkEnableOption "starting the POP3 listener (when Dovecot is enabled)";
 
     enableImap = mkEnableOption "starting the IMAP listener (when Dovecot is enabled)" // {
@@ -377,12 +506,31 @@ in
       apply = v: if v != null then v else pkgs.writeText "dovecot.conf" dovecotConf;
     };
 
+    mailDriver = mkOption {
+      type = types.str;
+      default = "maildir";
+      example = "maildir";
+      description = ''
+        Mail driver to use. This setting used to be included in {option}`services.dovecot2.mailLocation`,
+        but in Dovecot 2.4 the underlying Dovecot option got split into `mail_path` & `mail_driver`.
+        This option has no effect on Dovecot 2.3.
+      '';
+    };
+
     mailLocation = mkOption {
       type = types.str;
-      default = "maildir:/var/spool/mail/%u"; # Same as inbox, as postfix
+      default =
+        if versionAtLeast cfg.package.version "2.4" then
+          "/var/spool/mail/\${user}"
+        else
+          "maildir:/var/spool/mail/%u"; # Same as inbox, as postfix
+      defaultText = lib.literalMD ''
+        `"/var/spool/mail/\''${user}"` for Dovecot 2.4 and above, `"maildir:/var/spool/mail/%u"` for Dovecot 2.3
+      '';
       example = "maildir:~/mail:INBOX=/var/spool/mail/%u";
       description = ''
-        Location that dovecot will use for mail folders. Dovecot mail_location option.
+        Location that dovecot will use for mail folders. Dovecot mail_location or mail_path option
+        (depending on the version of Dovecot - 2.3 or 2.4).
       '';
     };
 
@@ -401,8 +549,8 @@ in
     createMailUser =
       mkEnableOption ''
         automatically creating the user
-              given in {option}`services.dovecot.user` and the group
-              given in {option}`services.dovecot.group`''
+              given in {option}`services.dovecot.mailUser` and the group
+              given in {option}`services.dovecot.mailGroup`''
       // {
         default = true;
       };
@@ -645,14 +793,24 @@ in
       sieve.globalExtensions = optional (cfg.sieve.pipeBins != [ ]) "vnd.dovecot.pipe";
 
       pluginSettings = lib.mapAttrs (n: lib.mkDefault) (
-        {
-          sieve_plugins = concatStringsSep " " cfg.sieve.plugins;
-          sieve_extensions = concatStringsSep " " (map (el: "+${el}") cfg.sieve.extensions);
-          sieve_global_extensions = concatStringsSep " " (map (el: "+${el}") cfg.sieve.globalExtensions);
-          sieve_pipe_bin_dir = sievePipeBinScriptDirectory;
-        }
-        // sieveScriptSettings
-        // imapSieveMailboxSettings
+        if versionAtLeast cfg.package.version "2.4" then
+          {
+            sieve_plugins = concatStringsSep " " cfg.sieve.plugins;
+            sieve_extensions = concatStringsSep " " cfg.sieve.extensions;
+            sieve_global_extensions = concatStringsSep " " cfg.sieve.globalExtensions;
+            sieve_pipe_bin_dir = sievePipeBinScriptDirectory;
+          }
+          // sieveScriptSettings
+          // imapSieveMailboxSettings
+        else
+          {
+            sieve_plugins = concatStringsSep " " cfg.sieve.plugins;
+            sieve_extensions = concatStringsSep " " (map (el: "+${el}") cfg.sieve.extensions);
+            sieve_global_extensions = concatStringsSep " " (map (el: "+${el}") cfg.sieve.globalExtensions);
+            sieve_pipe_bin_dir = sievePipeBinScriptDirectory;
+          }
+          // sieveScriptSettings
+          // imapSieveMailboxSettings
       );
     };
 
@@ -770,7 +928,7 @@ in
             else
               cp -p '${from}' '${stateDir}/sieve/${to}'
             fi
-            ${pkgs.dovecot_pigeonhole}/bin/sievec '${stateDir}/sieve/${to}'
+            ${sievec} '${stateDir}/sieve/${to}'
           '') cfg.sieve.scripts
         )}
         chown -R '${cfg.mailUser}:${cfg.mailGroup}' '${stateDir}/sieve'
@@ -782,11 +940,11 @@ in
           el:
           optionalString (el.before != null) ''
             cp -p ${el.before} ${stateDir}/imapsieve/before/${baseNameOf el.before}
-            ${pkgs.dovecot_pigeonhole}/bin/sievec '${stateDir}/imapsieve/before/${baseNameOf el.before}'
+            ${sievec} '${stateDir}/imapsieve/before/${baseNameOf el.before}'
           ''
           + optionalString (el.after != null) ''
             cp -p ${el.after} ${stateDir}/imapsieve/after/${baseNameOf el.after}
-            ${pkgs.dovecot_pigeonhole}/bin/sievec '${stateDir}/imapsieve/after/${baseNameOf el.after}'
+            ${sievec} '${stateDir}/imapsieve/after/${baseNameOf el.after}'
           ''
         ) cfg.imapsieve.mailbox}
 
@@ -798,7 +956,14 @@ in
 
     environment.systemPackages = [ dovecotPkg ];
 
-    warnings = warnAboutExtraConfigCollisions;
+    warnings =
+      warnAboutExtraConfigCollisions
+      ++ optional (versionOlder cfg.package.version "2.4") ''
+        While Dovecot 2.3 is not yet deprecated or EOL,
+        there is a newer version available in Nixpkgs (Dovecot 2.4).
+        Check https://doc.dovecot.org/2.4.0/installation/upgrade/2.3-to-2.4.html
+        before upgrading.
+      '';
 
     assertions = [
       {
