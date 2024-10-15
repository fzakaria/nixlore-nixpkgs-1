From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/49] sshd: Format file using nixfmt-rfc-style
Date: Tue, 15 Oct 2024 06:52:20 +0000
Message-ID: <348701.patch.8825f73874bb@nixpkgs.nixlore.dev>
In-Reply-To: <348701@nixpkgs.nixlore.dev>
References: <348701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/348701/commits/8825f73874bb3bdada11c2107a17e499173ac373
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/networking/ssh/sshd.nix  | 1129 +++++++++++------
 1 file changed, 710 insertions(+), 419 deletions(-)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 26ca39f73d39..79614f687346 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -1,24 +1,38 @@
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 let
 
   # The splicing information needed for nativeBuildInputs isn't available
   # on the derivations likely to be used as `cfg.package`.
   # This middle-ground solution ensures *an* sshd can do their basic validation
   # on the configuration.
-  validationPackage = if pkgs.stdenv.buildPlatform == pkgs.stdenv.hostPlatform
-    then cfg.package
-    else pkgs.buildPackages.openssh;
+  validationPackage =
+    if pkgs.stdenv.buildPlatform == pkgs.stdenv.hostPlatform then
+      cfg.package
+    else
+      pkgs.buildPackages.openssh;
 
   # dont use the "=" operator
   settingsFormat =
     let
       # reports boolean as yes / no
-      mkValueString = with lib; v:
-            if lib.isInt           v then toString v
-            else if lib.isString   v then v
-            else if true  ==   v then "yes"
-            else if false ==   v then "no"
-            else throw "unsupported type ${builtins.typeOf v}: ${(lib.generators.toPretty {}) v}";
+      mkValueString =
+        with lib;
+        v:
+        if lib.isInt v then
+          toString v
+        else if lib.isString v then
+          v
+        else if true == v then
+          "yes"
+        else if false == v then
+          "no"
+        else
+          throw "unsupported type ${builtins.typeOf v}: ${(lib.generators.toPretty { }) v}";
 
       base = pkgs.formats.keyValue {
         mkKeyValue = lib.generators.mkKeyValueDefault { inherit mkValueString; } " ";
@@ -29,34 +43,52 @@ let
       # Consult either sshd_config(5) or, as last resort, the OpehSSH source for parsing
       # the options at servconf.c:process_server_config_line_depth() to determine the right "mode"
       # for each. But fortunaly this fact is documented for most of them in the manpage.
-      commaSeparated = [ "Ciphers" "KexAlgorithms" "Macs" ];
-      spaceSeparated = [ "AuthorizedKeysFile" "AllowGroups" "AllowUsers" "DenyGroups" "DenyUsers" ];
-    in {
+      commaSeparated = [
+        "Ciphers"
+        "KexAlgorithms"
+        "Macs"
+      ];
+      spaceSeparated = [
+        "AuthorizedKeysFile"
+        "AllowGroups"
+        "AllowUsers"
+        "DenyGroups"
+        "DenyUsers"
+      ];
+    in
+    {
       inherit (base) type;
-      generate = name: value:
-        let transformedValue = lib.mapAttrs (key: val:
-          if lib.isList val then
-            if lib.elem key commaSeparated then lib.concatStringsSep "," val
-            else if lib.elem key spaceSeparated then lib.concatStringsSep " " val
-            else throw "list value for unknown key ${key}: ${(lib.generators.toPretty {}) val}"
-          else
-            val
+      generate =
+        name: value:
+        let
+          transformedValue = lib.mapAttrs (
+            key: val:
+            if lib.isList val then
+              if lib.elem key commaSeparated then
+                lib.concatStringsSep "," val
+              else if lib.elem key spaceSeparated then
+                lib.concatStringsSep " " val
+              else
+                throw "list value for unknown key ${key}: ${(lib.generators.toPretty { }) val}"
+            else
+              val
           ) value;
         in
-          base.generate name transformedValue;
+        base.generate name transformedValue;
     };
 
-  configFile = settingsFormat.generate "sshd.conf-settings" (lib.filterAttrs (n: v: v != null) cfg.settings);
+  configFile = settingsFormat.generate "sshd.conf-settings" (
+    lib.filterAttrs (n: v: v != null) cfg.settings
+  );
   sshconf = pkgs.runCommand "sshd.conf-final" { } ''
     cat ${configFile} - >$out <<EOL
     ${cfg.extraConfig}
     EOL
   '';
 
-  cfg  = config.services.openssh;
+  cfg = config.services.openssh;
   cfgc = config.programs.ssh;
 
-
   nssModulesPath = config.system.nssModules.path;
 
   userOptions = {
@@ -64,7 +96,7 @@ let
     options.openssh.authorizedKeys = {
       keys = lib.mkOption {
         type = lib.types.listOf lib.types.singleLineStr;
-        default = [];
+        default = [ ];
         description = ''
           A list of verbatim OpenSSH public keys that should be added to the
           user's authorized keys. The keys are added to a file that the SSH
@@ -82,7 +114,7 @@ let
 
       keyFiles = lib.mkOption {
         type = lib.types.listOf lib.types.path;
-        default = [];
+        default = [ ];
         description = ''
           A list of files each containing one OpenSSH public key that should be
           added to the user's authorized keys. The contents of the files are
@@ -95,7 +127,7 @@ let
 
     options.openssh.authorizedPrincipals = lib.mkOption {
       type = with lib.types; listOf lib.types.singleLineStr;
-      default = [];
+      default = [ ];
       description = ''
         A list of verbatim principal names that should be added to the user's
         authorized principals.
@@ -108,47 +140,211 @@ let
 
   };
 
-  authKeysFiles = let
-    mkAuthKeyFile = u: lib.nameValuePair "ssh/authorized_keys.d/${u.name}" {
-      mode = "0444";
-      source = pkgs.writeText "${u.name}-authorized_keys" ''
-        ${lib.concatStringsSep "\n" u.openssh.authorizedKeys.keys}
-        ${lib.concatMapStrings (f: lib.readFile f + "\n") u.openssh.authorizedKeys.keyFiles}
-      '';
-    };
-    usersWithKeys = lib.attrValues (lib.flip lib.filterAttrs config.users.users (n: u:
-      lib.length u.openssh.authorizedKeys.keys != 0 || lib.length u.openssh.authorizedKeys.keyFiles != 0
-    ));
-  in lib.listToAttrs (map mkAuthKeyFile usersWithKeys);
-
-  authPrincipalsFiles = let
-    mkAuthPrincipalsFile = u: lib.nameValuePair "ssh/authorized_principals.d/${u.name}" {
-      mode = "0444";
-      text = lib.concatStringsSep "\n" u.openssh.authorizedPrincipals;
-    };
-    usersWithPrincipals = lib.attrValues (lib.flip lib.filterAttrs config.users.users (n: u:
-      lib.length u.openssh.authorizedPrincipals != 0
-    ));
-  in lib.listToAttrs (map mkAuthPrincipalsFile usersWithPrincipals);
+  authKeysFiles =
+    let
+      mkAuthKeyFile =
+        u:
+        lib.nameValuePair "ssh/authorized_keys.d/${u.name}" {
+          mode = "0444";
+          source = pkgs.writeText "${u.name}-authorized_keys" ''
+            ${lib.concatStringsSep "\n" u.openssh.authorizedKeys.keys}
+            ${lib.concatMapStrings (f: lib.readFile f + "\n") u.openssh.authorizedKeys.keyFiles}
+          '';
+        };
+      usersWithKeys = lib.attrValues (
+        lib.flip lib.filterAttrs config.users.users (
+          n: u:
+          lib.length u.openssh.authorizedKeys.keys != 0 || lib.length u.openssh.authorizedKeys.keyFiles != 0
+        )
+      );
+    in
+    lib.listToAttrs (map mkAuthKeyFile usersWithKeys);
+
+  authPrincipalsFiles =
+    let
+      mkAuthPrincipalsFile =
+        u:
+        lib.nameValuePair "ssh/authorized_principals.d/${u.name}" {
+          mode = "0444";
+          text = lib.concatStringsSep "\n" u.openssh.authorizedPrincipals;
+        };
+      usersWithPrincipals = lib.attrValues (
+        lib.flip lib.filterAttrs config.users.users (n: u: lib.length u.openssh.authorizedPrincipals != 0)
+      );
+    in
+    lib.listToAttrs (map mkAuthPrincipalsFile usersWithPrincipals);
 
 in
 
 {
   imports = [
-    (lib.mkAliasOptionModuleMD [ "services" "sshd" "enable" ] [ "services" "openssh" "enable" ])
-    (lib.mkAliasOptionModuleMD [ "services" "openssh" "knownHosts" ] [ "programs" "ssh" "knownHosts" ])
-    (lib.mkRenamedOptionModule [ "services" "openssh" "challengeResponseAuthentication" ] [ "services" "openssh" "kbdInteractiveAuthentication" ])
-
-    (lib.mkRenamedOptionModule [ "services" "openssh" "kbdInteractiveAuthentication" ] [  "services" "openssh" "settings" "KbdInteractiveAuthentication" ])
-    (lib.mkRenamedOptionModule [ "services" "openssh" "passwordAuthentication" ] [  "services" "openssh" "settings" "PasswordAuthentication" ])
-    (lib.mkRenamedOptionModule [ "services" "openssh" "useDns" ] [  "services" "openssh" "settings" "UseDns" ])
-    (lib.mkRenamedOptionModule [ "services" "openssh" "permitRootLogin" ] [  "services" "openssh" "settings" "PermitRootLogin" ])
-    (lib.mkRenamedOptionModule [ "services" "openssh" "logLevel" ] [  "services" "openssh" "settings" "LogLevel" ])
-    (lib.mkRenamedOptionModule [ "services" "openssh" "macs" ] [  "services" "openssh" "settings" "Macs" ])
-    (lib.mkRenamedOptionModule [ "services" "openssh" "ciphers" ] [  "services" "openssh" "settings" "Ciphers" ])
-    (lib.mkRenamedOptionModule [ "services" "openssh" "kexAlgorithms" ] [  "services" "openssh" "settings" "KexAlgorithms" ])
-    (lib.mkRenamedOptionModule [ "services" "openssh" "gatewayPorts" ] [  "services" "openssh" "settings" "GatewayPorts" ])
-    (lib.mkRenamedOptionModule [ "services" "openssh" "forwardX11" ] [  "services" "openssh" "settings" "X11Forwarding" ])
+    (lib.mkAliasOptionModuleMD
+      [
+        "services"
+        "sshd"
+        "enable"
+      ]
+      [
+        "services"
+        "openssh"
+        "enable"
+      ]
+    )
+    (lib.mkAliasOptionModuleMD
+      [
+        "services"
+        "openssh"
+        "knownHosts"
+      ]
+      [
+        "programs"
+        "ssh"
+        "knownHosts"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [
+        "services"
+        "openssh"
+        "challengeResponseAuthentication"
+      ]
+      [
+        "services"
+        "openssh"
+        "kbdInteractiveAuthentication"
+      ]
+    )
+
+    (lib.mkRenamedOptionModule
+      [
+        "services"
+        "openssh"
+        "kbdInteractiveAuthentication"
+      ]
+      [
+        "services"
+        "openssh"
+        "settings"
+        "KbdInteractiveAuthentication"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [
+        "services"
+        "openssh"
+        "passwordAuthentication"
+      ]
+      [
+        "services"
+        "openssh"
+        "settings"
+        "PasswordAuthentication"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [
+        "services"
+        "openssh"
+        "useDns"
+      ]
+      [
+        "services"
+        "openssh"
+        "settings"
+        "UseDns"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [
+        "services"
+        "openssh"
+        "permitRootLogin"
+      ]
+      [
+        "services"
+        "openssh"
+        "settings"
+        "PermitRootLogin"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [
+        "services"
+        "openssh"
+        "logLevel"
+      ]
+      [
+        "services"
+        "openssh"
+        "settings"
+        "LogLevel"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [
+        "services"
+        "openssh"
+        "macs"
+      ]
+      [
+        "services"
+        "openssh"
+        "settings"
+        "Macs"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [
+        "services"
+        "openssh"
+        "ciphers"
+      ]
+      [
+        "services"
+        "openssh"
+        "settings"
+        "Ciphers"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [
+        "services"
+        "openssh"
+        "kexAlgorithms"
+      ]
+      [
+        "services"
+        "openssh"
+        "settings"
+        "KexAlgorithms"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [
+        "services"
+        "openssh"
+        "gatewayPorts"
+      ]
+      [
+        "services"
+        "openssh"
+        "settings"
+        "GatewayPorts"
+      ]
+    )
+    (lib.mkRenamedOptionModule
+      [
+        "services"
+        "openssh"
+        "forwardX11"
+      ]
+      [
+        "services"
+        "openssh"
+        "settings"
+        "X11Forwarding"
+      ]
+    )
   ];
 
   ###### interface
@@ -204,8 +400,11 @@ in
 
       sftpFlags = lib.mkOption {
         type = with lib.types; listOf str;
-        default = [];
-        example = [ "-f AUTHPRIV" "-l INFO" ];
+        default = [ ];
+        example = [
+          "-f AUTHPRIV"
+          "-l INFO"
+        ];
         description = ''
           Commandline flags to add to sftp-server.
         '';
@@ -213,7 +412,7 @@ in
 
       ports = lib.mkOption {
         type = lib.types.listOf lib.types.port;
-        default = [22];
+        default = [ 22 ];
         description = ''
           Specifies on which ports the SSH daemon listens.
         '';
@@ -228,26 +427,37 @@ in
       };
 
       listenAddresses = lib.mkOption {
-        type = with lib.types; listOf (submodule {
-          options = {
-            addr = lib.mkOption {
-              type = lib.types.nullOr lib.types.str;
-              default = null;
-              description = ''
-                Host, IPv4 or IPv6 address to listen to.
-              '';
-            };
-            port = lib.mkOption {
-              type = lib.types.nullOr lib.types.int;
-              default = null;
-              description = ''
-                Port to listen to.
-              '';
+        type =
+          with lib.types;
+          listOf (submodule {
+            options = {
+              addr = lib.mkOption {
+                type = lib.types.nullOr lib.types.str;
+                default = null;
+                description = ''
+                  Host, IPv4 or IPv6 address to listen to.
+                '';
+              };
+              port = lib.mkOption {
+                type = lib.types.nullOr lib.types.int;
+                default = null;
+                description = ''
+                  Port to listen to.
+                '';
+              };
             };
-          };
-        });
-        default = [];
-        example = [ { addr = "192.168.3.1"; port = 22; } { addr = "0.0.0.0"; port = 64022; } ];
+          });
+        default = [ ];
+        example = [
+          {
+            addr = "192.168.3.1";
+            port = 22;
+          }
+          {
+            addr = "0.0.0.0";
+            port = 64022;
+          }
+        ];
         description = ''
           List of addresses and ports to listen on (ListenAddress directive
           in config). If port is not specified for address sshd will listen
@@ -260,14 +470,32 @@ in
 
       hostKeys = lib.mkOption {
         type = lib.types.listOf lib.types.attrs;
-        default =
-          [ { type = "rsa"; bits = 4096; path = "/etc/ssh/ssh_host_rsa_key"; }
-            { type = "ed25519"; path = "/etc/ssh/ssh_host_ed25519_key"; }
-          ];
-        example =
-          [ { type = "rsa"; bits = 4096; path = "/etc/ssh/ssh_host_rsa_key"; rounds = 100; openSSHFormat = true; }
-            { type = "ed25519"; path = "/etc/ssh/ssh_host_ed25519_key"; rounds = 100; comment = "key comment"; }
-          ];
+        default = [
+          {
+            type = "rsa";
+            bits = 4096;
+            path = "/etc/ssh/ssh_host_rsa_key";
+          }
+          {
+            type = "ed25519";
+            path = "/etc/ssh/ssh_host_ed25519_key";
+          }
+        ];
+        example = [
+          {
+            type = "rsa";
+            bits = 4096;
+            path = "/etc/ssh/ssh_host_rsa_key";
+            rounds = 100;
+            openSSHFormat = true;
+          }
+          {
+            type = "ed25519";
+            path = "/etc/ssh/ssh_host_ed25519_key";
+            rounds = 100;
+            comment = "key comment";
+          }
+        ];
         description = ''
           NixOS can automatically generate SSH host keys.  This option
           specifies the path, type and size of each key.  See
@@ -286,7 +514,7 @@ in
 
       authorizedKeysFiles = lib.mkOption {
         type = lib.types.listOf lib.types.str;
-        default = [];
+        default = [ ];
         description = ''
           Specify the rules for which files to read on the host.
 
@@ -331,8 +559,6 @@ in
         '';
       };
 
-
-
       settings = lib.mkOption {
         description = "Configuration for `sshd_config(5)`.";
         default = { };
@@ -342,177 +568,201 @@ in
             PasswordAuthentication = false;
           }
         '';
-        type = lib.types.submodule ({name, ...}: {
-          freeformType = settingsFormat.type;
-          options = {
-            AuthorizedPrincipalsFile = lib.mkOption {
-              type = lib.types.nullOr lib.types.str;
-              default = "none"; # upstream default
-              description = ''
-                Specifies a file that lists principal names that are accepted for certificate authentication. The default
-                is `"none"`, i.e. not to use	a principals file.
-              '';
-            };
-            LogLevel = lib.mkOption {
-              type = lib.types.nullOr (lib.types.enum [ "QUIET" "FATAL" "ERROR" "INFO" "VERBOSE" "DEBUG" "DEBUG1" "DEBUG2" "DEBUG3" ]);
-              default = "INFO"; # upstream default
-              description = ''
-                Gives the verbosity level that is used when logging messages from sshd(8). Logging with a DEBUG level
-                violates the privacy of users and is not recommended.
-              '';
-            };
-            UsePAM =
-              lib.mkEnableOption "PAM authentication"
-              // { default = true; type = lib.types.nullOr lib.types.bool; };
-            UseDns = lib.mkOption {
-              type = lib.types.nullOr lib.types.bool;
-              # apply if cfg.useDns then "yes" else "no"
-              default = false;
-              description = ''
-                Specifies whether sshd(8) should look up the remote host name, and to check that the resolved host name for
-                the remote IP address maps back to the very same IP address.
-                If this option is set to no (the default) then only addresses and not host names may be used in
-                ~/.ssh/authorized_keys from and sshd_config Match Host directives.
-              '';
-            };
-            X11Forwarding = lib.mkOption {
-              type = lib.types.nullOr lib.types.bool;
-              default = false;
-              description = ''
-                Whether to allow X11 connections to be forwarded.
-              '';
-            };
-            PasswordAuthentication = lib.mkOption {
-              type = lib.types.nullOr lib.types.bool;
-              default = true;
-              description = ''
-                Specifies whether password authentication is allowed.
-              '';
-            };
-            PermitRootLogin = lib.mkOption {
-              default = "prohibit-password";
-              type = lib.types.nullOr (lib.types.enum ["yes" "without-password" "prohibit-password" "forced-commands-only" "no"]);
-              description = ''
-                Whether the root user can login using ssh.
-              '';
-            };
-            KbdInteractiveAuthentication = lib.mkOption {
-              type = lib.types.nullOr lib.types.bool;
-              default = true;
-              description = ''
-                Specifies whether keyboard-interactive authentication is allowed.
-              '';
-            };
-            GatewayPorts = lib.mkOption {
-              type = lib.types.nullOr lib.types.str;
-              default = "no";
-              description = ''
-                Specifies whether remote hosts are allowed to connect to
-                ports forwarded for the client.  See
-                {manpage}`sshd_config(5)`.
-              '';
-            };
-            KexAlgorithms = lib.mkOption {
-              type = lib.types.nullOr (lib.types.listOf lib.types.str);
-              default = [
-                "sntrup761x25519-sha512@openssh.com"
-                "curve25519-sha256"
-                "curve25519-sha256@libssh.org"
-                "diffie-hellman-group-exchange-sha256"
-              ];
-              description = ''
-                Allowed key exchange algorithms
-
-                Uses the lower bound recommended in both
-                <https://stribika.github.io/2015/01/04/secure-secure-shell.html>
-                and
-                <https://infosec.mozilla.org/guidelines/openssh#modern-openssh-67>
-              '';
-            };
-            Macs = lib.mkOption {
-              type = lib.types.nullOr (lib.types.listOf lib.types.str);
-              default = [
-                "hmac-sha2-512-etm@openssh.com"
-                "hmac-sha2-256-etm@openssh.com"
-                "umac-128-etm@openssh.com"
-              ];
-              description = ''
-                Allowed MACs
-
-                Defaults to recommended settings from both
-                <https://stribika.github.io/2015/01/04/secure-secure-shell.html>
-                and
-                <https://infosec.mozilla.org/guidelines/openssh#modern-openssh-67>
-              '';
-            };
-            StrictModes = lib.mkOption {
-              type = lib.types.nullOr (lib.types.bool);
-              default = true;
-              description = ''
-                Whether sshd should check file modes and ownership of directories
-              '';
-            };
-            Ciphers = lib.mkOption {
-              type = lib.types.nullOr (lib.types.listOf lib.types.str);
-              default = [
-                "chacha20-poly1305@openssh.com"
-                "aes256-gcm@openssh.com"
-                "aes128-gcm@openssh.com"
-                "aes256-ctr"
-                "aes192-ctr"
-                "aes128-ctr"
-              ];
-              description = ''
-                Allowed ciphers
-
-                Defaults to recommended settings from both
-                <https://stribika.github.io/2015/01/04/secure-secure-shell.html>
-                and
-                <https://infosec.mozilla.org/guidelines/openssh#modern-openssh-67>
-              '';
-            };
-            AllowUsers = lib.mkOption {
-              type = with lib.types; nullOr (listOf str);
-              default = null;
-              description = ''
-                If specified, login is allowed only for the listed users.
-                See {manpage}`sshd_config(5)` for details.
-              '';
-            };
-            DenyUsers = lib.mkOption {
-              type = with lib.types; nullOr (listOf str);
-              default = null;
-              description = ''
-                If specified, login is denied for all listed users. Takes
-                precedence over [](#opt-services.openssh.settings.AllowUsers).
-                See {manpage}`sshd_config(5)` for details.
-              '';
-            };
-            AllowGroups = lib.mkOption {
-              type = with lib.types; nullOr (listOf str);
-              default = null;
-              description = ''
-                If specified, login is allowed only for users part of the
-                listed groups.
-                See {manpage}`sshd_config(5)` for details.
-              '';
-            };
-            DenyGroups = lib.mkOption {
-              type = with lib.types; nullOr (listOf str);
-              default = null;
-              description = ''
-                If specified, login is denied for all users part of the listed
-                groups. Takes precedence over
-                [](#opt-services.openssh.settings.AllowGroups). See
-                {manpage}`sshd_config(5)` for details.
-              '';
+        type = lib.types.submodule (
+          { name, ... }:
+          {
+            freeformType = settingsFormat.type;
+            options = {
+              AuthorizedPrincipalsFile = lib.mkOption {
+                type = lib.types.nullOr lib.types.str;
+                default = "none"; # upstream default
+                description = ''
+                  Specifies a file that lists principal names that are accepted for certificate authentication. The default
+                  is `"none"`, i.e. not to use	a principals file.
+                '';
+              };
+              LogLevel = lib.mkOption {
+                type = lib.types.nullOr (
+                  lib.types.enum [
+                    "QUIET"
+                    "FATAL"
+                    "ERROR"
+                    "INFO"
+                    "VERBOSE"
+                    "DEBUG"
+                    "DEBUG1"
+                    "DEBUG2"
+                    "DEBUG3"
+                  ]
+                );
+                default = "INFO"; # upstream default
+                description = ''
+                  Gives the verbosity level that is used when logging messages from sshd(8). Logging with a DEBUG level
+                  violates the privacy of users and is not recommended.
+                '';
+              };
+              UsePAM = lib.mkEnableOption "PAM authentication" // {
+                default = true;
+                type = lib.types.nullOr lib.types.bool;
+              };
+              UseDns = lib.mkOption {
+                type = lib.types.nullOr lib.types.bool;
+                # apply if cfg.useDns then "yes" else "no"
+                default = false;
+                description = ''
+                  Specifies whether sshd(8) should look up the remote host name, and to check that the resolved host name for
+                  the remote IP address maps back to the very same IP address.
+                  If this option is set to no (the default) then only addresses and not host names may be used in
+                  ~/.ssh/authorized_keys from and sshd_config Match Host directives.
+                '';
+              };
+              X11Forwarding = lib.mkOption {
+                type = lib.types.nullOr lib.types.bool;
+                default = false;
+                description = ''
+                  Whether to allow X11 connections to be forwarded.
+                '';
+              };
+              PasswordAuthentication = lib.mkOption {
+                type = lib.types.nullOr lib.types.bool;
+                default = true;
+                description = ''
+                  Specifies whether password authentication is allowed.
+                '';
+              };
+              PermitRootLogin = lib.mkOption {
+                default = "prohibit-password";
+                type = lib.types.nullOr (
+                  lib.types.enum [
+                    "yes"
+                    "without-password"
+                    "prohibit-password"
+                    "forced-commands-only"
+                    "no"
+                  ]
+                );
+                description = ''
+                  Whether the root user can login using ssh.
+                '';
+              };
+              KbdInteractiveAuthentication = lib.mkOption {
+                type = lib.types.nullOr lib.types.bool;
+                default = true;
+                description = ''
+                  Specifies whether keyboard-interactive authentication is allowed.
+                '';
+              };
+              GatewayPorts = lib.mkOption {
+                type = lib.types.nullOr lib.types.str;
+                default = "no";
+                description = ''
+                  Specifies whether remote hosts are allowed to connect to
+                  ports forwarded for the client.  See
+                  {manpage}`sshd_config(5)`.
+                '';
+              };
+              KexAlgorithms = lib.mkOption {
+                type = lib.types.nullOr (lib.types.listOf lib.types.str);
+                default = [
+                  "sntrup761x25519-sha512@openssh.com"
+                  "curve25519-sha256"
+                  "curve25519-sha256@libssh.org"
+                  "diffie-hellman-group-exchange-sha256"
+                ];
+                description = ''
+                  Allowed key exchange algorithms
+
+                  Uses the lower bound recommended in both
+                  <https://stribika.github.io/2015/01/04/secure-secure-shell.html>
+                  and
+                  <https://infosec.mozilla.org/guidelines/openssh#modern-openssh-67>
+                '';
+              };
+              Macs = lib.mkOption {
+                type = lib.types.nullOr (lib.types.listOf lib.types.str);
+                default = [
+                  "hmac-sha2-512-etm@openssh.com"
+                  "hmac-sha2-256-etm@openssh.com"
+                  "umac-128-etm@openssh.com"
+                ];
+                description = ''
+                  Allowed MACs
+
+                  Defaults to recommended settings from both
+                  <https://stribika.github.io/2015/01/04/secure-secure-shell.html>
+                  and
+                  <https://infosec.mozilla.org/guidelines/openssh#modern-openssh-67>
+                '';
+              };
+              StrictModes = lib.mkOption {
+                type = lib.types.nullOr (lib.types.bool);
+                default = true;
+                description = ''
+                  Whether sshd should check file modes and ownership of directories
+                '';
+              };
+              Ciphers = lib.mkOption {
+                type = lib.types.nullOr (lib.types.listOf lib.types.str);
+                default = [
+                  "chacha20-poly1305@openssh.com"
+                  "aes256-gcm@openssh.com"
+                  "aes128-gcm@openssh.com"
+                  "aes256-ctr"
+                  "aes192-ctr"
+                  "aes128-ctr"
+                ];
+                description = ''
+                  Allowed ciphers
+
+                  Defaults to recommended settings from both
+                  <https://stribika.github.io/2015/01/04/secure-secure-shell.html>
+                  and
+                  <https://infosec.mozilla.org/guidelines/openssh#modern-openssh-67>
+                '';
+              };
+              AllowUsers = lib.mkOption {
+                type = with lib.types; nullOr (listOf str);
+                default = null;
+                description = ''
+                  If specified, login is allowed only for the listed users.
+                  See {manpage}`sshd_config(5)` for details.
+                '';
+              };
+              DenyUsers = lib.mkOption {
+                type = with lib.types; nullOr (listOf str);
+                default = null;
+                description = ''
+                  If specified, login is denied for all listed users. Takes
+                  precedence over [](#opt-services.openssh.settings.AllowUsers).
+                  See {manpage}`sshd_config(5)` for details.
+                '';
+              };
+              AllowGroups = lib.mkOption {
+                type = with lib.types; nullOr (listOf str);
+                default = null;
+                description = ''
+                  If specified, login is allowed only for users part of the
+                  listed groups.
+                  See {manpage}`sshd_config(5)` for details.
+                '';
+              };
+              DenyGroups = lib.mkOption {
+                type = with lib.types; nullOr (listOf str);
+                default = null;
+                description = ''
+                  If specified, login is denied for all users part of the listed
+                  groups. Takes precedence over
+                  [](#opt-services.openssh.settings.AllowGroups). See
+                  {manpage}`sshd_config(5)` for details.
+                '';
+              };
+              # Disabled by default, since pam_motd handles this.
+              PrintMotd = lib.mkEnableOption "printing /etc/motd when a user logs in interactively" // {
+                type = lib.types.nullOr lib.types.bool;
+              };
             };
-            # Disabled by default, since pam_motd handles this.
-            PrintMotd =
-              lib.mkEnableOption "printing /etc/motd when a user logs in interactively"
-              // { type = lib.types.nullOr lib.types.bool; };
-          };
-        });
+          }
+        );
       };
 
       extraConfig = lib.mkOption {
@@ -539,204 +789,245 @@ in
 
   };
 
-
   ###### implementation
 
   config = lib.mkIf cfg.enable {
 
-    users.users.sshd =
-      {
-        isSystemUser = true;
-        group = "sshd";
-        description = "SSH privilege separation user";
-      };
-    users.groups.sshd = {};
+    users.users.sshd = {
+      isSystemUser = true;
+      group = "sshd";
+      description = "SSH privilege separation user";
+    };
+    users.groups.sshd = { };
 
     services.openssh.moduliFile = lib.mkDefault "${cfg.package}/etc/ssh/moduli";
     services.openssh.sftpServerExecutable = lib.mkDefault "${cfg.package}/libexec/sftp-server";
 
-    environment.etc = authKeysFiles // authPrincipalsFiles //
-      { "ssh/moduli".source = cfg.moduliFile;
+    environment.etc =
+      authKeysFiles
+      // authPrincipalsFiles
+      // {
+        "ssh/moduli".source = cfg.moduliFile;
         "ssh/sshd_config".source = sshconf;
       };
 
     systemd =
       let
-        service =
-          { description = "SSH Daemon";
-            wantedBy = lib.optional (!cfg.startWhenNeeded) "multi-user.target";
-            after = [ "network.target" ];
-            stopIfChanged = false;
-            path = [ cfg.package pkgs.gawk ];
-            environment.LD_LIBRARY_PATH = nssModulesPath;
-
-            restartTriggers = lib.optionals (!cfg.startWhenNeeded) [
-              config.environment.etc."ssh/sshd_config".source
-            ];
-
-            preStart =
-              ''
-                # Make sure we don't write to stdout, since in case of
-                # socket activation, it goes to the remote side (#19589).
-                exec >&2
-
-                ${lib.flip lib.concatMapStrings cfg.hostKeys (k: ''
-                  if ! [ -s "${k.path}" ]; then
-                      if ! [ -h "${k.path}" ]; then
-                          rm -f "${k.path}"
-                      fi
-                      mkdir -p "$(dirname '${k.path}')"
-                      chmod 0755 "$(dirname '${k.path}')"
-                      ssh-keygen \
-                        -t "${k.type}" \
-                        ${lib.optionalString (k ? bits) "-b ${toString k.bits}"} \
-                        ${lib.optionalString (k ? rounds) "-a ${toString k.rounds}"} \
-                        ${lib.optionalString (k ? comment) "-C '${k.comment}'"} \
-                        ${lib.optionalString (k ? openSSHFormat && k.openSSHFormat) "-o"} \
-                        -f "${k.path}" \
-                        -N ""
-                  fi
-                '')}
-              '';
-
-            serviceConfig =
-              { ExecStart =
-                  (lib.optionalString cfg.startWhenNeeded "-") +
-                  "${cfg.package}/bin/sshd " + (lib.optionalString cfg.startWhenNeeded "-i ") +
-                  "-D " +  # don't detach into a daemon process
-                  "-f /etc/ssh/sshd_config";
-                KillMode = "process";
-              } // (if cfg.startWhenNeeded then {
-                StandardInput = "socket";
-                StandardError = "journal";
-              } else {
-                Restart = "always";
-                Type = "simple";
-              });
+        service = {
+          description = "SSH Daemon";
+          wantedBy = lib.optional (!cfg.startWhenNeeded) "multi-user.target";
+          after = [ "network.target" ];
+          stopIfChanged = false;
+          path = [
+            cfg.package
+            pkgs.gawk
+          ];
+          environment.LD_LIBRARY_PATH = nssModulesPath;
 
-          };
+          restartTriggers = lib.optionals (!cfg.startWhenNeeded) [
+            config.environment.etc."ssh/sshd_config".source
+          ];
+
+          preStart = ''
+            # Make sure we don't write to stdout, since in case of
+            # socket activation, it goes to the remote side (#19589).
+            exec >&2
+
+            ${lib.flip lib.concatMapStrings cfg.hostKeys (k: ''
+              if ! [ -s "${k.path}" ]; then
+                  if ! [ -h "${k.path}" ]; then
+                      rm -f "${k.path}"
+                  fi
+                  mkdir -p "$(dirname '${k.path}')"
+                  chmod 0755 "$(dirname '${k.path}')"
+                  ssh-keygen \
+                    -t "${k.type}" \
+                    ${lib.optionalString (k ? bits) "-b ${toString k.bits}"} \
+                    ${lib.optionalString (k ? rounds) "-a ${toString k.rounds}"} \
+                    ${lib.optionalString (k ? comment) "-C '${k.comment}'"} \
+                    ${lib.optionalString (k ? openSSHFormat && k.openSSHFormat) "-o"} \
+                    -f "${k.path}" \
+                    -N ""
+              fi
+            '')}
+          '';
+
+          serviceConfig =
+            {
+              ExecStart =
+                (lib.optionalString cfg.startWhenNeeded "-")
+                + "${cfg.package}/bin/sshd "
+                + (lib.optionalString cfg.startWhenNeeded "-i ")
+                + "-D "
+                # don't detach into a daemon process
+                + "-f /etc/ssh/sshd_config";
+              KillMode = "process";
+            }
+            // (
+              if cfg.startWhenNeeded then
+                {
+                  StandardInput = "socket";
+                  StandardError = "journal";
+                }
+              else
+                {
+                  Restart = "always";
+                  Type = "simple";
+                }
+            );
+
+        };
       in
 
-      if cfg.startWhenNeeded then {
+      if cfg.startWhenNeeded then
+        {
 
-        sockets.sshd =
-          { description = "SSH Socket";
+          sockets.sshd = {
+            description = "SSH Socket";
             wantedBy = [ "sockets.target" ];
-            socketConfig.ListenStream = if cfg.listenAddresses != [] then
-              lib.concatMap
-                ({ addr, port }:
-                  if port != null then [ "${addr}:${toString port}" ]
-                  else map (p: "${addr}:${toString p}") cfg.ports)
-                cfg.listenAddresses
-            else
-              cfg.ports;
+            socketConfig.ListenStream =
+              if cfg.listenAddresses != [ ] then
+                lib.concatMap (
+                  { addr, port }:
+                  if port != null then [ "${addr}:${toString port}" ] else map (p: "${addr}:${toString p}") cfg.ports
+                ) cfg.listenAddresses
+              else
+                cfg.ports;
             socketConfig.Accept = true;
             # Prevent brute-force attacks from shutting down socket
             socketConfig.TriggerLimitIntervalSec = 0;
           };
 
-        services."sshd@" = service;
+          services."sshd@" = service;
 
-      } else {
+        }
+      else
+        {
 
-        services.sshd = service;
+          services.sshd = service;
 
-      };
+        };
 
     networking.firewall.allowedTCPPorts = lib.optionals cfg.openFirewall cfg.ports;
 
-    security.pam.services.sshd = lib.mkIf cfg.settings.UsePAM
-      { startSession = true;
-        showMotd = true;
-        unixAuth =
-          if cfg.settings.PasswordAuthentication == true
-          then true
-          else false;
-      };
+    security.pam.services.sshd = lib.mkIf cfg.settings.UsePAM {
+      startSession = true;
+      showMotd = true;
+      unixAuth = if cfg.settings.PasswordAuthentication == true then true else false;
+    };
 
     # These values are merged with the ones defined externally, see:
     # https://github.com/NixOS/nixpkgs/pull/10155
     # https://github.com/NixOS/nixpkgs/pull/41745
     services.openssh.authorizedKeysFiles =
-      lib.optional cfg.authorizedKeysInHomedir "%h/.ssh/authorized_keys" ++ [ "/etc/ssh/authorized_keys.d/%u" ];
+      lib.optional cfg.authorizedKeysInHomedir "%h/.ssh/authorized_keys"
+      ++ [ "/etc/ssh/authorized_keys.d/%u" ];
 
-    services.openssh.settings.AuthorizedPrincipalsFile = lib.mkIf (authPrincipalsFiles != {}) "/etc/ssh/authorized_principals.d/%u";
+    services.openssh.settings.AuthorizedPrincipalsFile = lib.mkIf (
+      authPrincipalsFiles != { }
+    ) "/etc/ssh/authorized_principals.d/%u";
 
-    services.openssh.extraConfig = lib.mkOrder 0
-      ''
-        Banner ${if cfg.banner == null then "none" else pkgs.writeText "ssh_banner" cfg.banner}
+    services.openssh.extraConfig = lib.mkOrder 0 ''
+      Banner ${if cfg.banner == null then "none" else pkgs.writeText "ssh_banner" cfg.banner}
 
-        AddressFamily ${if config.networking.enableIPv6 then "any" else "inet"}
-        ${lib.concatMapStrings (port: ''
-          Port ${toString port}
-        '') cfg.ports}
+      AddressFamily ${if config.networking.enableIPv6 then "any" else "inet"}
+      ${lib.concatMapStrings (port: ''
+        Port ${toString port}
+      '') cfg.ports}
 
-        ${lib.concatMapStrings ({ port, addr, ... }: ''
+      ${lib.concatMapStrings (
+        { port, addr, ... }:
+        ''
           ListenAddress ${addr}${lib.optionalString (port != null) (":" + toString port)}
-        '') cfg.listenAddresses}
-
-        ${lib.optionalString cfgc.setXAuthLocation ''
-            XAuthLocation ${pkgs.xorg.xauth}/bin/xauth
-        ''}
-        ${lib.optionalString cfg.allowSFTP ''
-          Subsystem sftp ${cfg.sftpServerExecutable} ${lib.concatStringsSep " " cfg.sftpFlags}
-        ''}
-        AuthorizedKeysFile ${toString cfg.authorizedKeysFiles}
-        ${lib.optionalString (cfg.authorizedKeysCommand != "none") ''
-          AuthorizedKeysCommand ${cfg.authorizedKeysCommand}
-          AuthorizedKeysCommandUser ${cfg.authorizedKeysCommandUser}
-        ''}
-
-        ${lib.flip lib.concatMapStrings cfg.hostKeys (k: ''
-          HostKey ${k.path}
-        '')}
-      '';
+        ''
+      ) cfg.listenAddresses}
+
+      ${lib.optionalString cfgc.setXAuthLocation ''
+        XAuthLocation ${pkgs.xorg.xauth}/bin/xauth
+      ''}
+      ${lib.optionalString cfg.allowSFTP ''
+        Subsystem sftp ${cfg.sftpServerExecutable} ${lib.concatStringsSep " " cfg.sftpFlags}
+      ''}
+      AuthorizedKeysFile ${toString cfg.authorizedKeysFiles}
+      ${lib.optionalString (cfg.authorizedKeysCommand != "none") ''
+        AuthorizedKeysCommand ${cfg.authorizedKeysCommand}
+        AuthorizedKeysCommandUser ${cfg.authorizedKeysCommandUser}
+      ''}
+
+      ${lib.flip lib.concatMapStrings cfg.hostKeys (k: ''
+        HostKey ${k.path}
+      '')}
+    '';
 
     system.checks = [
       (pkgs.runCommand "check-sshd-config"
         {
           nativeBuildInputs = [ validationPackage ];
-        } ''
-        ${lib.concatMapStringsSep "\n"
-          (lport: "sshd -G -T -C lport=${toString lport} -f ${sshconf} > /dev/null")
-          cfg.ports}
-        ${lib.concatMapStringsSep "\n"
-          (la:
-            lib.concatMapStringsSep "\n"
-              (port: "sshd -G -T -C ${lib.escapeShellArg "laddr=${la.addr},lport=${toString port}"} -f ${sshconf} > /dev/null")
-              (if la.port != null then [ la.port ] else cfg.ports)
-          )
-          cfg.listenAddresses}
-        touch $out
-      '')
+        }
+        ''
+          ${lib.concatMapStringsSep "\n" (
+            lport: "sshd -G -T -C lport=${toString lport} -f ${sshconf} > /dev/null"
+          ) cfg.ports}
+          ${lib.concatMapStringsSep "\n" (
+            la:
+            lib.concatMapStringsSep "\n" (
+              port:
+              "sshd -G -T -C ${lib.escapeShellArg "laddr=${la.addr},lport=${toString port}"} -f ${sshconf} > /dev/null"
+            ) (if la.port != null then [ la.port ] else cfg.ports)
+          ) cfg.listenAddresses}
+          touch $out
+        ''
+      )
     ];
 
-    assertions = [{ assertion = if cfg.settings.X11Forwarding then cfgc.setXAuthLocation else true;
-                    message = "cannot enable X11 forwarding without setting xauth location";}
-                  { assertion = (builtins.match "(.*\n)?(\t )*[Kk][Ee][Rr][Bb][Ee][Rr][Oo][Ss][Aa][Uu][Tt][Hh][Ee][Nn][Tt][Ii][Cc][Aa][Tt][Ii][Oo][Nn][ |\t|=|\"]+yes.*" "${configFile}\n${cfg.extraConfig}") != null -> cfgc.package.withKerberos;
-                    message = "cannot enable Kerberos authentication without using a package with Kerberos support";}
-                  { assertion = (builtins.match "(.*\n)?(\t )*[Gg][Ss][Ss][Aa][Pp][Ii][Aa][Uu][Tt][Hh][Ee][Nn][Tt][Ii][Cc][Aa][Tt][Ii][Oo][Nn][ |\t|=|\"]+yes.*" "${configFile}\n${cfg.extraConfig}") != null -> cfgc.package.withKerberos;
-                    message = "cannot enable GSSAPI authentication without using a package with Kerberos support";}
-                  (let
-                    duplicates =
-                      # Filter out the groups with more than 1 element
-                      lib.filter (l: lib.length l > 1) (
-                        # Grab the groups, we don't care about the group identifiers
-                        lib.attrValues (
-                          # Group the settings that are the same in lower case
-                          lib.groupBy lib.strings.toLower (lib.attrNames cfg.settings)
-                        )
-                      );
-                    formattedDuplicates = lib.concatMapStringsSep ", " (dupl: "(${lib.concatStringsSep ", " dupl})") duplicates;
-                  in
-                  {
-                    assertion = lib.length duplicates == 0;
-                    message = ''Duplicate sshd config key; does your capitalization match the option's? Duplicate keys: ${formattedDuplicates}'';
-                  })]
-      ++ lib.forEach cfg.listenAddresses ({ addr, ... }: {
-        assertion = addr != null;
-        message = "addr must be specified in each listenAddresses entry";
-      });
+    assertions =
+      [
+        {
+          assertion = if cfg.settings.X11Forwarding then cfgc.setXAuthLocation else true;
+          message = "cannot enable X11 forwarding without setting xauth location";
+        }
+        {
+          assertion =
+            (builtins.match "(.*\n)?(\t )*[Kk][Ee][Rr][Bb][Ee][Rr][Oo][Ss][Aa][Uu][Tt][Hh][Ee][Nn][Tt][Ii][Cc][Aa][Tt][Ii][Oo][Nn][ |\t|=|\"]+yes.*" "${configFile}\n${cfg.extraConfig}")
+            != null
+            -> cfgc.package.withKerberos;
+          message = "cannot enable Kerberos authentication without using a package with Kerberos support";
+        }
+        {
+          assertion =
+            (builtins.match "(.*\n)?(\t )*[Gg][Ss][Ss][Aa][Pp][Ii][Aa][Uu][Tt][Hh][Ee][Nn][Tt][Ii][Cc][Aa][Tt][Ii][Oo][Nn][ |\t|=|\"]+yes.*" "${configFile}\n${cfg.extraConfig}")
+            != null
+            -> cfgc.package.withKerberos;
+          message = "cannot enable GSSAPI authentication without using a package with Kerberos support";
+        }
+        (
+          let
+            duplicates =
+              # Filter out the groups with more than 1 element
+              lib.filter (l: lib.length l > 1) (
+                # Grab the groups, we don't care about the group identifiers
+                lib.attrValues (
+                  # Group the settings that are the same in lower case
+                  lib.groupBy lib.strings.toLower (lib.attrNames cfg.settings)
+                )
+              );
+            formattedDuplicates = lib.concatMapStringsSep ", " (
+              dupl: "(${lib.concatStringsSep ", " dupl})"
+            ) duplicates;
+          in
+          {
+            assertion = lib.length duplicates == 0;
+            message = ''Duplicate sshd config key; does your capitalization match the option's? Duplicate keys: ${formattedDuplicates}'';
+          }
+        )
+      ]
+      ++ lib.forEach cfg.listenAddresses (
+        { addr, ... }:
+        {
+          assertion = addr != null;
+          message = "addr must be specified in each listenAddresses entry";
+        }
+      );
   };
 
 }
