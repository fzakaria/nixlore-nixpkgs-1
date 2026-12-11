From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] nixos/garm: add provision option
Date: Fri, 11 Dec 2026 15:52:11 +0000
Message-ID: <600860.patch.340f7d47a093@nixpkgs.nixlore.dev>
In-Reply-To: <600860@nixpkgs.nixlore.dev>
References: <600860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600860/commits/340f7d47a0935483bb0d6ba3d678ee09b53d8629
X-GitHub-Login: daniellaing
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applies a declared state to GARM with garm-reconcile: the admin user, the
URLs of the controller, credentials, repositories, pools and scale sets.
The test sets GARM up this way instead of with garm-cli.

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 nixos/doc/manual/redirects.json               |   3 +
 .../manual/release-notes/rl-2705.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 .../continuous-integration/garm-provision.nix | 196 ++++++++++++++++++
 .../services/continuous-integration/garm.md   |  74 ++++++-
 nixos/tests/garm-incus.nix                    | 163 ++++++++++-----
 6 files changed, 381 insertions(+), 58 deletions(-)
 create mode 100644 nixos/modules/services/continuous-integration/garm-provision.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 0d3767a0d5c3..de92e9508fc2 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -3083,6 +3083,9 @@
   "module-garm-providers": [
     "index.html#module-garm-providers"
   ],
+  "module-garm-provision": [
+    "index.html#module-garm-provision"
+  ],
   "module-garm-reachability": [
     "index.html#module-garm-reachability"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f5dfe90c7fbb..df09173dfe5d 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -47,3 +47,5 @@
 - `limine-install-ng`, a Rust rewrite of the Limine bootloader installer, is available for testing. It removes Python from the installer closure and can be enabled with {option}`boot.loader.limine.enableNg`. Unlike the Python installer, it fails the installation when `limine bios-install`, `limine enroll-config` or `sbctl` fail instead of ignoring the error. The Python installer is deprecated and is planned to be replaced by `limine-install-ng` in a future release, so please report any issues.
 
 - `services.hister` was renamed to `services.nogon`, existing data at `/var/lib/hister` should continue working till nixos 27.11.
+
+- GARM can be configured declaratively with [services.garm.provision](#opt-services.garm.provision.enable), which applies its admin user, credentials, repositories, pools and scale sets with [garm-reconcile](https://github.com/katexochen/garm-reconcile).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 8640bb985aac..3fb60b2aee5b 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -542,6 +542,7 @@
   ./services/continuous-integration/buildbot/worker.nix
   ./services/continuous-integration/buildkite-agents.nix
   ./services/continuous-integration/forgejo-runner.nix
+  ./services/continuous-integration/garm-provision.nix
   ./services/continuous-integration/garm.nix
   ./services/continuous-integration/gitea-actions-runner.nix
   ./services/continuous-integration/github-runners.nix
diff --git a/nixos/modules/services/continuous-integration/garm-provision.nix b/nixos/modules/services/continuous-integration/garm-provision.nix
new file mode 100644
index 000000000000..6243763c14bd
--- /dev/null
+++ b/nixos/modules/services/continuous-integration/garm-provision.nix
@@ -0,0 +1,196 @@
+{
+  config,
+  lib,
+  pkgs,
+  utils,
+  ...
+}:
+
+let
+  cfg = config.services.garm.provision;
+
+  format = pkgs.formats.json { };
+
+  isSecret = v: lib.isAttrs v && lib.attrNames v == [ "_secret" ];
+
+  # Applies f to the path of every { _secret = "/path"; } in v.
+  mapSecrets =
+    f: v:
+    if isSecret v then
+      f (toString v._secret)
+    else if lib.isAttrs v then
+      lib.mapAttrs (_: mapSecrets f) v
+    else if lib.isList v then
+      map (mapSecrets f) v
+    else
+      v;
+
+  collectSecrets =
+    v:
+    if isSecret v then
+      [ (toString v._secret) ]
+    else if lib.isAttrs v then
+      lib.concatMap collectSecrets (lib.attrValues v)
+    else if lib.isList v then
+      lib.concatMap collectSecrets v
+    else
+      [ ];
+
+  secretPaths = lib.unique (collectSecrets cfg.settings);
+
+  # The hash keeps files of the same name in different directories apart.
+  # The name is only there for whoever reads the unit.
+  credentialName =
+    path:
+    "${
+      lib.substring 0 8 (builtins.hashString "sha256" path)
+    }-${lib.strings.sanitizeDerivationName (baseNameOf path)}";
+
+  # Secrets are passed as systemd credentials, which garm-reconcile finds by
+  # their name. This way the files only need to be readable by root.
+  stateFile = format.generate "garm-state.json" (
+    mapSecrets (path: { _secret = credentialName path; }) cfg.settings
+  );
+
+  checkedStateFile = pkgs.runCommand "garm-state.json" { nativeBuildInputs = [ cfg.package ]; } ''
+    garm-reconcile validate ${stateFile}
+    cp ${stateFile} $out
+  '';
+in
+
+{
+  options.services.garm.provision = {
+    enable = lib.mkEnableOption "declarative configuration of GARM with garm-reconcile";
+
+    package = lib.mkPackageOption pkgs "garm-reconcile" { };
+
+    url = lib.mkOption {
+      type = lib.types.str;
+      default = "http://127.0.0.1:${toString config.services.garm.settings.apiserver.port}";
+      defaultText = lib.literalExpression ''"http://127.0.0.1:''${toString config.services.garm.settings.apiserver.port}"'';
+      description = ''
+        Base URL of the GARM API. The default is the instance that
+        {option}`services.garm.enable` runs on this machine.
+      '';
+    };
+
+    prune = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to delete resources that don't match the configuration. Pools and scale sets are
+        deleted once the jobs on their runners finished.
+      '';
+    };
+
+    drainTimeout = lib.mkOption {
+      type = lib.types.nullOr lib.types.str;
+      default = null;
+      example = "6h";
+      description = ''
+        How long deleting pools and scale sets waits for the jobs on their
+        runners, as a Go duration. The service fails when the time is up and
+        continues when it is started again. By default it waits until the
+        jobs finished.
+      '';
+    };
+
+    settings = lib.mkOption {
+      type = format.type;
+      example = lib.literalExpression ''
+        {
+          admin = {
+            username = "admin";
+            email = "admin@example.com";
+            password._secret = "/run/keys/garm-admin-password";
+          };
+          controller = {
+            metadata_url = "http://10.0.10.1:9997/api/v1/metadata";
+            callback_url = "http://10.0.10.1:9997/api/v1/callbacks";
+            agent_url = "http://10.0.10.1:9997/agent";
+            webhook_url = "http://10.0.10.1:9997/webhooks";
+          };
+          github = {
+            credentials.cred1 = {
+              endpoint = "github.com";
+              pat.oauth2_token._secret = "/run/keys/github-token";
+            };
+            repositories."owner/name" = {
+              credentials_name = "cred1";
+              pools.linux = {
+                provider_name = "incus";
+                image = "images:ubuntu/24.04/cloud";
+                flavor = "default";
+                os_type = "linux";
+                os_arch = "amd64";
+                tags = [ "self-hosted" ];
+                max_runners = 2;
+                enabled = true;
+              };
+            };
+          };
+        }
+      '';
+      description = ''
+        The desired state of GARM: its admin user, the URLs of the controller,
+        and the endpoints, credentials, templates, repositories,
+        organizations and enterprises with their pools and scale sets. See
+        <https://github.com/katexochen/garm-reconcile> for the available
+        settings. The state is checked when the system is built.
+
+        Any string can be given as `{ _secret = "/path/to/file"; }`, and is
+        then read from that file when the state is applied. The files are
+        loaded through systemd credentials, so they only need to be readable
+        by root.
+      '';
+    };
+
+    stateFile = lib.mkOption {
+      type = lib.types.package;
+      readOnly = true;
+      internal = true;
+      default = checkedStateFile;
+      description = "The checked desired state the service applies.";
+    };
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.garm-provision = {
+      description = "Declarative configuration of GARM";
+      wantedBy = [ "multi-user.target" ];
+      requires = lib.optional config.services.garm.enable "garm.service";
+      after = lib.optional config.services.garm.enable "garm.service";
+      serviceConfig = {
+        # The service is started once everything declared is in place.
+        # Deleting the rest waits for running jobs and continues in the
+        # background.
+        Type = "notify";
+        RemainAfterExit = true;
+        ExecStart = utils.escapeSystemdExecArgs (
+          [
+            (lib.getExe cfg.package)
+            "apply"
+            "-url"
+            cfg.url
+          ]
+          ++ lib.optional cfg.prune "-prune"
+          ++ lib.optionals (cfg.drainTimeout != null) [
+            "-drain-timeout"
+            cfg.drainTimeout
+          ]
+          ++ [ "${cfg.stateFile}" ]
+        );
+        LoadCredential = map (
+          path: "${credentialName path}:${lib.replaceStrings [ "%" ] [ "%%" ] path}"
+        ) secretPaths;
+        DynamicUser = true;
+        Restart = "on-failure";
+        RestartSec = "10s";
+        # 3 means garm has another admin user, which a restart can't change.
+        RestartPreventExitStatus = 3;
+      };
+    };
+  };
+
+  meta.maintainers = with lib.maintainers; [ katexochen ];
+}
diff --git a/nixos/modules/services/continuous-integration/garm.md b/nixos/modules/services/continuous-integration/garm.md
index 0b0a068ebaa4..901606204ecc 100644
--- a/nixos/modules/services/continuous-integration/garm.md
+++ b/nixos/modules/services/continuous-integration/garm.md
@@ -6,9 +6,10 @@ pluggable providers, for example [garm-provider-incus](https://github.com/cloudb
 which runs them as Incus containers or virtual machines.
 
 This module configures the GARM daemon. Everything GARM manages (forge
-credentials, repositories and runner pools) lives in its database, and for now
-has to be set up imperatively with `garm-cli` once the service runs, see
-[first steps](https://github.com/cloudbase/garm/blob/main/doc/first-steps.md)
+credentials, repositories and runner pools) lives in its database. It can be
+[declared](#module-garm-provision) as well, or set up imperatively with
+`garm-cli` once the service runs, see [first
+steps](https://github.com/cloudbase/garm/blob/main/doc/first-steps.md)
 upstream.
 
 ## Secrets {#module-garm-secrets}
@@ -118,10 +119,71 @@ GARM serves its API, the runner metadata endpoints and, if enabled with
 port to untrusted networks without putting a reverse proxy in front of it.
 :::
 
-## Initial setup {#module-garm-setup}
+## Declarative configuration {#module-garm-provision}
 
-Once the service runs, initialize the controller and add credentials, an entity
-and a pool as described in the [upstream
+[](#opt-services.garm.provision.enable) applies a desired state to GARM with
+[garm-reconcile](https://github.com/katexochen/garm-reconcile), whose
+documentation describes all settings. The state is checked when the system is
+built and applied by `garm-provision.service` after GARM has started. On a new
+installation this also creates the admin user, so nothing is left to do by
+hand:
+
+```nix
+{
+  services.garm.provision = {
+    enable = true;
+    settings = {
+      admin = {
+        username = "admin";
+        email = "admin@example.com";
+        password._secret = "/var/lib/secrets/garm-admin-password";
+      };
+      # The addresses the runners use, not localhost.
+      controller = {
+        metadata_url = "http://10.0.10.1:9997/api/v1/metadata";
+        callback_url = "http://10.0.10.1:9997/api/v1/callbacks";
+        agent_url = "http://10.0.10.1:9997/agent";
+        webhook_url = "http://10.0.10.1:9997/webhooks";
+      };
+      github = {
+        credentials.cred1 = {
+          endpoint = "github.com";
+          pat.oauth2_token._secret = "/var/lib/secrets/github-token";
+        };
+        repositories."owner/name" = {
+          credentials_name = "cred1";
+          pools.linux = {
+            provider_name = "incus";
+            image = "images:ubuntu/24.04/cloud";
+            flavor = "default";
+            os_type = "linux";
+            os_arch = "amd64";
+            tags = [ "self-hosted" ];
+            max_runners = 2;
+            enabled = true;
+          };
+        };
+      };
+    };
+  };
+}
+```
+
+GARM requires the password of the admin user to pass a strength check. Like for
+the settings of GARM, secrets are given as `{ _secret = "/path/to/file"; }`.
+
+By default, nothing is deleted from GARM.
+With [](#opt-services.garm.provision.prune), everything that is not declared
+is removed. Pools and scale sets are disabled first and deleted once the jobs
+on their runners finished.
+
+`garm-reconcile export` helps to migrate an existing installation.
+
+## Imperative setup {#module-garm-setup}
+
+Without [](#opt-services.garm.provision.enable), initialize the controller once
+the service runs and add credentials, an entity and a pool as described in the
+[upstream
 documentation](https://github.com/cloudbase/garm/blob/main/doc/first-steps.md).
 Pass `garm-cli init` the address the runners use, not `localhost`:
 
diff --git a/nixos/tests/garm-incus.nix b/nixos/tests/garm-incus.nix
index 609dce750f1e..f43a422cbff9 100644
--- a/nixos/tests/garm-incus.nix
+++ b/nixos/tests/garm-incus.nix
@@ -1,5 +1,6 @@
 # End-to-end test of GARM with the external incus provider and a local Gitea
-# as the forge. GARM creates a runner instance from a locally imported NixOS
+# as the forge. GARM is configured declaratively with garm-reconcile. It
+# creates a runner instance from a locally imported NixOS
 # container image, the runner registers with Gitea and executes a workflow.
 # Everything runs offline: instead of fetching the runner release info and
 # binary from gitea.com, a stub serves the gitea-actions-runner package.
@@ -66,6 +67,10 @@ let
 
   # The host as seen from the runner containers.
   hostIP = "10.0.10.1";
+  garmURL = "http://${hostIP}:9997";
+
+  # Must pass the strength check of GARM.
+  adminPassword = "CbIhvLQTXCCfVROvLcJ2B7A85BGWbasV";
 
   # /etc/systemd/system is a symlink into the store, so the stock install script
   # can't drop the runner unit there. Install the unit into /run/systemd/system
@@ -87,7 +92,7 @@ in
   meta.maintainers = with lib.maintainers; [ katexochen ];
 
   nodes.machine =
-    { pkgs, ... }:
+    { config, pkgs, ... }:
     {
       virtualisation = {
         cores = 2;
@@ -210,8 +215,104 @@ in
       };
       systemd.services.garm.serviceConfig.SupplementaryGroups = [ "incus-admin" ];
 
+      services.garm.provision = {
+        enable = true;
+        prune = true;
+        settings = {
+          admin = {
+            username = "admin";
+            email = "admin@example.com";
+            password._secret = "/etc/garm-admin-password";
+          };
+          controller = {
+            metadata_url = "${garmURL}/api/v1/metadata";
+            callback_url = "${garmURL}/api/v1/callbacks";
+            agent_url = "${garmURL}/agent";
+            webhook_url = "${garmURL}/webhooks";
+          };
+          gitea = {
+            endpoints.local = {
+              api_base_url = "http://${hostIP}:3000";
+              base_url = "http://${hostIP}:3000";
+              tools_metadata_url = "http://${hostIP}:8080/releases.json";
+            };
+            credentials.test = {
+              endpoint = "local";
+              pat.oauth2_token._secret = "/run/gitea-token";
+            };
+            templates.nixos = {
+              os_type = "linux";
+              data._secret = "${runnerInstallTemplate}";
+            };
+            repositories."test/test" = {
+              credentials_name = "test";
+              pools.nixos = {
+                provider_name = "incus";
+                image = "nixos";
+                flavor = "default";
+                os_type = "linux";
+                os_arch = "amd64";
+                tags = [ "nixos-test" ];
+                template = "nixos";
+                min_idle_runners = 1;
+                max_runners = 1;
+                enabled = true;
+              };
+            };
+          };
+        };
+      };
+
+      # GARM fetches the runner release feed, ensure the nginx serving is is up first.
+      systemd.services.garm-provision = {
+        wants = [ "nginx.service" ];
+        after = [ "nginx.service" ];
+      };
+      systemd.services.incus-image-import = {
+        requiredBy = [ "garm-provision.service" ];
+        before = [ "garm-provision.service" ];
+        requires = [ "incus-preseed.service" ];
+        after = [ "incus-preseed.service" ];
+        path = [ config.virtualisation.incus.package ];
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+        };
+        script = "incus image import ${incusImageMeta} ${incusImageRoot} --alias nixos";
+      };
+
+      systemd.services.gitea-setup = {
+        requiredBy = [ "garm-provision.service" ];
+        before = [ "garm-provision.service" ];
+        requires = [ "gitea.service" ];
+        after = [ "gitea.service" ];
+        path = [
+          pkgs.curl
+          pkgs.jq
+          config.services.gitea.package
+        ];
+        serviceConfig = {
+          Type = "oneshot";
+          RemainAfterExit = true;
+        };
+        script = ''
+          api() {
+            curl --fail --silent --show-error --retry 30 --retry-connrefused --retry-delay 1 \
+              -H 'Content-Type: application/json' "$@"
+          }
+          ${lib.getExe' pkgs.util-linux "runuser"} -u gitea -- env GITEA_WORK_DIR=/var/lib/gitea \
+            gitea admin user create --username test --password totallysafe --email test@localhost
+          api -X POST http://test:totallysafe@localhost:3000/api/v1/users/test/tokens \
+            -d '{"name": "garm", "scopes": ["all"]}' | jq -r .sha1 > /run/gitea-token
+          api -X POST http://localhost:3000/api/v1/user/repos \
+            -H "Authorization: token $(cat /run/gitea-token)" \
+            -d '{"name": "test", "auto_init": true}'
+        '';
+      };
+
       environment.etc."garm-jwt-secret".text = "uhAVE3d5hiA4f93yPJcVo5xRbvUSbvVUSLGC8tG8WTzxtqtS";
       environment.etc."garm-db-passphrase".text = "6ahIZPHobW5SvKR92a8nrahCLsZvWBnD"; # must be exactly 32 chars
+      environment.etc."garm-admin-password".text = adminPassword;
 
       environment.systemPackages = [
         pkgs.gitea
@@ -234,64 +335,22 @@ in
           - run: echo it works
     """.encode()).decode()
 
-    machine.wait_for_unit("incus-preseed.service")
-    machine.succeed("incus image import ${incusImageMeta} ${incusImageRoot} --alias nixos")
-
-    machine.wait_for_unit("gitea.service")
-    machine.wait_for_open_port(3000)
-    machine.succeed(
-        "su -l gitea -c 'GITEA_WORK_DIR=/var/lib/gitea gitea admin user create"
-        " --username test --password totallysafe --email test@localhost'"
-    )
-    token = machine.succeed(
-        "curl --fail --silent --show-error -X POST http://test:totallysafe@localhost:3000/api/v1/users/test/tokens"
-        " -H 'Content-Type: application/json'"
-        " -d '{\"name\": \"garm\", \"scopes\": [\"all\"]}'"
-        " | jq -r .sha1"
-    ).strip()
-    machine.succeed(
-        "curl --fail --silent --show-error -X POST http://localhost:3000/api/v1/user/repos"
-        f" -H 'Authorization: token {token}'"
-        " -H 'Content-Type: application/json'"
-        " -d '{\"name\": \"test\", \"auto_init\": true}'"
-    )
-
     machine.wait_for_unit("garm.service")
     machine.wait_for_open_port(9997)
 
     webui = machine.succeed("curl -fsS http://127.0.0.1:9997/ui/")
     assert "_app/immutable" in webui, f"expected web UI, got: {webui}"
 
+    # garm-reconcile created the admin user, the endpoint, credentials,
+    # template, repository and pool.
+    machine.wait_for_unit("garm-provision.service")
+    token = machine.succeed("cat /run/gitea-token").strip()
     machine.succeed(
-        "garm-cli init --name garm --url http://${hostIP}:9997"
-        " --username admin --email admin@example.com"
-        " --password CbIhvLQTXCCfVROvLcJ2B7A85BGWbasV"
-    )
-    machine.succeed(
-        "garm-cli gitea endpoint create --name local"
-        " --base-url http://${hostIP}:3000 --api-base-url http://${hostIP}:3000"
-        " --tools-metadata-url http://${hostIP}:8080/releases.json"
-    )
-    machine.succeed(
-        "garm-cli gitea credentials add --name test --endpoint local"
-        f" --auth-type pat --pat-oauth-token {token} --description test"
-    )
-    machine.succeed(
-        "garm-cli template create --name nixos --forge-type gitea --os-type linux"
-        " --path ${runnerInstallTemplate}"
-    )
-    repo_id = machine.succeed(
-        "garm-cli repo add --forge-type gitea --credentials test"
-        " --owner test --name test --random-webhook-secret"
-        " --format json | jq -r .id"
-    ).strip()
-    machine.succeed(
-        f"garm-cli pool add --repo {repo_id} --enabled"
-        " --provider-name incus --image nixos --flavor default"
-        " --runner-install-template nixos"
-        " --min-idle-runners 1 --max-runners 1 --tags nixos-test"
-        " --os-type linux --os-arch amd64"
+        "garm-cli profile add --name garm --url ${garmURL}"
+        " --username admin --password ${adminPassword}"
     )
+    pools = json.loads(machine.succeed("garm-cli pool list --format json"))
+    assert [p["runner_prefix"] for p in pools] == ["nixos"], f"unexpected pools: {pools}"
 
     # The instance boots, downloads the runner from the stub server, registers
     # with Gitea through a GARM-provided registration token and reports back to GARM.
