From: "TheRealGramdalf" <gramdalftech@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/traefik: Update and revamp module
Date: Sun, 08 Dec 2024 06:13:03 +0000
Message-ID: <363074.patch.52ffc3684000@nixpkgs.nixlore.dev>
In-Reply-To: <363074@nixpkgs.nixlore.dev>
References: <363074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/363074/commits/52ffc3684000c83ea7aa222b0d2cc6a0a3332271
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/web-servers/traefik.nix  | 475 ++++++++++++++----
 1 file changed, 369 insertions(+), 106 deletions(-)

diff --git a/nixos/modules/services/web-servers/traefik.nix b/nixos/modules/services/web-servers/traefik.nix
index b45a9fa9fbf6..d05cce94ae77 100644
--- a/nixos/modules/services/web-servers/traefik.nix
+++ b/nixos/modules/services/web-servers/traefik.nix
@@ -4,148 +4,390 @@
   pkgs,
   ...
 }:
-
 let
-  cfg = config.services.traefik;
+  inherit (lib.types)
+    nullOr
+    listOf
+    attrsOf
+    submodule
+    str
+    path
+    bool
+    package
+    ;
+  inherit (lib)
+    optional
+    optionals
+    optionalAttrs
+    mkIf
+    mkDefault
+    mkOption
+    mkEnableOption
+    mkPackageOption
+    mkRenamedOptionModule
+    mkMerge
+    mapAttrsToList
+    literalExpression
+    getExe
+    getExe'
+    ;
+  inherit (builtins) toJSON;
+  inherit (pkgs) writeText;
 
-  format = pkgs.formats.toml { };
+  cfg = config.services.traefik;
+  jsonValue = (pkgs.formats.json { }).type;
 
-  dynamicConfigFile =
-    if cfg.dynamicConfigFile == null then
-      format.generate "config.toml" cfg.dynamicConfigOptions
+  staticFile =
+    if cfg.static.file == null then
+      writeText "static_config.json" (toJSON cfg.static.settings)
     else
-      cfg.dynamicConfigFile;
+      cfg.static.file;
 
-  staticConfigFile =
-    if cfg.staticConfigFile == null then
-      format.generate "config.toml" (
-        lib.recursiveUpdate cfg.staticConfigOptions {
-          providers.file.filename = "${dynamicConfigFile}";
-        }
-      )
-    else
-      cfg.staticConfigFile;
-
-  finalStaticConfigFile =
-    if cfg.environmentFiles == [ ] then staticConfigFile else "/run/traefik/config.toml";
+  finalStaticFile = if !cfg.useEnvSubst then staticFile else "/run/traefik/config.json";
 in
 {
+  imports = [
+    (mkRenamedOptionModule
+      [
+        "services"
+        "traefik"
+        "staticConfigFile"
+      ]
+      [
+        "services"
+        "traefik"
+        "static"
+        "file"
+      ]
+    )
+    (mkRenamedOptionModule
+      [
+        "services"
+        "traefik"
+        "staticConfigOptions"
+      ]
+      [
+        "services"
+        "traefik"
+        "static"
+        "settings"
+      ]
+    )
+    (mkRenamedOptionModule
+      [
+        "services"
+        "traefik"
+        "dynamicConfigFile"
+      ]
+      [
+        "services"
+        "traefik"
+        "dynamic"
+        "file"
+      ]
+    )
+    (mkRenamedOptionModule
+      [
+        "services"
+        "traefik"
+        "dynamicConfigOptions"
+      ]
+      [
+        "services"
+        "traefik"
+        "dynamic"
+        "settings"
+      ]
+    )
+  ];
   options.services.traefik = {
-    enable = lib.mkEnableOption "Traefik web server";
+    enable = mkEnableOption "Traefik web server";
+    package = mkPackageOption pkgs "traefik" { };
 
-    staticConfigFile = lib.mkOption {
-      default = null;
-      example = lib.literalExpression "/path/to/static_config.toml";
-      type = with lib.types; nullOr path;
-      description = ''
-        Path to traefik's static configuration to use.
-        (Using that option has precedence over `staticConfigOptions` and `dynamicConfigOptions`)
-      '';
-    };
+    static = {
+      file = mkOption {
+        default = null;
+        example = literalExpression "/path/to/static_config.toml";
+        type = nullOr path;
+        description = ''
+          Path to traefik's static configuration to use.
 
-    staticConfigOptions = lib.mkOption {
-      description = ''
-        Static configuration for Traefik.
-      '';
-      type = format.type;
-      default = {
-        entryPoints.http.address = ":80";
+          ::: {.note}
+          Using this option has precedence over {option}`services.traefik.static.settings`
+          :::
+        '';
       };
-      example = {
-        entryPoints.web.address = ":8080";
-        entryPoints.http.address = ":80";
+      settings = mkOption {
+        description = ''
+          Static configuration for Traefik, written in nix
 
-        api = { };
+          ::: {.note}
+          This will be serialized to JSON (which is considered valid YAML) at build, and passed to Traefik as `--configfile`
+          :::
+        '';
+        type = jsonValue;
+        default = {
+          entryPoints.http.address = ":80";
+        };
+        example = {
+          entryPoints = {
+            "web" = {
+              address = ":80";
+              http.redirections.entryPoint = {
+                permanent = true;
+                scheme = "https";
+                to = "websecure";
+              };
+            };
+            "websecure" = {
+              address = ":443";
+              asDefault = true;
+            };
+          };
+        };
       };
     };
 
-    dynamicConfigFile = lib.mkOption {
-      default = null;
-      example = lib.literalExpression "/path/to/dynamic_config.toml";
-      type = with lib.types; nullOr path;
-      description = ''
-        Path to traefik's dynamic configuration to use.
-        (Using that option has precedence over `dynamicConfigOptions`)
-      '';
+    dynamic = {
+      file = mkOption {
+        default = null;
+        example = literalExpression "/path/to/dynamic_config.toml";
+        type = nullOr path;
+        description = ''
+          Path to traefik's dynamic configuration to use.
+
+          ::: {.note}
+          Using this option has precedence over {option}`services.traefik.dynamic.settings`
+          :::
+        '';
+      };
+      dir = mkOption {
+        default = null;
+        example = literalExpression "/etc/traefik/dynamic-config";
+        type = nullOr path;
+        description = ''
+          Path to the directory traefik should watch.
+
+          ::: {.warning}
+          Files in this directory matching the glob `_nixos-*` (reserved for extraFiles) will be deleted as part of
+          systemd-tmpfiles-resetup.service, _**regardless of their origin.**_
+          :::
+        '';
+      };
+
+      settings = mkOption {
+        description = ''
+          Dynamic configuration for Traefik, written in nix.
+
+          ::: {.note}
+          This will be serialized to JSON (which is considered valid YAML) at build, and passed as part of the static file
+          :::
+        '';
+        type = jsonValue;
+        default = { };
+        example = {
+          http.routers."router1" = {
+            rule = "Host(`localhost`)";
+            service = "service1";
+          };
+          http.services."service1".loadBalancer.servers = [ { url = "http://localhost:8080"; } ];
+        };
+      };
     };
 
-    dynamicConfigOptions = lib.mkOption {
-      description = ''
-        Dynamic configuration for Traefik.
-      '';
-      type = format.type;
+    extraFiles = mkOption {
+      type = attrsOf (submodule {
+        options.settings = mkOption {
+          type = jsonValue;
+          description = "Dynamic configuration for Traefik, written in nix.";
+          example = {
+            http.routers."api" = {
+              service = "api@internal";
+              rule = "Host(`localhost`)";
+            };
+          };
+        };
+      });
       default = { };
       example = {
-        http.routers.router1 = {
-          rule = "Host(`localhost`)";
-          service = "service1";
+        "dashboard".settings = {
+          http.routers."api" = {
+            service = "api@internal";
+            rule = "Host(`192.168.122.217`)";
+          };
         };
-
-        http.services.service1.loadBalancer.servers = [ { url = "http://localhost:8080"; } ];
       };
+      description = ''
+        Extra dynamic configuration files to write. These are symlinked in `services.traefik.dynamic.dir` upon activation,
+        allowing configuration to be upated without restarting the primary daemon.
+
+        ::: {.note}
+        Due to [a limitation in Traefik](https://github.com/traefik/traefik/issues/10890); any syntax error in a dynamic configuration will cause the _**entire file provider**_ to be ignored.
+        This may cause interuption in service, which may include access to the traefik dashboard, if enabled and configured to use [traefik-ception](https://doc.traefik.io/traefik/operations/dashboard/#secure-mode).
+        :::
+      '';
     };
 
-    plugins = lib.mkOption {
+    plugins = mkOption {
       default = [ ];
-      type = with lib.types; listOf package;
-      example = lib.literalExpression "[ pkgs.fosrl-badger ]";
+      type = listOf package;
+      example = literalExpression "[ pkgs.fosrl-badger ]";
       description = ''
-        List of plugins to be added to the `localPlugins` attribute in the static configuration. These plugins are usually packaged in Nixpkgs, and are managed by Nix.
+        List of plugins to be added to the `services.traefik.static.settings.localPlugins` attribute in the static configuration. These plugins are usually packaged in Nixpkgs, and are managed by Nix.
       '';
     };
 
-    dataDir = lib.mkOption {
+    dataDir = mkOption {
       default = "/var/lib/traefik";
-      type = lib.types.path;
+      type = path;
       description = ''
-        Location for any persistent data traefik creates, ie. acme
+        Location for any persistent data traefik creates, such as acme certificates
+
+        ::: {.note}
+        If left as the default value this directory will automatically be created
+        before the traefik server starts, otherwise you are responsible for ensuring
+        the directory exists with appropriate ownership and permissions.
+        :::
       '';
     };
 
-    group = lib.mkOption {
+    user = mkOption {
       default = "traefik";
-      type = lib.types.str;
-      example = "docker";
+      type = str;
       description = ''
-        Set the group that traefik runs under.
-        For the docker backend this needs to be set to `docker` instead.
+        User under which traefik runs.
+
+        ::: {.note}
+        If left as the default value this user will automatically be created
+        on system activation, otherwise you are responsible for
+        ensuring the user exists before the traefik service starts.
+        :::
       '';
     };
 
-    package = lib.mkPackageOption pkgs "traefik" { };
+    group = mkOption {
+      default = "traefik";
+      type = str;
+      description = ''
+        Primary group under which traefik runs.
+        For the docker backend, prefer {option}`services.traefik.supplementaryGroups`
+
+        ::: {.note}
+        If left as the default value this group will automatically be created
+        on system activation, otherwise you are responsible for
+        ensuring the group exists before the traefik service starts.
+        :::
+      '';
+    };
+
+    supplementaryGroups = mkOption {
+      default = [ ];
+      type = listOf str;
+      example = [ "docker" ];
+      description = ''
+        Additional groups under which traefik runs.
+        This can be used to give additional permissions, such as required by the `docker` provider.
+
+        ::: {.note}
+        With the `docker` provider, traefik manages connection to containers via the docker socket,
+        which requires membership of the `docker` group for write access
+        :::
+      '';
+    };
 
-    environmentFiles = lib.mkOption {
+    environmentFiles = mkOption {
       default = [ ];
-      type = with lib.types; listOf path;
+      type = listOf path;
       example = [ "/run/secrets/traefik.env" ];
       description = ''
-        Files to load as environment file. Environment variables from this file
-        will be substituted into the static configuration file using envsubst.
+        Files to load as an environment file just before Traefik starts.
+        This can be used to pass secrets such as [DNS challenge API tokens](https://doc.traefik.io/traefik/https/acme/#providers) or [EAB credentials](https://doc.traefik.io/traefik/reference/static-configuration/env/).
+        ```
+        DESEC_TOKEN=
+        TRAEFIK_CERTIFICATESRESOLVERS_<NAME>_ACME_EAB_HMACENCODED=
+        TRAEFIK_CERTIFICATESRESOLVERS_<NAME>_ACME_EAB_KID=
+        ```
+        ::: {.warn}
+        The traefik static configuration methods (env, CLI, and file) are mutually exclusive.
+        Rather than setting secret values with the traefik environment variable syntax,
+        it is recommended to set arbitray environment variables, then reference them with `$VARNAME` in e.g.
+        {option}`services.traefik.static.settings`.
+        :::
       '';
     };
-  };
+    useEnvSubst = mkOption {
+      default = cfg.environmentFiles != [ ];
+      defaultText = "config.services.traefik.environmentFiles != [ ]";
+      type = bool;
+      example = true;
+      description = ''
+        Whether to use `envSubst` in the ExecStartPre phase to augment the generated static config. See {option}`services.traefik.environmentFiles`
 
-  config = lib.mkIf cfg.enable {
-    services.traefik.staticConfigOptions = lib.mkIf (cfg.plugins != [ ]) {
-      experimental.localPlugins = lib.listToAttrs (
-        map (plugin: lib.nameValuePair plugin.plugin { inherit (plugin) moduleName; }) cfg.plugins
-      );
+        ::: {.note}
+        If you use environmentFiles but do not utilise environment variables in the static config, this can safely be disabled to reduce startup time
+        :::
+      '';
     };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.dynamic.file != null -> cfg.dynamic.dir == null;
+        message = "The filename and directory options are mutually exclusive. It is recommended to use directory.";
+      }
+      {
+        assertion = cfg.extraFiles != null -> cfg.dynamic.dir != null;
+        message = "extraFiles requires the dynamic file provider to be set to directory";
+      }
+      {
+        assertion = cfg.group != "docker";
+        message = "Setting the primary group to `docker` will cause files (such as those generated by extraFiles) to be owned by the group `docker`, which may be a security risk. Use `supplementaryGroups` instead.";
+      }
+      {
+        assertion = cfg.static.file != null -> cfg.plugins == [ ];
+        message = "{option}`services.traefik.static.file` and {option}`services.traefik.plugins` are set, but `plugins` is only compatible with {option}`services.traefik.static.settings`";
+      }
+    ];
 
     warnings =
-      lib.optional (!lib.all lib.id (map (plugin: plugin._isTraefikPlugin or false) cfg.plugins))
-        ''
-          Some of the Traefik plugins in 'services.traefik.plugins' may be misconfigured.
-          The following paths are built from derivations that do not have the '_isTraefikPlugin' attribute set to 'true':
-          - ${
-            lib.concatMapStringsSep "\n- " (badPlugin: badPlugin.outPath) (
-              lib.filter (plugin: plugin._isTraefikPlugin or false) cfg.plugins
-            )
-          }
-        '';
+      optional (!lib.all lib.id (map (plugin: plugin._isTraefikPlugin or false) cfg.plugins)) ''
+        Some of the Traefik plugins in 'services.traefik.plugins' may be misconfigured.
+        The following paths are built from derivations that do not have the '_isTraefikPlugin' attribute set to 'true':
+        - ${
+          lib.concatMapStringsSep "\n- " (badPlugin: badPlugin.outPath) (
+            lib.filter (plugin: plugin._isTraefikPlugin or false) cfg.plugins
+          )
+        }
+      ''
+      ++
+        optional (builtins.elem "docker" cfg.supplementaryGroups -> config.virtualisation.docker.enable)
+          ''
+            {option}`services.traefik.supplementaryGroups` contains the `docker` group, but {option}`services.docker` is not enabled.
+          '';
 
+    # https://github.com/quic-go/quic-go/wiki/UDP-Buffer-Sizes
+    boot.kernel.sysctl."net.core.rmem_max" = mkDefault 2500000;
+    boot.kernel.sysctl."net.core.wmem_max" = mkDefault 2500000;
+
+    services.traefik.static.settings = mkMerge [
+      # If a dynamic file or directory has been set, add it as a provider in the static configuration
+      (mkIf (cfg.dynamic.dir != null || cfg.dynamic.file != null) {
+        providers.file = {
+          directory = mkIf (cfg.dynamic.dir != null) cfg.dynamic.dir;
+          filename = mkIf (cfg.dynamic.file != null) cfg.dynamic.file;
+          watch = mkDefault true;
+        };
+      })
+
+      (mkIf (cfg.plugins != [ ]) {
+        experimental.localPlugins = lib.listToAttrs (
+          map (plugin: lib.nameValuePair plugin.plugin { inherit (plugin) moduleName; }) cfg.plugins
+        );
+      })
+    ];
     systemd.services.traefik = {
-      description = "Traefik web server";
+      description = "Traefik reverse proxy";
       wants = [ "network-online.target" ];
       after = [ "network-online.target" ];
       wantedBy = [ "multi-user.target" ];
@@ -154,15 +396,15 @@ in
       serviceConfig = {
         EnvironmentFile = cfg.environmentFiles;
         ExecStartPre =
-          lib.optional (cfg.environmentFiles != [ ]) (
+          optional cfg.useEnvSubst (
             pkgs.writeShellScript "traefik-pre-start-envsubst" ''
               umask 077
-              ${lib.getExe pkgs.envsubst} -i "${staticConfigFile}" > "${finalStaticConfigFile}"
+              ${getExe pkgs.envsubst} -i "${staticFile}" > "${finalStaticFile}"
             ''
           )
-          ++ lib.optional (cfg.plugins != [ ]) (
+          ++ optional (cfg.plugins != [ ]) (
             pkgs.writeShellScript "traefik-pre-start-ln-plugins" ''
-              ${lib.getExe' pkgs.coreutils "ln"} -Tsf ${
+              ${getExe' pkgs.coreutils "ln"} -Tsf ${
                 toString (
                   pkgs.symlinkJoin {
                     name = "traefik-plugins";
@@ -172,10 +414,11 @@ in
               } plugins-local
             ''
           );
-        ExecStart = "${cfg.package}/bin/traefik --configfile=${finalStaticConfigFile}";
+        ExecStart = "${getExe cfg.package} --configfile=${finalStaticFile}";
         Type = "simple";
-        User = "traefik";
+        User = cfg.user;
         Group = cfg.group;
+        SupplementaryGroups = mkIf (cfg.supplementaryGroups != [ ]) cfg.supplementaryGroups;
         Restart = "on-failure";
         AmbientCapabilities = "cap_net_bind_service";
         CapabilityBoundingSet = "cap_net_bind_service";
@@ -186,24 +429,44 @@ in
         PrivateDevices = true;
         ProtectHome = true;
         ProtectSystem = "full";
-        ReadWritePaths = [ cfg.dataDir ];
+        ReadWritePaths = [
+          cfg.dataDir
+        ];
+        ReadOnlyPaths = optional (cfg.dynamic.dir != null) cfg.dynamic.dir;
+
         RuntimeDirectory = "traefik";
         WorkingDirectory = cfg.dataDir;
       };
     };
 
-    users.users.traefik = {
-      group = "traefik";
-      home = cfg.dataDir;
-      createHome = true;
-      isSystemUser = true;
+    systemd.tmpfiles = {
+      rules =
+        optional (cfg.user == "traefik") "d ${cfg.dataDir} 0700 ${cfg.user} ${cfg.group} - -"
+        ++ optional (cfg.dynamic.dir != null) "d ${cfg.dynamic.dir} 0700 ${cfg.user} ${cfg.group} - -"
+        # Clean all old tmpfiles in the dynamic directory
+        ++ optional (cfg.dynamic.dir != null) "r ${cfg.dynamic.dir}/_nixos-* - - - - -"
+        # Only files ending in (yml|yaml|toml) are accepted by traefik, even though JSON is valid yaml
+        ++ optionals (cfg.dynamic.dir != null) (
+          mapAttrsToList (
+            key: value:
+            "L+ ${cfg.dynamic.dir}/_nixos-${key}.yml 0444 - - - ${writeText key (toJSON value.settings)}"
+          ) cfg.extraFiles
+        );
+    };
+    users.users = optionalAttrs (cfg.user == "traefik") {
+      traefik = {
+        inherit (cfg) group;
+        isSystemUser = true;
+      };
+    };
+    users.groups = optionalAttrs (cfg.group == "traefik") {
+      traefik = { };
     };
-
-    users.groups.traefik = { };
   };
 
   meta.maintainers = with lib.maintainers; [
     jackr
     sigmasquadron
+    therealgramdalf
   ];
 }
