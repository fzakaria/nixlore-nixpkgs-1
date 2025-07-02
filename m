From: "Sebastian Kowalak" <skowalak@phoenixcontact-sb.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/wallabag: init
Date: Wed, 02 Jul 2025 14:37:33 +0000
Message-ID: <421809.patch.0340c4f5009b@nixpkgs.nixlore.dev>
In-Reply-To: <421809@nixpkgs.nixlore.dev>
References: <421809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/421809/commits/0340c4f5009bb4c4d0e29710bab8129ef5b07f46
X-GitHub-Login: skowalak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix            |   1 +
 nixos/modules/services/misc/wallabag.nix | 206 +++++++++++++++++++++++
 nixos/tests/all-tests.nix                |   1 +
 nixos/tests/wallabag.nix                 |  30 ++++
 pkgs/by-name/wa/wallabag/package.nix     |  17 +-
 5 files changed, 252 insertions(+), 3 deletions(-)
 create mode 100644 nixos/modules/services/misc/wallabag.nix
 create mode 100644 nixos/tests/wallabag.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 7c0a969f9257..db2dc5a15c96 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -962,6 +962,7 @@
   ./services/misc/tuxclocker.nix
   ./services/misc/tzupdate.nix
   ./services/misc/uhub.nix
+  ./services/misc/wallabag.nix
   ./services/misc/wastebin.nix
   ./services/misc/weechat.nix
   ./services/misc/workout-tracker.nix
diff --git a/nixos/modules/services/misc/wallabag.nix b/nixos/modules/services/misc/wallabag.nix
new file mode 100644
index 000000000000..2edd498a4adf
--- /dev/null
+++ b/nixos/modules/services/misc/wallabag.nix
@@ -0,0 +1,206 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.wallabag;
+in
+{
+  meta.maintainers = with lib.maintainers; [ skowalak ];
+
+  options.services.wallabag = {
+    enable = lib.mkEnableOption "Wallabag";
+
+    package = lib.mkPackageOption pkgs "wallabag" { };
+
+    dataDir = lib.mkOption {
+      type = lib.types.str;
+      default = "/var/lib/wallabag";
+      description = "Default Wallabag data folder.";
+    };
+
+    user = lib.mkOption {
+      type = lib.types.str;
+      default = "wallabag";
+    };
+
+    group = lib.mkOption {
+      type = lib.types.str;
+      default = "wallabag";
+    };
+
+    settings = lib.mkOption {
+      type =
+        with lib.types;
+        attrsOf (oneOf [
+          str
+          int
+          bool
+        ]);
+      default = { };
+      description = ''
+      '';
+    };
+
+    domain = lib.mkOption {
+      type = lib.types.str;
+      default = "wallabag";
+    };
+    nginx = lib.mkOption {
+      type = lib.types.nullOr (
+        lib.types.submodule (import ../web-servers/nginx/vhost-options.nix { inherit config lib; })
+      );
+      default = { };
+      description = ''
+        With this option, you can customize an NGINX virtual host which already
+        has sensible defaults for Kanboard. Set to `{ }` if you do not need any
+        customization for the virtual host. If enabled, then by default, the
+        {option}`serverName` is `''${domain}`. If this is set to null (the
+        default), no NGINX virtual host will be configured.
+      '';
+      example = lib.literalExpression ''
+        {
+          enableACME = true;
+          forceHttps = true;
+        }
+      '';
+    };
+    phpfpm.settings = lib.mkOption {
+      type =
+        with lib.types;
+        attrsOf (oneOf [
+          int
+          str
+          bool
+        ]);
+
+      default = { };
+
+      description = ''
+        Options for kanboard's PHPFPM pool.
+      '';
+    };
+
+  };
+  config = lib.mkIf cfg.enable {
+    users = {
+      users = lib.mkIf (cfg.user == "wallabag") {
+        wallabag = {
+          isSystemUser = true;
+          group = cfg.group;
+          home = cfg.dataDir;
+          createHome = true;
+        };
+      };
+
+      groups = lib.mkIf (cfg.group == "wallabag") {
+        wallabag = { };
+      };
+    };
+
+    services.phpfpm.pools.wallabag = {
+      user = cfg.user;
+      group = cfg.group;
+
+      settings = lib.mkMerge [
+        {
+          # TODO(skowalak): check which flags are needed in a typical wallabag config
+          "pm" = "dynamic";
+          "listen.owner" = "nginx";
+          "catch_workers_output" = true;
+          "pm.max_children" = "32";
+          "pm.start_servers" = "2";
+          "pm.min_spare_servers" = "2";
+          "pm.max_spare_servers" = "4";
+          "pm.max_requests" = "500";
+        }
+        cfg.phpfpm.settings
+      ];
+
+      phpEnv = lib.mkMerge [
+        {
+          DATA_DIR = cfg.dataDir;
+        }
+        (lib.mapAttrs (lib.const toString) cfg.settings)
+      ];
+    };
+
+    services.nginx = lib.mkIf (cfg.nginx != null) {
+      enable = lib.mkDefault true;
+      virtualHosts."${cfg.domain}" = lib.mkMerge [
+        {
+          root = lib.mkForce "${cfg.package}/web";
+          locations."/".extraConfig = ''
+            try_files $uri /app.php$is_args$args;
+          '';
+          locations."/assets".root = lib.mkForce "${cfg.package}/app/web";
+          locations."~ ^/app\\.php(/|$)".extraConfig = ''
+            fastcgi_split_path_info ^(.+\.php)(/.*)$;
+            fastcgi_pass unix:${config.services.phpfpm.pools.wallabag.socket};
+            include ${config.services.nginx.package}/conf/fastcgi.conf;
+            include ${config.services.nginx.package}/conf/fastcgi_params;
+
+            fastcgi_param  SCRIPT_FILENAME  $realpath_root$fastcgi_script_name;
+            fastcgi_param DOCUMENT_ROOT $realpath_root;
+            internal;
+          '';
+          locations."~ \\.php$".extraConfig = ''
+            return 404;
+          '';
+          locations."~ \\.(js|css|ttf|woff2?|png|jpe?g|svg)$".extraConfig = ''
+            add_header Cache-Control "public, max-age=15778463";
+            add_header X-Content-Type-Options nosniff;
+            add_header X-XSS-Protection "1; mode=block";
+            add_header X-Robots-Tag none;
+            add_header X-Download-Options noopen;
+            add_header X-Permitted-Cross-Domain-Policies none;
+            add_header Referrer-Policy no-referrer;
+            access_log off;
+          '';
+        }
+        cfg.nginx
+      ];
+    };
+  };
+
+  # environment.etc."wallabag/parameters.yml" = {
+  #   source = pkgs.writeTextFile {
+  #     name = "wallabag-config";
+  #     text = builtins.toJSON {
+  #       parameters = settings;
+  #     };
+  #   };
+  # };
+
+  # systemd.services.phpfpm-bag.serviceConfig = commonServiceConfig;
+
+  # systemd.services.wallabag-install = {
+  #   description = "Wallabag install service";
+  #   wantedBy = [ "multi-user.target" ];
+  #   before = [ "phpfpm-bag.service" ];
+  #   after = [ "postgresql.service" ];
+  #   path = with pkgs; [
+  #     coreutils
+  #     php
+  #     phpPackages.composer
+  #   ];
+
+  #   serviceConfig = {
+  #     User = "bag";
+  #     Type = "oneshot";
+  #   } // commonServiceConfig;
+
+  #   script = ''
+  #     if [ ! -f "$STATE_DIRECTORY/installed" ]; then
+  #       php ${wallabag}/bin/console --env=prod wallabag:install
+  #       touch "$STATE_DIRECTORY/installed"
+  #     else
+  #       php ${wallabag}/bin/console --env=prod doctrine:migrations:migrate --no-interaction
+  #     fi
+  #     php ${wallabag}/bin/console --env=prod cache:clear
+  #   '';
+  # };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 0b4b244b263b..39c942dba603 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1638,6 +1638,7 @@ in
   waagent = runTest ./waagent.nix;
   wakapi = runTest ./wakapi.nix;
   warpgate = runTest ./warpgate.nix;
+  wallabag = runTest ./wallabag.nix;
   warzone2100 = runTest ./warzone2100.nix;
   wasabibackend = runTest ./wasabibackend.nix;
   wastebin = runTest ./wastebin.nix;
diff --git a/nixos/tests/wallabag.nix b/nixos/tests/wallabag.nix
new file mode 100644
index 000000000000..d9982507a626
--- /dev/null
+++ b/nixos/tests/wallabag.nix
@@ -0,0 +1,30 @@
+{ ... }:
+{
+  name = "wallabag";
+
+  nodes = {
+    # test0 = { pkgs, ... }:
+    #   {
+    #     services.kanboard = {
+    #       enable = true;
+    #     };
+    #   };
+    machine = { pkgs, ... }:
+    {
+      services.wallabag = {
+        enable = true;
+
+        nginx = { };
+      };
+    };
+  };
+  testScript = ''
+    start_all()
+
+    # test0.systemctl("start network-online.target")
+    # test0.wait_for_open_port(8000)
+
+    machine.systemctl("start network-online.target")
+    machine.wait_for_open_port(8000)
+  '';
+}
diff --git a/pkgs/by-name/wa/wallabag/package.nix b/pkgs/by-name/wa/wallabag/package.nix
index 07f4247f9014..a6c7174f75d3 100644
--- a/pkgs/by-name/wa/wallabag/package.nix
+++ b/pkgs/by-name/wa/wallabag/package.nix
@@ -1,7 +1,11 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchurl,
+  nixosTests,
+  nix-update-script,
+  php,
+  ...
 }:
 
 # Point the environment variable $WALLABAG_DATA to a data directory
@@ -18,7 +22,7 @@ let
   pname = "wallabag";
   version = "2.6.14";
 in
-stdenv.mkDerivation {
+stdenvNoCC.mkDerivation {
   inherit pname version;
 
   # Release tarball includes vendored files
@@ -42,6 +46,13 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
+  passthru = {
+    updateScript = nix-update-script { };
+    test = {
+      inherit (nixosTests) wallabag;
+    };
+  };
+
   meta = {
     description = "Self-hostable application for saving web pages";
     longDescription = ''
@@ -53,6 +64,6 @@ stdenv.mkDerivation {
     homepage = "https://wallabag.org";
     changelog = "https://github.com/wallabag/wallabag/releases/tag/${version}";
     maintainers = [ ];
-    platforms = lib.platforms.all;
+    inherit (php.meta) platforms;
   };
 }
