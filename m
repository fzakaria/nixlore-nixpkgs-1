From: "TheRealGramdalf" <gramdalftech@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/pgadmin: format with nixfmt-rfc-style
Date: Wed, 17 Jul 2024 22:30:53 +0000
Message-ID: <328042.patch.478ee172d381@nixpkgs.nixlore.dev>
In-Reply-To: <328042@nixpkgs.nixlore.dev>
References: <328042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/328042/commits/478ee172d3818fc36dce47a8f94d61742e6bd87c
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/admin/pgadmin.nix | 144 ++++++++++++++++-------
 1 file changed, 100 insertions(+), 44 deletions(-)

diff --git a/nixos/modules/services/admin/pgadmin.nix b/nixos/modules/services/admin/pgadmin.nix
index 1d7fdc3d7da5..6c21daa1f12f 100644
--- a/nixos/modules/services/admin/pgadmin.nix
+++ b/nixos/modules/services/admin/pgadmin.nix
@@ -7,28 +7,78 @@
 
 let
   cfg = config.services.pgadmin;
-  inherit (lib.types) int bool str oneOf listOf attrsOf port path nullOr;
-  inherit (lib) mkEnableOption mkOption mkPackageOption mkDefault mkForce mkIf mapAttrsToList concatStringsSep optional optionalAttrs optionalString escapeShellArg;
+  inherit (lib.types)
+    int
+    bool
+    str
+    oneOf
+    listOf
+    attrsOf
+    port
+    path
+    nullOr
+    ;
+  inherit (lib)
+    mkEnableOption
+    mkOption
+    mkPackageOption
+    mkDefault
+    mkForce
+    mkIf
+    mapAttrsToList
+    concatStringsSep
+    optional
+    optionalAttrs
+    optionalString
+    escapeShellArg
+    ;
 
-  _base = [ int bool str ];
-  base = oneOf ([ (listOf (oneOf _base)) (attrsOf (oneOf _base)) ] ++ _base);
+  _base = [
+    int
+    bool
+    str
+  ];
+  base = oneOf (
+    [
+      (listOf (oneOf _base))
+      (attrsOf (oneOf _base))
+    ]
+    ++ _base
+  );
 
-  formatAttrset = attr:
-    "{${concatStringsSep "\n" (mapAttrsToList (key: value: "${builtins.toJSON key}: ${formatPyValue value},") attr)}}";
+  formatAttrset =
+    attr:
+    "{${
+      concatStringsSep "\n" (
+        mapAttrsToList (key: value: "${builtins.toJSON key}: ${formatPyValue value},") attr
+      )
+    }}";
 
-  formatPyValue = value:
-    if builtins.isString value then builtins.toJSON value
-    else if value ? _expr then value._expr
-    else if builtins.isInt value then toString value
-    else if builtins.isBool value then (if value then "True" else "False")
-    else if builtins.isAttrs value then (formatAttrset value)
-    else if builtins.isList value then "[${concatStringsSep "\n" (map (v: "${formatPyValue v},") value)}]"
-    else throw "Unrecognized type";
+  formatPyValue =
+    value:
+    if builtins.isString value then
+      builtins.toJSON value
+    else if value ? _expr then
+      value._expr
+    else if builtins.isInt value then
+      toString value
+    else if builtins.isBool value then
+      (if value then "True" else "False")
+    else if builtins.isAttrs value then
+      (formatAttrset value)
+    else if builtins.isList value then
+      "[${concatStringsSep "\n" (map (v: "${formatPyValue v},") value)}]"
+    else
+      throw "Unrecognized type";
 
-  formatPy = attrs:
-    concatStringsSep "\n" (mapAttrsToList (key: value: "${key} = ${formatPyValue value}") attrs);
+  formatPy =
+    attrs: concatStringsSep "\n" (mapAttrsToList (key: value: "${key} = ${formatPyValue value}") attrs);
 
-  pyType = attrsOf (oneOf [ (attrsOf base) (listOf base) base ]);
+  pyType = attrsOf (oneOf [
+    (attrsOf base)
+    (listOf base)
+    base
+  ]);
 in
 {
   options.services.pgadmin = {
@@ -153,21 +203,22 @@ in
   config = mkIf (cfg.enable) {
     networking.firewall.allowedTCPPorts = mkIf (cfg.openFirewall) [ cfg.port ];
 
-    services.pgadmin.settings = {
-      DEFAULT_SERVER_PORT = cfg.port;
-      PASSWORD_LENGTH_MIN = cfg.minimumPasswordLength;
-      SERVER_MODE = true;
-      UPGRADE_CHECK_ENABLED = false;
-    } // (optionalAttrs cfg.openFirewall {
-      DEFAULT_SERVER = mkDefault "::";
-    }) // (optionalAttrs cfg.emailServer.enable {
-      MAIL_SERVER = cfg.emailServer.address;
-      MAIL_PORT = cfg.emailServer.port;
-      MAIL_USE_SSL = cfg.emailServer.useSSL;
-      MAIL_USE_TLS = cfg.emailServer.useTLS;
-      MAIL_USERNAME = cfg.emailServer.username;
-      SECURITY_EMAIL_SENDER = cfg.emailServer.sender;
-    });
+    services.pgadmin.settings =
+      {
+        DEFAULT_SERVER_PORT = cfg.port;
+        PASSWORD_LENGTH_MIN = cfg.minimumPasswordLength;
+        SERVER_MODE = true;
+        UPGRADE_CHECK_ENABLED = false;
+      }
+      // (optionalAttrs cfg.openFirewall { DEFAULT_SERVER = mkDefault "::"; })
+      // (optionalAttrs cfg.emailServer.enable {
+        MAIL_SERVER = cfg.emailServer.address;
+        MAIL_PORT = cfg.emailServer.port;
+        MAIL_USE_SSL = cfg.emailServer.useSSL;
+        MAIL_USE_TLS = cfg.emailServer.useTLS;
+        MAIL_USERNAME = cfg.emailServer.username;
+        SECURITY_EMAIL_SENDER = cfg.emailServer.sender;
+      });
 
     systemd.services.pgadmin = {
       wantedBy = [ "multi-user.target" ];
@@ -177,7 +228,11 @@ in
       # in case postgres doesn't start, pgadmin will just start normally
       wants = [ "postgresql.service" ];
 
-      path = [ config.services.postgresql.package pkgs.coreutils pkgs.bash ];
+      path = [
+        config.services.postgresql.package
+        pkgs.coreutils
+        pkgs.bash
+      ];
 
       preStart = ''
         # NOTE: this is idempotent (aka running it twice has no effect)
@@ -204,9 +259,7 @@ in
         ) | ${cfg.package}/bin/pgadmin4-cli setup-db
       '';
 
-      restartTriggers = [
-        "/etc/pgadmin/config_system.py"
-      ];
+      restartTriggers = [ "/etc/pgadmin/config_system.py" ];
 
       serviceConfig = {
         User = cfg.user;
@@ -215,8 +268,9 @@ in
         LogsDirectory = "pgadmin";
         StateDirectory = "pgadmin";
         ExecStart = "${cfg.package}/bin/pgadmin4";
-        LoadCredential = [ "initial_password:${cfg.initialPasswordFile}" ]
-          ++ optional cfg.emailServer.enable "email_password:${cfg.emailServer.passwordFile}";
+        LoadCredential = [
+          "initial_password:${cfg.initialPasswordFile}"
+        ] ++ optional cfg.emailServer.enable "email_password:${cfg.emailServer.passwordFile}";
       };
     };
 
@@ -229,12 +283,14 @@ in
     users.groups = mkIf (cfg.group == "pgadmin") { pgadmin = { }; };
 
     environment.etc."pgadmin/config_system.py" = {
-      text = optionalString cfg.emailServer.enable ''
-        import os
-        with open(os.path.join(os.environ['CREDENTIALS_DIRECTORY'], 'email_password')) as f:
-          pw = f.read()
-        MAIL_PASSWORD = pw
-      '' + formatPy cfg.settings;
+      text =
+        optionalString cfg.emailServer.enable ''
+          import os
+          with open(os.path.join(os.environ['CREDENTIALS_DIRECTORY'], 'email_password')) as f:
+            pw = f.read()
+          MAIL_PASSWORD = pw
+        ''
+        + formatPy cfg.settings;
       mode = "0600";
       user = cfg.user;
       group = cfg.group;
