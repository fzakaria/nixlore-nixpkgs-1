From: "Jappie3" <jappie3+git@jappie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] nixos/dovecot: add settings option (rfc42)
Date: Sun, 25 May 2025 20:12:39 +0000
Message-ID: <410912.patch.6cc069c68101@nixpkgs.nixlore.dev>
In-Reply-To: <410912@nixpkgs.nixlore.dev>
References: <410912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/410912/commits/6cc069c68101ac7aa2878c8dfbf8994aed839f26
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/dovecot.nix | 896 +++++++++++-------------
 1 file changed, 408 insertions(+), 488 deletions(-)

diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index 515878d6818a..6980723849d2 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -7,10 +7,20 @@
 
 let
   inherit (lib)
-    attrValues
+    isInt
+    isBool
+    isString
+    isAttrs
+    isList
+    isPath
+    isDerivation
+    filter
+    all
+    splitString
+    elemAt
+    traceSeq
+    attrsToList
     concatMapStringsSep
-    concatMapAttrsStringSep
-    concatStrings
     concatStringsSep
     flatten
     imap1
@@ -22,6 +32,8 @@ let
     mkOption
     mkRemovedOptionModule
     optional
+    optionals
+    mkDefault
     optionalAttrs
     optionalString
     singleton
@@ -30,11 +42,9 @@ let
     nameValuePair
     mapAttrs'
     listToAttrs
-    filter
     versionOlder
     versionAtLeast
     ;
-  inherit (lib.strings) match;
 
   cfg = config.services.dovecot2;
   dovecotPkg = cfg.package;
@@ -51,6 +61,7 @@ let
   sieveScriptSettings = mapAttrs' (
     to: _: nameValuePair "sieve_${to}" "${stateDir}/sieve/${to}"
   ) cfg.sieve.scripts;
+
   imapSieveMailboxSettings = listToAttrs (
     flatten (
       imap1 (
@@ -79,33 +90,12 @@ let
     )
   );
 
-  mkExtraConfigCollisionWarning = term: ''
-    You referred to ${term} in `services.dovecot2.extraConfig`.
-
-    Due to gradual transition to structured configuration for plugin configuration, it is possible
-    this will cause your plugin configuration to be ignored.
-
-    Consider setting `services.dovecot2.pluginSettings.${term}` instead.
-  '';
-
-  # Those settings are automatically set based on other parts
-  # of this module.
-  automaticallySetPluginSettings = [
-    "sieve_plugins"
-    "sieve_extensions"
-    "sieve_global_extensions"
-    "sieve_pipe_bin_dir"
-  ]
-  ++ (builtins.attrNames sieveScriptSettings)
-  ++ (builtins.attrNames imapSieveMailboxSettings);
-
-  # The idea is to match everything that looks like `$term =`
-  # but not `# $term something something`
-  # or `# $term = some value` because those are comments.
-  configContainsSetting = lines: term: (match "[[:blank:]]*${term}[[:blank:]]*=.*" lines) != null;
-
-  warnAboutExtraConfigCollisions = map mkExtraConfigCollisionWarning (
-    filter (configContainsSetting cfg.extraConfig) automaticallySetPluginSettings
+  sievePlugins = concatStringsSep " " (
+    cfg.sieve.plugins
+    ++ optional (
+      cfg.imapsieve.mailbox != [ ] && versionOlder cfg.package.version "2.4"
+    ) "sieve_imapsieve"
+    ++ optional (cfg.sieve.pipeBins != [ ]) "sieve_extprograms"
   );
 
   sievePipeBinScriptDirectory = pkgs.linkFarm "sieve-pipe-bins" (
@@ -115,271 +105,68 @@ let
     }) cfg.sieve.pipeBins
   );
 
-  dovecotConf =
-    if versionAtLeast cfg.package.version "2.4" then
-      concatStrings [
-
-        ''
-          dovecot_config_version = ${cfg.settings.configVersion}
-          dovecot_storage_version = ${cfg.settings.storageVersion}
-          base_dir = ${baseDir}
-          protocols = ${concatStringsSep " " cfg.protocols}
-          sendmail_path = /run/wrappers/bin/sendmail
-          mail_plugin_dir = /run/current-system/sw/lib/dovecot/modules
-          # defining mail_plugins must be done before the first protocol {} filter because of https://doc.dovecot.org/2.4.0/core/settings/syntax.html#variable-expansion
-          mail_plugins = ${concatStringsSep " " cfg.mailPlugins.globally.enable}
-        ''
-
-        (concatMapAttrsStringSep "\n" (protocol: plugins: ''
-          protocol ${protocol} {
-            mail_plugins = ${concatStringsSep " " cfg.mailPlugins.globally.enable} ${concatStringsSep " " plugins.enable}
-          }
-        '') cfg.mailPlugins.perProtocol)
-
-        (
-          if cfg.sslServerCert == null then
-            ''
-              ssl = no
-              auth_allow_cleartext = yes
-            ''
-          else
-            ''
-              ssl_server_cert_file = ${cfg.sslServerCert}
-              ssl_server_key_file = ${cfg.sslServerKey}
-              ${optionalString (cfg.sslCACert != null) "ssl_server_ca_file = ${cfg.sslCACert}"}
-              ${optionalString cfg.enableDHE "ssl_server_dh_file = ${config.security.dhparams.params.dovecot2.path}"}
-              auth_allow_cleartext = no
-            ''
-        )
-
-        ''
-          default_internal_user = ${cfg.user}
-          default_internal_group = ${cfg.group}
-          ${optionalString (cfg.mailUser != null) "mail_uid = ${cfg.mailUser}"}
-          ${optionalString (cfg.mailGroup != null) "mail_gid = ${cfg.mailGroup}"}
-
-          mail_driver = ${cfg.mailDriver}
-          mail_path = ${cfg.mailLocation}
-
-          maildir_copy_with_hardlinks = yes
-          pop3_uidl_format = %{uidvalidity}%{uid}
-
-          auth_mechanisms = plain login
-
-          service auth {
-            user = root
-          }
-        ''
-
-        (optionalString cfg.enablePAM ''
-          userdb passwd {
-            driver = passwd
-          }
-
-          passdb pam {
-            driver = pam
-            service_name = dovecot2
-            ${optionalString cfg.showPAMFailure "failure_show_msg=yes"}
-          }
-        '')
-
-        (optionalString (cfg.mailboxes != { }) ''
-          namespace inbox {
-            inbox=yes
-            ${concatStringsSep "\n" (map mailboxConfig (attrValues cfg.mailboxes))}
-          }
-        '')
-
-        (optionalString cfg.enableQuota ''
-          service quota-status {
-            executable = ${dovecotPkg}/libexec/dovecot/quota-status -p postfix
-            inet_listener quota-status {
-              port = ${cfg.quotaPort}
-            }
-            client_limit = 1
-          }
-
-          quota_storage_size = ${cfg.quotaGlobalPerUser}
-          quota_status_success = DUNNO
-          quota_status_nouser = DUNNO
-          quota_status_overquota = "552 5.2.2 Mailbox is full"
-          quota_storage_grace = 10 M
-        '')
-
-        # General plugin settings:
-        # - sieve is mostly generated here, refer to `pluginSettings` to follow
-        # the control flow.
-        (concatMapAttrsStringSep "\n" (key: value: ''
-          ${key} = ${value}
-        '') cfg.pluginSettings)
-
-        cfg.extraConfig
-      ]
+  yesOrNo = v: if v then "yes" else "no";
+
+  toOption =
+    i: n: v:
+    "${i}${toString n} = ${v}";
+
+  formatKeyValue =
+    indent: n: v:
+    if (v == null) then
+      ""
+    else if isInt v then
+      toOption indent n (toString v)
+    else if isBool v then
+      toOption indent n (yesOrNo v)
+    else if isString v then
+      toOption indent n v
+    else if isList v then
+      if all isString v then
+        toOption indent n (concatStringsSep " " v)
+      else
+        map (formatKeyValue indent n) v
+    else if isPath v || isDerivation v then
+      # paths -> copy to store
+      # derivations -> just use output path instead of looping over the attrs
+      toOption indent n "${v}"
+    else if isAttrs v then
+      let
+        sectionType = v._section.type;
+        sectionName = v._section.name;
+        sectionTitle = concatStringsSep " " (
+          filter (s: s != null) [
+            sectionType
+            sectionName
+          ]
+        );
+      in
+      concatStringsSep "\n" (
+        [
+          "${indent}${sectionTitle} {"
+        ]
+        ++ (mapAttrsToList (formatKeyValue "${indent}  ") (removeAttrs v [ "_section" ]))
+        ++ [ "${indent}}" ]
+      )
     else
-      concatStrings [
-        ''
-          base_dir = ${baseDir}
-          protocols = ${concatStringsSep " " cfg.protocols}
-          sendmail_path = /run/wrappers/bin/sendmail
-          mail_plugin_dir = /run/current-system/sw/lib/dovecot/modules
-          # defining mail_plugins must be done before the first protocol {} filter because of https://doc.dovecot.org/configuration_manual/config_file/config_file_syntax/#variable-expansion
-          mail_plugins = $mail_plugins ${concatStringsSep " " cfg.mailPlugins.globally.enable}
-        ''
-
-        (concatStringsSep "\n" (
-          mapAttrsToList (protocol: plugins: ''
-            protocol ${protocol} {
-              mail_plugins = $mail_plugins ${concatStringsSep " " plugins.enable}
-            }
-          '') cfg.mailPlugins.perProtocol
-        ))
-
-        (
-          if cfg.sslServerCert == null then
-            ''
-              ssl = no
-              disable_plaintext_auth = no
-            ''
-          else
-            ''
-              ssl_cert = <${cfg.sslServerCert}
-              ssl_key = <${cfg.sslServerKey}
-              ${optionalString (cfg.sslCACert != null) ("ssl_ca = <" + cfg.sslCACert)}
-              ${optionalString cfg.enableDHE ''ssl_dh = <${config.security.dhparams.params.dovecot2.path}''}
-              disable_plaintext_auth = yes
-            ''
-        )
-
-        ''
-          default_internal_user = ${cfg.user}
-          default_internal_group = ${cfg.group}
-          ${optionalString (cfg.mailUser != null) "mail_uid = ${cfg.mailUser}"}
-          ${optionalString (cfg.mailGroup != null) "mail_gid = ${cfg.mailGroup}"}
-
-          mail_location = ${cfg.mailLocation}
-
-          maildir_copy_with_hardlinks = yes
-          pop3_uidl_format = %08Xv%08Xu
-
-          auth_mechanisms = plain login
-
-          service auth {
-            user = root
-          }
-        ''
-
-        (optionalString cfg.enablePAM ''
-          userdb {
-            driver = passwd
-          }
-
-          passdb {
-            driver = pam
-            args = ${optionalString cfg.showPAMFailure "failure_show_msg=yes"} dovecot2
-          }
-        '')
-
-        (optionalString (cfg.mailboxes != { }) ''
-          namespace inbox {
-            inbox=yes
-            ${concatStringsSep "\n" (map mailboxConfig (attrValues cfg.mailboxes))}
-          }
-        '')
-
-        (optionalString cfg.enableQuota ''
-          service quota-status {
-            executable = ${dovecotPkg}/libexec/dovecot/quota-status -p postfix
-            inet_listener {
-              port = ${cfg.quotaPort}
-            }
-            client_limit = 1
-          }
-
-          plugin {
-            quota_rule = *:storage=${cfg.quotaGlobalPerUser}
-            quota = count:User quota # per virtual mail user quota
-            quota_status_success = DUNNO
-            quota_status_nouser = DUNNO
-            quota_status_overquota = "552 5.2.2 Mailbox is full"
-            quota_grace = 10%%
-            quota_vsizes = yes
-          }
-        '')
-
-        # General plugin settings:
-        # - sieve is mostly generated here, refer to `pluginSettings` to follow
-        # the control flow.
-        ''
-          plugin {
-            ${concatStringsSep "\n" (mapAttrsToList (key: value: "  ${key} = ${value}") cfg.pluginSettings)}
-          }
-        ''
-
-        cfg.extraConfig
+      throw (traceSeq v "services.dovecot2.settings: unexpected type");
+
+  doveConf =
+    let
+      configVersion = cfg.settings.dovecot_config_version or null;
+      storageVersion = cfg.settings.dovecot_storage_version or null;
+      remainingSettings = builtins.removeAttrs cfg.settings [
+        "dovecot_config_version"
+        "dovecot_storage_version"
       ];
-
-  mailboxConfig =
-    mailbox:
-    ''
-      mailbox "${mailbox.name}" {
-        auto = ${toString mailbox.auto}
-    ''
-    + optionalString (mailbox.autoexpunge != null) ''
-      autoexpunge = ${mailbox.autoexpunge}
-    ''
-    + optionalString (mailbox.specialUse != null) ''
-      special_use = \${toString mailbox.specialUse}
-    ''
-    + "}";
-
-  mailboxes =
-    { name, ... }:
-    {
-      options = {
-        name = mkOption {
-          type = types.strMatching ''[^"]+'';
-          example = "Spam";
-          default = name;
-          readOnly = true;
-          description = "The name of the mailbox.";
-        };
-        auto = mkOption {
-          type = types.enum [
-            "no"
-            "create"
-            "subscribe"
-          ];
-          default = "no";
-          example = "subscribe";
-          description = "Whether to automatically create or create and subscribe to the mailbox or not.";
-        };
-        specialUse = mkOption {
-          type = types.nullOr (
-            types.enum [
-              "All"
-              "Archive"
-              "Drafts"
-              "Flagged"
-              "Junk"
-              "Sent"
-              "Trash"
-            ]
-          );
-          default = null;
-          example = "Junk";
-          description = "Null if no special use flag is set. Other than that every use flag mentioned in the RFC is valid.";
-        };
-        autoexpunge = mkOption {
-          type = types.nullOr types.str;
-          default = null;
-          example = "60d";
-          description = ''
-            To automatically remove all email from the mailbox which is older than the
-            specified time.
-          '';
-        };
-      };
-    };
+    in
+    concatStringsSep "\n" (
+      (optional (configVersion != null) (formatKeyValue "" "dovecot_config_version" configVersion))
+      ++ (optional (storageVersion != null) (formatKeyValue "" "dovecot_storage_version" storageVersion))
+      ++ (optionals (cfg.includeFiles != [ ]) (map (f: "!include ${f}") cfg.includeFiles))
+      ++ flatten (mapAttrsToList (formatKeyValue "") remainingSettings)
+      ++ singleton cfg.extraConfig
+    );
 in
 {
   imports = [
@@ -388,11 +175,63 @@ in
       "dovecot2"
       "modules"
     ] "Now need to use `environment.systemPackages` to load additional Dovecot modules")
+    (mkRemovedOptionModule [
+      "services"
+      "dovecot2"
+      "sslServerCert"
+    ] "Use `settings.ssl_cert` for Dovecot 2.3, `settings.ssl_server_cert_file` for 2.4.")
+    (mkRemovedOptionModule [
+      "services"
+      "dovecot2"
+      "sslServerKey"
+    ] "Use `settings.ssl_key` for Dovecot 2.3, `settings.ssl_server_key_file` for 2.4.")
+    (mkRemovedOptionModule [
+      "services"
+      "dovecot2"
+      "sslCACert"
+    ] "Use `settings.ssl_ca` for Dovecot 2.3, `settings.ssl_server_ca_file` for 2.4.")
+    (mkRemovedOptionModule [
+      "services"
+      "dovecot2"
+      "mailLocation"
+    ] "Use `settings.mail_location` for Dovecot 2.3, `settings.mail_home` for 2.4.")
     (mkRenamedOptionModule
       [ "services" "dovecot2" "sieveScripts" ]
       [ "services" "dovecot2" "sieve" "scripts" ]
     )
-  ];
+    (mkRenamedOptionModule
+      [ "services" "dovecot2" "mailUser" ]
+      [ "services" "dovecot2" "settings" "mail_uid" ]
+    )
+    (mkRenamedOptionModule
+      [ "services" "dovecot2" "mailGroup" ]
+      [ "services" "dovecot2" "settings" "mail_gid" ]
+    )
+    (mkRenamedOptionModule
+      [ "services" "dovecot2" "protocols" ]
+      [ "services" "dovecot2" "settings" "protocols" ]
+    )
+  ]
+  ++ (
+    let
+      basePath = [
+        "services"
+        "dovecot2"
+      ];
+      mkRemovedOptions =
+        list:
+        map (
+          name: mkRemovedOptionModule (basePath ++ name) "Please use services.dovecot2.settings instead."
+        ) list;
+    in
+    mkRemovedOptions [
+      [ "mailboxes" ]
+      [ "pluginSettings" ]
+      [ "enableQuota" ]
+      [ "quotaPort" ]
+      [ "quotaGlobalPerUser" ]
+    ]
+  );
 
   options.services.dovecot2 = {
     enable = mkEnableOption "the dovecot 2.x POP3/IMAP server";
@@ -402,18 +241,123 @@ in
         if versionAtLeast config.system.stateVersion "26.05" then pkgs.dovecot else pkgs.dovecot_2_3;
     };
 
-    settings.configVersion = mkOption {
-      default = if versionAtLeast cfg.package.version "2.4" then cfg.package.version else null;
-      defaultText = lib.literalMD "Dovecot [{option}`package`](#opt-services.dovecot2.package)'s version or `null` when older than 2.4";
-      type = with lib.types; nullOr str;
-      description = "Dovecot configuration version, uses the same versioning as Dovecot.";
-    };
+    settings = mkOption {
+      default = { };
+      type =
+        let
+          inherit (lib.types)
+            attrsOf
+            path
+            bool
+            int
+            nonEmptyListOf
+            nonEmptyStr
+            nullOr
+            oneOf
+            str
+            submodule
+            ;
+          inherit (lib.lists) last dropEnd;
+
+          section = submodule (
+            { name, options, ... }:
+            let
+              # if the current name is a list (matches '[definition .*]') -> get
+              # name' from _module.args.loc & use it for {type,name}Default
+              name' =
+                if (builtins.match ''[[]definition .*[]].*'' name) == null then
+                  name
+                else
+                  last (dropEnd 3 options._module.args.loc);
+
+              # split name' on the first space
+              splits = builtins.match "([^ ]+) (.+)" name';
+              typeDefault = if splits == null then name' else builtins.elemAt splits 0;
+              nameDefault = if splits == null then null else builtins.elemAt splits 1;
+            in
+            {
+              options = {
+                _section = {
+                  type = mkOption {
+                    description = "Section type, mandatory for every section.";
+                    type = nonEmptyStr;
+                    default = typeDefault;
+                  };
+                  name = mkOption {
+                    description = "Section name, comes after section type & is optional in some cases.";
+                    type = nullOr nonEmptyStr;
+                    default = nameDefault;
+                  };
+                };
+              };
+
+              freeformType = attrsOf valueType;
+            }
+          );
+
+          primitiveType = oneOf [
+            int
+            str
+            bool
+            section
+            path
+          ];
+
+          valueType =
+            nullOr (oneOf [
+              primitiveType
+              (nonEmptyListOf primitiveType)
+            ])
+            // {
+              description = "Dovecot config value";
+            };
+        in
+        attrsOf valueType;
+      description = ''
+        Dovecot configuration, see <https://doc.dovecot.org/2.4.0/core/summaries/settings.html#all-dovecot-settings>
+        for all available options.
 
-    settings.storageVersion = mkOption {
-      default = if versionAtLeast cfg.package.version "2.4" then cfg.package.version else null;
-      defaultText = lib.literalMD "Dovecot [{option}`package`](#opt-services.dovecot2.package)'s version or `null` when older than 2.4";
-      type = with lib.types; nullOr str;
-      description = "Dovecot storage file format version, uses the same versioning as Dovecot.";
+        ::: {.warning}
+        Note that you risk overriding values set by the other {option}`services.dovecot2.*` options if you use them
+        in combination with [{option}`services.dovecot2.settings`](#opt-services.dovecot2.settings).
+        :::
+      '';
+      example = {
+        protocols = [
+          "imap"
+          "submission"
+          "lmtp"
+        ];
+        mail_driver = "maildir";
+        "namespace inbox" = {
+          inbox = true;
+          separator = "/";
+        };
+        service = [
+          {
+            _section.name = "imap";
+            process_min_avail = 1;
+            client_limit = 100;
+            "inet_listener imap".port = 31143;
+            "inet_listener imaps".port = 31993;
+          }
+          {
+            _section.name = "lmtp";
+            user = "dovemail";
+            "unix_listener lmtp" = {
+              mode = "0660";
+              user = "postfix";
+            };
+          }
+        ];
+        "protocol imap".mail_plugins = {
+          imap_sieve = true;
+          imap_filter_sieve = true;
+        };
+        mail_attribute."dict file" = {
+          path = "%{home}/dovecot-attributes";
+        };
+      };
     };
 
     enablePop3 = mkEnableOption "starting the POP3 listener (when Dovecot is enabled)";
@@ -424,12 +368,6 @@ in
 
     enableLmtp = mkEnableOption "starting the LMTP listener (when Dovecot is enabled)";
 
-    protocols = mkOption {
-      type = types.listOf types.str;
-      default = [ ];
-      description = "Additional listeners to start when Dovecot is enabled.";
-    };
-
     user = mkOption {
       type = types.str;
       default = "dovecot2";
@@ -503,76 +441,25 @@ in
       type = types.nullOr types.path;
       default = null;
       description = "Config file used for the whole dovecot configuration.";
-      apply = v: if v != null then v else pkgs.writeText "dovecot.conf" dovecotConf;
-    };
-
-    mailDriver = mkOption {
-      type = types.str;
-      default = "maildir";
-      example = "maildir";
-      description = ''
-        Mail driver to use. This setting used to be included in {option}`services.dovecot2.mailLocation`,
-        but in Dovecot 2.4 the underlying Dovecot option got split into `mail_path` & `mail_driver`.
-        This option has no effect on Dovecot 2.3.
-      '';
+      apply = v: if v != null then v else pkgs.writeText "dovecot.conf" doveConf;
     };
 
-    mailLocation = mkOption {
-      type = types.str;
-      default =
-        if versionAtLeast cfg.package.version "2.4" then
-          "/var/spool/mail/\${user}"
-        else
-          "maildir:/var/spool/mail/%u"; # Same as inbox, as postfix
-      defaultText = lib.literalMD ''
-        `"/var/spool/mail/\''${user}"` for Dovecot 2.4 and above, `"maildir:/var/spool/mail/%u"` for Dovecot 2.3
-      '';
-      example = "maildir:~/mail:INBOX=/var/spool/mail/%u";
-      description = ''
-        Location that dovecot will use for mail folders. Dovecot mail_location or mail_path option
-        (depending on the version of Dovecot - 2.3 or 2.4).
-      '';
-    };
-
-    mailUser = mkOption {
-      type = types.nullOr types.str;
-      default = null;
-      description = "Default user to store mail for virtual users.";
-    };
-
-    mailGroup = mkOption {
-      type = types.nullOr types.str;
-      default = null;
-      description = "Default group to store mail for virtual users.";
+    includeFiles = mkOption {
+      type = types.listOf types.path;
+      default = [ ];
+      description = "Files to include in the Dovecot config file using !include directives.";
+      example = [ "/foo/bar/extraDovecotConfig.conf" ];
     };
 
     createMailUser =
       mkEnableOption ''
         automatically creating the user
-              given in {option}`services.dovecot.mailUser` and the group
-              given in {option}`services.dovecot.mailGroup`''
+              given in {option}`services.dovecot2.settings.mail_uid` and the group
+              given in {option}`services.dovecot2.settings.mail_gid`''
       // {
         default = true;
       };
 
-    sslCACert = mkOption {
-      type = types.nullOr types.str;
-      default = null;
-      description = "Path to the server's CA certificate key.";
-    };
-
-    sslServerCert = mkOption {
-      type = types.nullOr types.str;
-      default = null;
-      description = "Path to the server's public key.";
-    };
-
-    sslServerKey = mkOption {
-      type = types.nullOr types.str;
-      default = null;
-      description = "Path to the server's private key.";
-    };
-
     enablePAM = mkEnableOption "creating a own Dovecot PAM service and configure PAM user logins" // {
       default = true;
     };
@@ -583,71 +470,9 @@ in
 
     showPAMFailure = mkEnableOption "showing the PAM failure message on authentication error (useful for OTPW)";
 
-    mailboxes = mkOption {
-      type =
-        with types;
-        coercedTo (listOf unspecified) (
-          list:
-          listToAttrs (
-            map (entry: {
-              name = entry.name;
-              value = removeAttrs entry [ "name" ];
-            }) list
-          )
-        ) (attrsOf (submodule mailboxes));
-      default = { };
-      example = literalExpression ''
-        {
-          Spam = { specialUse = "Junk"; auto = "create"; };
-        }
-      '';
-      description = "Configure mailboxes and auto create or subscribe them.";
-    };
-
-    enableQuota = mkEnableOption "the dovecot quota service";
-
-    quotaPort = mkOption {
-      type = types.str;
-      default = "12340";
-      description = ''
-        The Port the dovecot quota service binds to.
-        If using postfix, add check_policy_service inet:localhost:12340 to your smtpd_recipient_restrictions in your postfix config.
-      '';
-    };
-    quotaGlobalPerUser = mkOption {
-      type = types.str;
-      default = "100G";
-      example = "10G";
-      description = "Quota limit for the user in bytes. Supports suffixes b, k, M, G, T and %.";
-    };
-
-    pluginSettings = mkOption {
-      # types.str does not coerce from packages, like `sievePipeBinScriptDirectory`.
-      type = types.attrsOf (
-        types.oneOf [
-          types.str
-          types.package
-        ]
-      );
-      default = { };
-      example = literalExpression ''
-        {
-          sieve = "file:~/sieve;active=~/.dovecot.sieve";
-        }
-      '';
-      description = ''
-        Plugin settings for dovecot in general, e.g. `sieve`, `sieve_default`, etc.
-
-        Some of the other knobs of this module will influence by default the plugin settings, but you
-        can still override any plugin settings.
-
-        If you override a plugin setting, its value is cleared and you have to copy over the defaults.
-      '';
-    };
-
     imapsieve.mailbox = mkOption {
       default = [ ];
-      description = "Configure Sieve filtering rules on IMAP actions";
+      description = "Configure Sieve filtering rules on IMAP actions, this option is no longer used starting from Dovecot version 2.4.";
       type = types.listOf (
         types.submodule (
           { config, ... }:
@@ -772,47 +597,129 @@ in
   config = mkIf cfg.enable {
     security.pam.services.dovecot2 = mkIf cfg.enablePAM { };
 
-    security.dhparams = mkIf (cfg.sslServerCert != null && cfg.enableDHE) {
+    security.dhparams = mkIf cfg.enableDHE {
       enable = true;
       params.dovecot2 = { };
     };
 
-    services.dovecot2 = {
-      protocols =
-        optional cfg.enableImap "imap" ++ optional cfg.enablePop3 "pop3" ++ optional cfg.enableLmtp "lmtp";
-
-      mailPlugins = mkIf cfg.enableQuota {
-        globally.enable = [ "quota" ];
-        perProtocol.imap.enable = [ "imap_quota" ];
-      };
-
-      sieve.plugins =
-        optional (cfg.imapsieve.mailbox != [ ]) "sieve_imapsieve"
-        ++ optional (cfg.sieve.pipeBins != [ ]) "sieve_extprograms";
+    services.dovecot2.settings =
+      # options shared between 2.3 and 2.4
+      {
+        dovecot_config_version = mkIf (versionAtLeast cfg.package.version "2.4") (
+          mkDefault cfg.package.version
+        );
+        dovecot_storage_version = mkIf (versionAtLeast cfg.package.version "2.4") (
+          mkDefault cfg.package.version
+        );
+        base_dir = mkDefault baseDir;
+        sendmail_path = mkDefault "/run/wrappers/bin/sendmail";
+        mail_plugin_dir = mkDefault "/run/current-system/sw/lib/dovecot/modules";
+
+        default_internal_user = mkDefault cfg.user;
+        default_internal_group = mkDefault cfg.group;
+
+        maildir_copy_with_hardlinks = mkDefault true;
+        pop3_uidl_format =
+          if (versionAtLeast cfg.package.version "2.4") then
+            mkDefault "%{uidvalidity}%{uid}"
+          else
+            mkDefault "%08Xv%08Xu";
 
-      sieve.globalExtensions = optional (cfg.sieve.pipeBins != [ ]) "vnd.dovecot.pipe";
+        auth_mechanisms = mkDefault "plain login";
+        "service auth" = {
+          user = "root";
+        };
 
-      pluginSettings = lib.mapAttrs (n: lib.mkDefault) (
+        protocols =
+          optional cfg.enableImap "imap" ++ optional cfg.enablePop3 "pop3" ++ optional cfg.enableLmtp "lmtp";
+      }
+      // (
+        # these options differ quite a bit between 2.3 and 2.4, which is why they were split up here
         if versionAtLeast cfg.package.version "2.4" then
           {
-            sieve_plugins = concatStringsSep " " cfg.sieve.plugins;
-            sieve_extensions = concatStringsSep " " cfg.sieve.extensions;
-            sieve_global_extensions = concatStringsSep " " cfg.sieve.globalExtensions;
-            sieve_pipe_bin_dir = sievePipeBinScriptDirectory;
+            mail_driver = mkDefault "maildir";
+            mail_path = mkDefault "/var/spool/mail/%{user}";
+
+            sieve_script_bin_path = "${baseDir}/sieve/%{user|username|lower}";
+
+            ssl_server_dh_file = mkIf cfg.enableDHE (
+              mkDefault "${config.security.dhparams.params.dovecot2.path}"
+            );
+
+            "passdb pam" = mkIf cfg.enablePAM (mkDefault {
+              driver = "pam";
+              service_name = "dovecot2";
+              failure_show_msg = mkIf cfg.showPAMFailure true;
+
+            });
+
+            "userdb passwd" = mkIf cfg.enablePAM (mkDefault {
+              driver = "passwd";
+            });
           }
-          // sieveScriptSettings
-          // imapSieveMailboxSettings
+          // lib.mapAttrs (_: mkDefault) (
+            #optionalAttrs (cfg.imapsieve.mailbox != [ ]) imapSieveMailboxSettings
+            optionalAttrs (cfg.sieve.scripts != { }) sieveScriptSettings
+            // optionalAttrs (cfg.sieve.plugins != [ ]) { "sieve_plugins" = sievePlugins; }
+            // optionalAttrs (cfg.sieve.extensions != [ ]) {
+              "sieve_extensions" = concatStringsSep " " cfg.sieve.extensions;
+            }
+            // optionalAttrs (cfg.sieve.globalExtensions != [ ]) {
+              "sieve_global_extensions" = concatStringsSep " " (
+                cfg.sieve.globalExtensions ++ optional (cfg.sieve.pipeBins != [ ]) "vnd.dovecot.pipe"
+              );
+            }
+            // optionalAttrs (cfg.sieve.pipeBins != [ ]) {
+              "sieve_pipe_bin_dir" = sievePipeBinScriptDirectory;
+            }
+          )
         else
           {
-            sieve_plugins = concatStringsSep " " cfg.sieve.plugins;
-            sieve_extensions = concatStringsSep " " (map (el: "+${el}") cfg.sieve.extensions);
-            sieve_global_extensions = concatStringsSep " " (map (el: "+${el}") cfg.sieve.globalExtensions);
-            sieve_pipe_bin_dir = sievePipeBinScriptDirectory;
+            mail_location = mkDefault "maildir:/var/spool/mail/%u";
+
+            ssl_dh = mkIf cfg.enableDHE (mkDefault "<${config.security.dhparams.params.dovecot2.path}");
+
+            passdb = mkIf cfg.enablePAM (mkDefault {
+              driver = "pam";
+              args = "${optionalString cfg.showPAMFailure "failure_show_msg=yes"} dovecot2";
+            });
+
+            userdb = mkIf cfg.enablePAM (mkDefault {
+              driver = "passwd";
+            });
+
+            mail_plugins = mkDefault "$mail_plugins ${concatStringsSep " " cfg.mailPlugins.globally.enable}";
+
+            plugin = lib.mapAttrs (_: mkDefault) (
+              optionalAttrs (cfg.imapsieve.mailbox != [ ]) imapSieveMailboxSettings
+              // optionalAttrs (cfg.sieve.scripts != { }) sieveScriptSettings
+              // optionalAttrs (cfg.sieve.plugins != [ ]) { "sieve_plugins" = sievePlugins; }
+              // optionalAttrs (cfg.sieve.extensions != [ ]) {
+                "sieve_extensions" = concatStringsSep " " (map (el: "+${el}") cfg.sieve.extensions);
+              }
+              // optionalAttrs (cfg.sieve.globalExtensions != [ ]) {
+                "sieve_global_extensions" = concatStringsSep " " (
+                  map (el: "+${el}") (
+                    cfg.sieve.globalExtensions ++ optional (cfg.sieve.pipeBins != [ ]) "vnd.dovecot.pipe"
+                  )
+                );
+              }
+              // optionalAttrs (cfg.sieve.pipeBins != [ ]) {
+                "sieve_pipe_bin_dir" = sievePipeBinScriptDirectory;
+              }
+            );
           }
-          // sieveScriptSettings
-          // imapSieveMailboxSettings
+          // optionalAttrs (cfg.mailPlugins.perProtocol != { } || cfg.mailPlugins.globally.enable != [ ]) (
+            listToAttrs (
+              map (m: {
+                name = "protocol ${elemAt (splitString "." m.name) 0}";
+                value.mail_plugins = "$mail_plugins ${
+                  concatStringsSep " " (m.value.enable ++ cfg.mailPlugins.globally.enable)
+                }";
+              }) (attrsToList cfg.mailPlugins.perProtocol)
+            )
+          )
       );
-    };
 
     users.users = {
       dovenull = {
@@ -828,12 +735,14 @@ in
         group = cfg.group;
       };
     }
-    // optionalAttrs (cfg.createMailUser && cfg.mailUser != null) {
-      ${cfg.mailUser} = {
+    // optionalAttrs (cfg.settings.mail_uid or null != null && cfg.createMailUser) {
+      ${cfg.settings.mail_uid} = {
         description = "Virtual Mail User";
         isSystemUser = true;
       }
-      // optionalAttrs (cfg.mailGroup != null) { group = cfg.mailGroup; };
+      // optionalAttrs (cfg.settings.mail_gid or null != null) {
+        group = cfg.settings.mail_gid;
+      };
     };
 
     users.groups = {
@@ -842,8 +751,8 @@ in
     // optionalAttrs (cfg.group == "dovecot2") {
       dovecot2.gid = config.ids.gids.dovecot2;
     }
-    // optionalAttrs (cfg.createMailUser && cfg.mailGroup != null) {
-      ${cfg.mailGroup} = { };
+    // optionalAttrs (cfg.settings.mail_gid or null != null && cfg.createMailUser) {
+      ${cfg.settings.mail_gid} = { };
     };
 
     environment.etc."dovecot/dovecot.conf".source = cfg.configFile;
@@ -862,8 +771,8 @@ in
       startLimitIntervalSec = 60; # 1 min
       serviceConfig = {
         Type = "notify";
-        ExecStart = "${dovecotPkg}/sbin/dovecot -F";
-        ExecReload = "${dovecotPkg}/sbin/doveadm reload";
+        ExecStart = "${lib.getExe cfg.package} -F";
+        ExecReload = "${lib.getExe' cfg.package "doveadm"} reload";
 
         CapabilityBoundingSet = [
           "CAP_CHOWN"
@@ -931,7 +840,9 @@ in
             ${sievec} '${stateDir}/sieve/${to}'
           '') cfg.sieve.scripts
         )}
-        chown -R '${cfg.mailUser}:${cfg.mailGroup}' '${stateDir}/sieve'
+        ${optionalString (
+          cfg.settings ? mail_uid && cfg.settings.mail_uid != null && cfg.settings.mail_gid != null
+        ) "chown -R '${cfg.settings.mail_uid}:${cfg.settings.mail_gid}' '${stateDir}/sieve'"}
       ''
       + optionalString (cfg.imapsieve.mailbox != [ ]) ''
         mkdir -p ${stateDir}/imapsieve/{before,after}
@@ -949,36 +860,46 @@ in
         ) cfg.imapsieve.mailbox}
 
         ${optionalString (
-          cfg.mailUser != null && cfg.mailGroup != null
-        ) "chown -R '${cfg.mailUser}:${cfg.mailGroup}' '${stateDir}/imapsieve'"}
+          cfg.settings ? mail_uid && cfg.settings.mail_uid != null && cfg.settings.mail_gid != null
+        ) "chown -R '${cfg.settings.mail_uid}:${cfg.settings.mail_gid}' '${stateDir}/imapsieve'"}
       '';
     };
 
-    environment.systemPackages = [ dovecotPkg ];
+    environment.systemPackages = [ cfg.package ];
 
-    warnings =
-      warnAboutExtraConfigCollisions
-      ++ optional (versionOlder cfg.package.version "2.4") ''
-        While Dovecot 2.3 is not yet deprecated or EOL,
-        there is a newer version available in Nixpkgs (Dovecot 2.4).
-        Check https://doc.dovecot.org/2.4.0/installation/upgrade/2.3-to-2.4.html
-        before upgrading.
-      '';
+    warnings = optional (versionOlder cfg.package.version "2.4") ''
+      While Dovecot 2.3 is not yet deprecated or EOL,
+      there is a newer version available in Nixpkgs (Dovecot 2.4).
+      Check https://doc.dovecot.org/2.4.0/installation/upgrade/2.3-to-2.4.html
+      before upgrading.
+    '';
 
     assertions = [
+      {
+        assertion = versionAtLeast cfg.package.version "2.4" -> cfg.imapsieve.mailbox == [ ];
+        message = "since Dovecot 2.4, the `imapsieve.mailbox` option is no longer used in the NixOS module, please use the `settings` option instead.";
+      }
       {
         assertion =
-          (cfg.sslServerCert == null) == (cfg.sslServerKey == null)
-          && (cfg.sslCACert != null -> !(cfg.sslServerCert == null || cfg.sslServerKey == null));
-        message = "dovecot needs both sslServerCert and sslServerKey defined for working crypto";
+          versionAtLeast cfg.package.version "2.4"
+          ->
+            # this is the default value for cfg.mailPlugins
+            cfg.mailPlugins == {
+              globally = {
+                enable = [ ];
+              };
+              perProtocol = { };
+            };
+        message = "since Dovecot 2.4, the `mailPlugins` option is no longer used in the NixOS module, please use the `settings` option instead.";
       }
       {
         assertion = cfg.showPAMFailure -> cfg.enablePAM;
         message = "dovecot is configured with showPAMFailure while enablePAM is disabled";
       }
       {
-        assertion = cfg.sieve.scripts != { } -> (cfg.mailUser != null && cfg.mailGroup != null);
-        message = "dovecot requires mailUser and mailGroup to be set when `sieve.scripts` is set";
+        assertion =
+          cfg.sieve.scripts != { } -> (cfg.settings.mail_uid != null && cfg.settings.mail_gid != null);
+        message = "dovecot requires settings.mail_uid and settings.mail_gid to be set when `sieve.scripts` is set";
       }
       {
         assertion = config.systemd.services ? dovecot2 == false;
@@ -987,7 +908,6 @@ in
         '';
       }
     ];
-
   };
 
   meta.maintainers = [ lib.maintainers.dblsaiko ];
