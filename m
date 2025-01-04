From: "NotAShelf" <raf@notashelf.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/codeberg-pages: init
Date: Sat, 04 Jan 2025 14:24:46 +0000
Message-ID: <370864.patch.bd4048c7fc56@nixpkgs.nixlore.dev>
In-Reply-To: <370864@nixpkgs.nixlore.dev>
References: <370864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/370864/commits/bd4048c7fc56292cf345d9c306e1f2011c77b45d
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/web-apps/codeberg-pages.nix      | 153 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/codeberg-pages.nix                |  75 +++++++++
 4 files changed, 230 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/codeberg-pages.nix
 create mode 100644 nixos/tests/codeberg-pages.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 902503335169..c1a0498ce48b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1487,6 +1487,7 @@
   ./services/web-apps/c2fmzq-server.nix
   ./services/web-apps/calibre-web.nix
   ./services/web-apps/castopod.nix
+  ./services/web-apps/codeberg-pages.nix
   ./services/web-apps/coder.nix
   ./services/web-apps/changedetection-io.nix
   ./services/web-apps/chatgpt-retrieval-plugin.nix
diff --git a/nixos/modules/services/web-apps/codeberg-pages.nix b/nixos/modules/services/web-apps/codeberg-pages.nix
new file mode 100644
index 000000000000..fc40b1d38976
--- /dev/null
+++ b/nixos/modules/services/web-apps/codeberg-pages.nix
@@ -0,0 +1,153 @@
+{
+  config,
+  pkgs,
+  lib,
+  ...
+}:
+let
+  inherit (lib)
+    mkIf
+    mkOption
+    mkEnableOption
+    mkPackageOption
+    ;
+  inherit (lib) types;
+
+  cfg = config.services.codeberg-pages;
+in
+{
+  meta.maintainers = with lib.maintainers; [
+    NotAShelf
+  ];
+
+  options = {
+    services.codeberg-pages = {
+      enable = mkEnableOption "Codeberg pages server";
+      package = mkPackageOption pkgs "codeberg-pages" { };
+      stateDir = mkOption {
+        type = types.path;
+        default = "/var/lib/codeberg-pages";
+        description = "Directory in which state will be stored.";
+      };
+
+      user = mkOption {
+        type = types.str;
+        default = "codeberg-pages";
+        description = "User account under which Codeberg Pages will run.";
+      };
+
+      group = mkOption {
+        type = types.str;
+        default = "codeberg-pages";
+        description = "Group under under which Codeberg Pages will run.";
+      };
+
+      settings = mkOption {
+        type = with types; submodule { freeformType = attrsOf anything; }; # TODO: pick available types more carefully?
+        default = { };
+        example = {
+          ACME_ACCEPT_TERMS = true;
+          ENABLE_HTTP_SERVER = true;
+
+          GITEA_ROOT = "git.exampledomain.tld";
+        };
+
+        description = ''
+          Configuration values to be passed to the codeberg pages server
+          as environment variables.
+
+          [pages-server documentation]: https://codeberg.org/Codeberg/pages-server#environment-variables
+
+          See [pages-server documentation] for available options.
+
+          For sensitive values, prefer using {option}`services.codberg-pages.environmentFile`.
+
+        '';
+      };
+
+      environmentFile = mkOption {
+        type = with types; nullOr path;
+        default = null;
+        example = "/run/secret/pages-server.env";
+        description = ''
+          An environment file as defined in {manpage}`systemd.exec(5)`.
+
+          Sensitive information, such as {env}`GITEA_API_TOKEN`, may be passed
+          to the service without adding them to the world-readable Nix store.
+        '';
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+    systemd = {
+      tmpfiles.rules = [ "d '${cfg.stateDir}' 0750 ${cfg.user} ${cfg.group} - -" ];
+
+      services.codeberg-pages = {
+        description = "Codeberg Pages Server";
+        after = [ "network.target" ];
+        wantedBy = [ "multi-user.target" ];
+        environment = cfg.settings;
+        serviceConfig = {
+          Type = "simple";
+          User = cfg.user;
+          Group = cfg.group;
+          StateDirectory = cfg.stateDir;
+          WorkingDirectory = cfg.stateDir;
+          ReadWritePaths = [ cfg.stateDir ];
+          ExecStart = "${lib.getExe cfg.package}";
+          EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+          Restart = "on-failure";
+          # Security section directly mimics the one of Forgejo module
+          # Capabilities
+          CapabilityBoundingSet = "";
+          # Security
+          NoNewPrivileges = true;
+          # Sandboxing
+          ProtectSystem = "strict";
+          ProtectHome = true;
+          PrivateTmp = true;
+          PrivateDevices = true;
+          PrivateUsers = true;
+          ProtectHostname = true;
+          ProtectClock = true;
+          ProtectKernelTunables = true;
+          ProtectKernelModules = true;
+          ProtectKernelLogs = true;
+          ProtectControlGroups = true;
+          RestrictAddressFamilies = [
+            "AF_UNIX"
+            "AF_INET"
+            "AF_INET6"
+          ];
+          RestrictNamespaces = true;
+          LockPersonality = true;
+          MemoryDenyWriteExecute = true;
+          RestrictRealtime = true;
+          RestrictSUIDSGID = true;
+          RemoveIPC = true;
+          PrivateMounts = true;
+          # System Call Filtering
+          SystemCallArchitectures = "native";
+          SystemCallFilter = [
+            "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @setuid"
+            "setrlimit"
+          ];
+        };
+      };
+    };
+
+    users.users = mkIf (cfg.user == "codeberg-pages") {
+      codeberg-pages = {
+        home = cfg.stateDir;
+        useDefaultShell = true;
+        group = cfg.group;
+        isSystemUser = true;
+      };
+    };
+
+    users.groups = mkIf (cfg.group == "codeberg-pages") {
+      codeberg-pages = { };
+    };
+  };
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 27124bb953d7..20bc4cc6e78f 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -273,6 +273,7 @@ in {
   cockpit = handleTest ./cockpit.nix {};
   cockroachdb = handleTestOn ["x86_64-linux"] ./cockroachdb.nix {};
   code-server = handleTest ./code-server.nix {};
+  codeberg-pages = runTest ./codeberg-pages.nix {};
   coder = handleTest ./coder.nix {};
   collectd = handleTest ./collectd.nix {};
   commafeed = handleTest ./commafeed.nix {};
diff --git a/nixos/tests/codeberg-pages.nix b/nixos/tests/codeberg-pages.nix
new file mode 100644
index 000000000000..7ae8c29309df
--- /dev/null
+++ b/nixos/tests/codeberg-pages.nix
@@ -0,0 +1,75 @@
+import ./make-test-python.nix (
+  let
+    # Based on tests/forgejo.nix
+    # gpg --faked-system-time='20230301T010000!' --quick-generate-key snakeoil ed25519 sign
+    signingPrivateKeyId = "46623B29FA5C34C2";
+    signingPrivateKey = ''
+      -----BEGIN PGP PRIVATE KEY BLOCK-----
+
+      lIYEY/6jkBYJKwYBBAHaRw8BAQdAx8OA7+Wt62c0q25ncv9hrYKLh/PNkIj6evJ8
+      cZiytLD+BwMCwemO3Ltmkyz/7u0s1qHNMmERsfDnC2W7BNCrQOHa7IaADGS5dMuB
+      PWYUIazwbaq7JNvxL8oRnGaSG5gYg2hAe3eMS4RVNu94mufzJoCOf7QIc25ha2Vv
+      aWyIlAQTFgoAPBYhBOTisLywnHvcasPf2kZiOyn6XDTCBQJj/qOQAhsDBQkFo5qA
+      BAsJCAcEFQoJCAUWAgMBAAIeBQIXgAAKCRBGYjsp+lw0wqLWAQDnVQ9g2kA+YwXw
+      lQjaO43qEWqQdG31U8k9xf8zhBNJAwEA27wCWwTi6/Vm4oJGeouyCa1EJezQ9ZOq
+      yYYjnCJFgwc=
+      =+c3d
+      -----END PGP PRIVATE KEY BLOCK-----
+    '';
+  in
+  { lib, ... }:
+  {
+    name = "codeberg-pages";
+
+    nodes.server = {
+      # The pages server needs to be able to connect to a Gitea/Forgejo instance to start properly
+      # Since we cannot send network requests to services running outside the sandbox, let's start
+      # a simple Forgejo service to satisfy the pages server.
+      services.forgejo = {
+        enable = true;
+
+        settings = {
+          server = {
+            HTTP_PORT = 3000;
+          };
+
+          "repository.signing".SIGNING_KEY = signingPrivateKeyId;
+          repository = {
+            ENABLE_PUSH_CREATE_USER = true;
+            DEFAULT_PUSH_CREATE_PRIVATE = false;
+          };
+
+          service.DISABLE_REGISTRATION = true;
+        };
+      };
+
+      services.codeberg-pages = {
+        enable = true;
+        settings = {
+          NO_DNS_01 = "true";
+          FORGE_ROOT = "http://127.0.0.1:3000";
+          ENABLE_HTTP_SERVER = "true";
+          HTTP_PORT = "5000";
+          PORT = "5001";
+        };
+      };
+
+      services.openssh.enable = true;
+    };
+
+    # Since we are inside
+    testScript = ''
+      server.wait_for_open_port(22)
+      server.wait_for_open_port(3000)
+      server.wait_for_unit("forgejo.service")
+
+      # Check if we can access Forgejo's API, codeberg-pages needs this.
+      server.succeed("curl http://localhost:3000/api/forgejo/v1/version")
+
+      server.wait_for_unit("codeberg-pages.service")
+      server.wait_for_open_port(5000)
+      server.wait_for_open_port(5001)
+      server.succeed("curl --fail https://localhost:5001")
+    '';
+  }
+)
