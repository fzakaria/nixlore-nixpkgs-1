From: "Payas Relekar" <payas@relekar.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bagage: init at unstable-2024-03-26
Date: Wed, 03 Apr 2024 17:43:55 +0000
Message-ID: <301307.patch.06d3a1530e7c@nixpkgs.nixlore.dev>
In-Reply-To: <301307@nixpkgs.nixlore.dev>
References: <301307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/301307/commits/06d3a1530e7c0cda3f9c20c3dbe49865851c480a
X-GitHub-Login: bhankas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix              |   1 +
 nixos/modules/services/web-apps/bagage.nix | 149 +++++++++++++++++++++
 nixos/tests/all-tests.nix                  |   1 +
 nixos/tests/bagage.nix                     |  33 +++++
 pkgs/by-name/ba/bagage/package.nix         |  35 +++++
 5 files changed, 219 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/bagage.nix
 create mode 100644 nixos/tests/bagage.nix
 create mode 100644 pkgs/by-name/ba/bagage/package.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 178be2ab25c4..0422bf7336c4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1299,6 +1299,7 @@
   ./services/web-apps/atlassian/crowd.nix
   ./services/web-apps/atlassian/jira.nix
   ./services/web-apps/audiobookshelf.nix
+  ./services/web-apps/bagage.nix
   ./services/web-apps/bookstack.nix
   ./services/web-apps/c2fmzq-server.nix
   ./services/web-apps/calibre-web.nix
diff --git a/nixos/modules/services/web-apps/bagage.nix b/nixos/modules/services/web-apps/bagage.nix
new file mode 100644
index 000000000000..94e635869be1
--- /dev/null
+++ b/nixos/modules/services/web-apps/bagage.nix
@@ -0,0 +1,149 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib) types;
+  cfg = config.services.bagage;
+  defaultUser = "bagage";
+  defaultGroup = defaultUser;
+in
+{
+  options = {
+    services.bagage = {
+      enable = lib.mkEnableOption "bagage, a webdav bridge to S3";
+
+      package = lib.mkPackageOption pkgs "bagage" { };
+
+      environmentFile = lib.mkOption {
+        type = types.nullOr types.path;
+        default = null;
+        example = "/run/keys/bagage.env";
+        description = lib.mdDoc ''
+          An environment file as defined in {manpage}`systemd.exec(5)`.
+        '';
+      };
+
+      user = lib.mkOption {
+        type = types.str;
+        default = defaultUser;
+        example = "yourUser";
+        description = lib.mdDoc ''
+          The user to run bagage as.
+          By default, a user named `${defaultUser}` will be created whose home
+          directory is [stateDir](#opt-services.bagage.stateDir).
+        '';
+      };
+
+      group = lib.mkOption {
+        type = types.str;
+        default = defaultGroup;
+        example = "yourGroup";
+        description = lib.mdDoc ''
+          The group to run bagage under.
+          By default, a group named `${defaultGroup}` will be created.
+        '';
+      };
+
+      address = lib.mkOption {
+        type = types.str;
+        default = "127.0.0.1";
+        description = "Web interface address.";
+      };
+
+      port = lib.mkOption {
+        type = types.port;
+        default = 8080;
+        description = "Web interface port.";
+      };
+
+      url = lib.mkOption {
+        type = types.str;
+        default = "https://localhost:8080";
+        example = "https://some-hostname-or-ip:34567";
+        description = "Web interface address.";
+      };
+
+      stateDir = lib.mkOption {
+        default = "/var/lib/bagage";
+        type = types.str;
+        description = "bagage data directory.";
+      };
+
+      environment = lib.mkOption {
+        type = types.attrsOf types.str;
+        default = { };
+        description = lib.mdDoc ''
+          Extra config options.
+        '';
+        example = { };
+      };
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    users.users.${defaultUser} = lib.mkIf (cfg.user == defaultUser) {
+      group = cfg.group;
+      home = cfg.stateDir;
+      isSystemUser = true;
+      createHome = true;
+      description = "bagage daemon user";
+    };
+
+    users.groups = lib.mkIf (cfg.group == defaultGroup) { ${defaultGroup} = { }; };
+
+    systemd = {
+      services.bagage = {
+        description = "bagage";
+        wantedBy = [ "multi-user.target" ];
+        environment = {
+          BAGAGE_HTTP_LISTEN = "0.0.0.0:7947";
+          BAGAGE_WEBDAV_PREFIX = "/webdav";
+          BAGAGE_LDAP_ENDPOINT = "https://ldap.bhankas.org";
+          BAGAGE_LDAP_USER_BASE_DN = "dc=bhankas,dc=org";
+          BAGAGE_LDAP_USERNAME_ATTR = "cn";
+          BAGAGE_S3_ENDPOINT = "garage.deuxfleurs.fr";
+          BAGAGE_S3_SSL = "true";
+          BAGAGE_S3_CACHE = "./s3_cache";
+          BAGAGE_SSH_KEY = "id_rsa";
+        } // cfg.environment;
+        serviceConfig = {
+          Type = "simple";
+          ExecStart = "${lib.getExe cfg.package} server";
+          WorkingDirectory = cfg.stateDir;
+          User = cfg.user;
+          Group = cfg.group;
+          Restart = "always";
+          EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+          ReadWritePaths = [ cfg.stateDir ];
+          MemoryDenyWriteExecute = true;
+          NoNewPrivileges = true;
+          PrivateTmp = true;
+          PrivateDevices = true;
+          ProtectSystem = "strict";
+          ProtectHome = true;
+          ProtectControlGroups = true;
+          ProtectKernelModules = true;
+          ProtectKernelTunables = true;
+          ProtectKernelLogs = true;
+          RestrictAddressFamilies = [
+            "AF_UNIX"
+            "AF_INET"
+            "AF_INET6"
+            "AF_NETLINK"
+          ];
+          RestrictNamespaces = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          LockPersonality = true;
+          SystemCallArchitectures = "native";
+        };
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ bhankas ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index cc8f5959f006..5b6e370743a5 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -140,6 +140,7 @@ in {
   avahi-with-resolved = handleTest ./avahi.nix { networkd = true; };
   ayatana-indicators = handleTest ./ayatana-indicators.nix {};
   babeld = handleTest ./babeld.nix {};
+  bagage = handleTest ./bagage.nix {};
   bazarr = handleTest ./bazarr.nix {};
   bcachefs = handleTestOn ["x86_64-linux" "aarch64-linux"] ./bcachefs.nix {};
   beanstalkd = handleTest ./beanstalkd.nix {};
diff --git a/nixos/tests/bagage.nix b/nixos/tests/bagage.nix
new file mode 100644
index 000000000000..cb5a324e53fb
--- /dev/null
+++ b/nixos/tests/bagage.nix
@@ -0,0 +1,33 @@
+import ./make-test-python.nix (
+  { lib, pkgs, ... }:
+  {
+    name = "bagage";
+
+    meta.maintainers = with lib.maintainers; [ bhankas ];
+
+    nodes.machine =
+      { config, ... }:
+      {
+        virtualisation.memorySize = 2048;
+
+        # if you do this in production, dont put secrets in this file because it will be written to the world readable nix store
+        # environment.etc."ocis/ocis.env".text = '''';
+
+        services.bagage = {
+          enable = true;
+          environment = { };
+        };
+      };
+
+    testScript = ''
+      start_all()
+      machine.wait_for_unit("bagage.service")
+      machine.wait_for_open_port(7947)
+      # wait for bagage to fully come up
+      machine.sleep(5)
+
+      with subtest("garage works"):
+          machine.succeed("${lib.getExe pkgs.garage} version")
+    '';
+  }
+)
diff --git a/pkgs/by-name/ba/bagage/package.nix b/pkgs/by-name/ba/bagage/package.nix
new file mode 100644
index 000000000000..ece7e87ed80a
--- /dev/null
+++ b/pkgs/by-name/ba/bagage/package.nix
@@ -0,0 +1,35 @@
+{
+  buildGoModule,
+  lib,
+  fetchFromGitea,
+}:
+
+buildGoModule {
+  pname = "bagage";
+  version = "unstable-2024-03-26";
+
+  src = fetchFromGitea {
+    domain = "git.deuxfleurs.fr";
+    owner = "Deuxfleurs";
+    repo = "bagage";
+    rev = "75b27becf26516a65549a00378155437e4acce4e";
+    hash = "sha256-SfCxMqIfNzjV7qqWe3tBzD/1Yz0EGIJg1/J1yk/bT80=";
+  };
+
+  vendorHash = "sha256-imy3MHj8BI8jxuLBzsaSxkAPtsAuh9/L1uVGWtRN8lk=";
+
+  subPackages = [ "." ];
+
+  meta = {
+    description = ''
+      Bagage is the bridge between our users and garage, it enables them to synchronize files that matter for them from their computer to garage through WebDAV.
+
+      Bagage will be a service to access your documents everywhere. Currently, it is only a WebDAV to S3 proxy. Later, it may propose a web interface and support synchronization with the Nextcloud client.
+    '';
+    homepage = "https://git.deuxfleurs.fr/Deuxfleurs/bagage";
+    changelog = "https://git.deuxfleurs.fr/Deuxfleurs/bagage/commits/branch/main";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ bhankas ];
+    mainProgram = "bagage";
+  };
+}
