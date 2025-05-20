From: "Casey Link" <14830+Ramblurr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ocis: support sequential upgrades
Date: Tue, 20 May 2025 17:54:53 +0000
Message-ID: <409138.patch.cd573fb8a524@nixpkgs.nixlore.dev>
In-Reply-To: <409138@nixpkgs.nixlore.dev>
References: <409138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409138/commits/cd573fb8a5249366f0b6788ed41fe978b51ca655
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Preserve the 5.0 default for existing systems and provide every production
upgrade step through 8.1 for new NixOS 26.11 installations.

Remove bhankas from the module maintainers at their request in the PR
discussion.

https://doc.owncloud.com/ocis/next/migration/upgrading-ocis.html
---
 nixos/doc/manual/redirects.json               |  15 ++
 .../manual/release-notes/rl-2611.section.md   |   7 +
 nixos/modules/services/web-apps/ocis.md       | 201 +++++++++-------
 nixos/modules/services/web-apps/ocis.nix      | 193 ++++++++++++----
 nixos/tests/all-tests.nix                     |   2 +-
 nixos/tests/ocis.nix                          | 215 ------------------
 nixos/tests/ocis/basic.nix                    |  80 +++++++
 nixos/tests/ocis/config.yaml                  | 119 ++++++++++
 nixos/tests/ocis/default.nix                  | 192 ++++++++++++++++
 nixos/tests/ocis/environment-only.nix         |  25 ++
 10 files changed, 699 insertions(+), 350 deletions(-)
 delete mode 100644 nixos/tests/ocis.nix
 create mode 100644 nixos/tests/ocis/basic.nix
 create mode 100644 nixos/tests/ocis/config.yaml
 create mode 100644 nixos/tests/ocis/default.nix
 create mode 100644 nixos/tests/ocis/environment-only.nix

diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 488c78510fd3..9d4c85d27399 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -128,6 +128,21 @@
   "module-services-onedrive": [
     "index.html#module-services-onedrive"
   ],
+  "module-services-ocis": [
+    "index.html#module-services-ocis"
+  ],
+  "module-services-ocis-basic-usage": [
+    "index.html#module-services-ocis-basic-usage"
+  ],
+  "module-services-ocis-configuration-via-environment-variables": [
+    "index.html#module-services-ocis-configuration-via-environment-variables"
+  ],
+  "module-services-ocis-maintainer-info": [
+    "index.html#module-services-ocis-maintainer-info"
+  ],
+  "module-services-ocis-upgrading": [
+    "index.html#module-services-ocis-upgrading"
+  ],
   "module-services-rnsd": [
     "index.html#module-services-rnsd"
   ],
diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index b03d72b733dd..a28a366032a7 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -164,6 +164,13 @@
 - `temporal` has been updated to the 1.31 release line. Always consult the [upstream upgrade
   notes](https://docs.temporal.io/self-hosted-guide/upgrade-server) before upgrading between versions.
 
+- [`services.ocis`](#opt-services.ocis.enable) now provides the complete
+  ownCloud Infinite Scale production upgrade path from 5.0.x to 8.1.x, emits
+  the next required package as a warning, and provides the `ocisadm`
+  administration wrapper. Existing systems retain the 5.0.x package default;
+  follow the [oCIS upgrade documentation](#module-services-ocis-upgrading)
+  before selecting each intermediate package.
+
 - The `shell_interact()` function on interactive runs of NixOS VM tests has been deprecated. Use the SSH backdoor instead.
 
 - `darwin.linux-builder-vz` has been added: a variant of `darwin.linux-builder` that runs the builder guest on Apple's Virtualization.framework via the new `vzvm` package, translating `x86_64-linux` builds with Rosetta instead of emulating them. Apple silicon hosts only. As part of this, the `nixos/modules/profiles/nix-builder-vm.nix` profile has been split into the backend-neutral `nixos/modules/profiles/nix-builder.nix` and a QEMU-specific part. Existing imports of `nix-builder-vm.nix` keep working unchanged.
diff --git a/nixos/modules/services/web-apps/ocis.md b/nixos/modules/services/web-apps/ocis.md
index 9414567604b0..04f2c9b4213f 100644
--- a/nixos/modules/services/web-apps/ocis.md
+++ b/nixos/modules/services/web-apps/ocis.md
@@ -1,28 +1,32 @@
 # ownCloud Infinite Scale {#module-services-ocis}
 
-[ownCloud Infinite Scale](https://owncloud.dev/ocis/) (oCIS) is an open-source,
-modern file-sync and sharing platform. It is a ground-up rewrite of the well-known PHP based ownCloud server.
+[ownCloud Infinite Scale](https://owncloud.dev/ocis/) (oCIS) is a modern
+file-sync and sharing platform and a ground-up rewrite of the PHP-based ownCloud server.
 
 The server setup can be automated using
-[services.ocis](#opt-services.ocis.enable). The desktop client is packaged at
+[services.ocis](#opt-services.ocis.enable). The desktop client is packaged as
 `pkgs.owncloud-client`.
 
+For new NixOS installations with `system.stateVersion` set to 26.11 or later,
+the default server package is `ocis_81-bin` (oCIS 8.1.x).
+Older installations retain `ocis_5-bin` until an administrator explicitly
+performs every required upgrade step.
+
 ## Basic usage {#module-services-ocis-basic-usage}
 
-oCIS is a golang application and does not require an HTTP server (such as nginx)
-in front of it, though you may optionally use one if you will.
+oCIS is a Go application and does not require an HTTP server such as nginx in
+front of it, although a reverse proxy can be used.
 
-oCIS is configured using a combination of yaml and environment variables. It is
-recommended to familiarize yourself with upstream's available configuration
-options and deployment instructions:
+oCIS is configured using YAML and environment variables.
+Review upstream's configuration and deployment documentation before deploying it:
 
-* [Getting Started](https://owncloud.dev/ocis/getting-started/)
-* [Configuration](https://owncloud.dev/ocis/config/)
-* [Basic Setup](https://owncloud.dev/ocis/deployment/basic-remote-setup/)
+- [Getting Started](https://owncloud.dev/ocis/getting-started/)
+- [Configuration](https://owncloud.dev/ocis/config/)
+- [Basic Setup](https://owncloud.dev/ocis/deployment/basic-remote-setup/)
 
-A very basic configuration may look like this:
-```
-{ pkgs, ... }:
+A minimal configuration looks like this:
+
+```nix
 {
   services.ocis = {
     enable = true;
@@ -31,83 +35,112 @@ A very basic configuration may look like this:
 }
 ```
 
-This will start the oCIS server and make it available at `https://localhost:9200`
+This starts the oCIS server at `https://localhost:9200`.
 
-However, to make this configuration work, you will need to generate a configuration.
-You can do this with:
+Generate an initial configuration with the same package selected by the NixOS module:
 
 ```console
-$ nix-shell -p ocis_5-bin
-$ mkdir scratch/
-$ cd scratch/
+$ nix-shell -p ocis_81-bin
+$ mkdir scratch
+$ cd scratch
 $ ocis init --config-path . --admin-password "changeme"
 ```
 
-You may need to pass `--insecure true` or provide the `OCIS_INSECURE = true;` to
-[`services.ocis.environment`][mod-envFile], if TLS certificates are generated
-and managed externally (e.g. if you are using oCIS behind reverse proxy).
-
-If you want to manage the config file in your nix configuration, then it is
-encouraged to use a secrets manager like sops-nix or agenix.
-
-Be careful not to write files containing secrets to the globally readable nix
-store.
-
-Please note that current NixOS module for oCIS is configured to run in `fullstack`
-mode, which starts all the services for owncloud on single instance. This will
-start multiple ocis services and listen on multiple other ports.
-
-Current known services and their ports are as below:
-
-| Service            | Group   |  Port |
-|--------------------|---------|-------|
-| gateway            | api     |  9142 |
-| sharing            | api     |  9150 |
-| app-registry       | api     |  9242 |
-| ocdav              | web     | 45023 |
-| auth-machine       | api     |  9166 |
-| storage-system     | api     |  9215 |
-| webdav             | web     |  9115 |
-| webfinger          | web     | 46871 |
-| storage-system     | web     |  9216 |
-| web                | web     |  9100 |
-| eventhistory       | api     | 33177 |
-| ocs                | web     |  9110 |
-| storage-publiclink | api     |  9178 |
-| settings           | web     |  9190 |
-| ocm                | api     |  9282 |
-| settings           | api     |  9191 |
-| ocm                | web     |  9280 |
-| app-provider       | api     |  9164 |
-| storage-users      | api     |  9157 |
-| auth-service       | api     |  9199 |
-| thumbnails         | web     |  9186 |
-| thumbnails         | api     |  9185 |
-| storage-shares     | api     |  9154 |
-| sse                | sse     | 46833 |
-| userlog            | userlog | 45363 |
-| search             | api     |  9220 |
-| proxy              | web     |  9200 |
-| idp                | web     |  9130 |
-| frontend           | web     |  9140 |
-| groups             | api     |  9160 |
-| graph              | graph   |  9120 |
-| users              | api     |  9144 |
-| auth-basic         | api     |  9146 |
-
-## Configuration via environment variables
-
-You can also eschew the config file entirely and pass everything to oCIS via
-environment variables. For this make use of
-[`services.ocis.environment`][mod-env] for non-sensitive
-values, and
-[`services.ocis.environmentFile`][mod-envFile] for
-sensitive values.
-
-Configuration in [`services.ocis.environment`][mod-env] overrides those from
-[`services.ocis.environmentFile`][mod-envFile] and will have highest
-precedence
+You may need to pass `--insecure true` or set `OCIS_INSECURE = "true"` in
+[`services.ocis.environment`][mod-env] when TLS is terminated by a reverse proxy.
+
+If the configuration is managed through Nix, keep secrets outside the globally
+readable Nix store with a secrets manager such as sops-nix or agenix and load
+them through [`services.ocis.environmentFile`][mod-envFile].
+
+The NixOS module runs oCIS in `fullstack` mode, also called single-process mode.
+This starts all ownCloud services in one oCIS process.
+See upstream's [service port documentation](https://doc.owncloud.com/ocis/next/deployment/services/ports-used.html)
+for the internal listeners used by that process.
+
+## Configuration via environment variables {#module-services-ocis-configuration-via-environment-variables}
+
+You can omit the YAML configuration and configure oCIS entirely through
+environment variables.
+Use [`services.ocis.environment`][mod-env] for non-sensitive values and
+[`services.ocis.environmentFile`][mod-envFile] for sensitive values.
+
+Values in [`services.ocis.environment`][mod-env] override values from
+[`services.ocis.environmentFile`][mod-envFile].
+
+## Upgrading {#module-services-ocis-upgrading}
+
+Back up the oCIS configuration, metadata, and user data before every upgrade.
+Read the [upstream migration documentation](https://doc.owncloud.com/ocis/next/migration/upgrading-ocis.html)
+for every transition before changing the package.
+
+Upstream requires administrators to apply every production upgrade step in order.
+Nixpkgs therefore retains one binary package for each required production line:
+
+| Current package | Next package | Upstream transition |
+|---|---|---|
+| `ocis_5-bin` | `ocis_70-bin` | 5.0.x to 7.0.x |
+| `ocis_70-bin` | `ocis_71-bin` | 7.0.x to 7.1.x |
+| `ocis_71-bin` | `ocis_72-bin` | 7.1.x to 7.2.x |
+| `ocis_72-bin` | `ocis_73-bin` | 7.2.x to 7.3.x |
+| `ocis_73-bin` | `ocis_80-bin` | 7.3.x to 8.0.x |
+| `ocis_80-bin` | `ocis_81-bin` | 8.0.x to 8.1.x |
+
+The 6.x releases were rolling releases and are incorporated into the documented
+5.0.x to 7.0.x production transition.
+Do not skip any other row in the table.
+
+For example, an installation still using the pre-26.11 default starts with:
+
+```nix
+{
+  services.ocis.package = pkgs.ocis_5-bin;
+}
+```
+
+After backing up and completing the upstream 5.0.x to 7.0.x preparation, select:
+
+```nix
+{
+  services.ocis.package = pkgs.ocis_70-bin;
+}
+```
 
+Before starting the upgraded service, use `sudo ocisadm init --diff` when the
+upstream instructions ask you to inspect required configuration changes.
+The `ocisadm` wrapper runs the selected oCIS executable with the service's user,
+group, state directory, environment, and environment file.
+When an explicit `services.ocis.configDir` is configured, the wrapper changes
+to that directory before running the command.
+
+Repeat the backup, migration instructions, package change, and validation for
+each remaining row until the desired production release is reached.
+
+`system.stateVersion` only preserves the package default for existing systems.
+Changing it does not perform an oCIS migration and must not be used to skip the
+explicit package sequence.
+
+## Maintainer information {#module-services-ocis-maintainer-info}
+
+Keep a package for every production major and minor release that appears in the
+upstream migration sequence.
+Name a package by removing the dot from the production line, for example
+`ocis_81-bin` for oCIS 8.1.x.
+
+Patch-level updates remain within the corresponding package and should be
+backported to supported stable Nixpkgs branches when appropriate.
+A new production line requires a new package rather than changing an older
+intermediate package to that line.
+
+Only change the module's `system.stateVersion`-gated default while the target
+NixOS release is still under development.
+Existing NixOS releases must retain their original default so that a channel
+update cannot silently skip an oCIS migration.
+
+Do not remove an old package merely because upstream has stopped maintaining it
+if it is still required for a supported upgrade path.
+Mark verified end-of-life or vulnerable releases through package metadata and
+document how administrators can temporarily permit the package while migrating.
 
 [mod-env]: #opt-services.ocis.environment
 [mod-envFile]: #opt-services.ocis.environmentFile
diff --git a/nixos/modules/services/web-apps/ocis.nix b/nixos/modules/services/web-apps/ocis.nix
index 004010abc157..b0e2758554be 100644
--- a/nixos/modules/services/web-apps/ocis.nix
+++ b/nixos/modules/services/web-apps/ocis.nix
@@ -7,9 +7,84 @@
 
 let
   inherit (lib) types;
+  inherit (config.system) stateVersion;
+
   cfg = config.services.ocis;
   defaultUser = "ocis";
   defaultGroup = defaultUser;
+
+  serviceEnvironment = {
+    PROXY_HTTP_ADDR = "${cfg.address}:${toString cfg.port}";
+    OCIS_URL = cfg.url;
+    OCIS_CONFIG_DIR = if cfg.configDir == null then "${cfg.stateDir}/config" else cfg.configDir;
+    OCIS_BASE_DATA_PATH = cfg.stateDir;
+  }
+  // cfg.environment;
+
+  environmentArguments = lib.mapAttrsToList (
+    name: value: "--property=Environment=${name}=${value}"
+  ) serviceEnvironment;
+
+  ocisShim = pkgs.writeShellScript "ocis-shim" ''
+    ${lib.optionalString (cfg.configDir != null) ''
+      if ! cd "$OCIS_CONFIG_DIR"; then
+        echo "Failed to change directory to $OCIS_CONFIG_DIR" >&2
+        exit 1
+      fi
+    ''}
+
+    exec ${lib.getExe cfg.package} "$@"
+  '';
+
+  # This tool is less restricted than the service because administrative
+  # commands may need to update the oCIS configuration.
+  ocisadm = pkgs.writeShellScriptBin "ocisadm" ''
+    exec ${lib.getExe' pkgs.systemd "systemd-run"} \
+      --quiet \
+      --pipe \
+      --pty \
+      --wait \
+      --collect \
+      --service-type=exec \
+      ${lib.escapeShellArgs environmentArguments} \
+      ${
+        lib.optionalString (cfg.environmentFile != null) (
+          lib.escapeShellArg "--property=EnvironmentFile=${toString cfg.environmentFile}"
+        )
+      } \
+      --property=User=${lib.escapeShellArg cfg.user} \
+      --property=Group=${lib.escapeShellArg cfg.group} \
+      --property=MemoryDenyWriteExecute=yes \
+      --property=NoNewPrivileges=yes \
+      --property=PrivateTmp=yes \
+      --property=PrivateDevices=yes \
+      --property=ProtectHome=yes \
+      --property=ProtectControlGroups=yes \
+      --property=ProtectKernelModules=yes \
+      --property=ProtectKernelTunables=yes \
+      --property=ProtectKernelLogs=yes \
+      --property=RestrictNamespaces=yes \
+      --property=RestrictRealtime=yes \
+      --property=RestrictSUIDSGID=yes \
+      --property=LockPersonality=yes \
+      --property=SystemCallArchitectures=native \
+      --working-directory=${lib.escapeShellArg cfg.stateDir} \
+      -- \
+      ${ocisShim} "$@"
+  '';
+
+  upgradePath = {
+    "5.0" = "ocis_70-bin";
+    "7.0" = "ocis_71-bin";
+    "7.1" = "ocis_72-bin";
+    "7.2" = "ocis_73-bin";
+    "7.3" = "ocis_80-bin";
+    "8.0" = "ocis_81-bin";
+  };
+
+  packageVersion = lib.versions.majorMinor (lib.getVersion cfg.package);
+  nextPackage = upgradePath.${packageVersion} or null;
+  currentPackage = cfg.package.pname or (lib.getName cfg.package);
 in
 {
   options = {
@@ -18,8 +93,16 @@ in
 
       package = lib.mkOption {
         type = types.package;
-        description = "Which package to use for the ownCloud Infinite Scale instance.";
-        relatedPackages = [ "ocis_5-bin" ];
+        description = "Package to use for the ownCloud Infinite Scale instance.";
+        relatedPackages = [
+          "ocis_5-bin"
+          "ocis_70-bin"
+          "ocis_71-bin"
+          "ocis_72-bin"
+          "ocis_73-bin"
+          "ocis_80-bin"
+          "ocis_81-bin"
+        ];
       };
 
       configDir = lib.mkOption {
@@ -141,7 +224,23 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    services.ocis.package = lib.mkDefault pkgs.ocis_5-bin;
+    warnings = lib.optional (nextPackage != null) ''
+      The configured ownCloud Infinite Scale package, ${currentPackage}, is not the latest production release.
+
+      oCIS upgrades must follow every production release in order. The next supported
+      step is:
+
+        services.ocis.package = pkgs.${toString nextPackage};
+
+      Back up the instance and follow the upstream migration instructions before
+      changing the package. Do not skip later production releases.
+
+      https://doc.owncloud.com/ocis/next/migration/upgrading-ocis.html
+    '';
+
+    services.ocis.package = lib.mkDefault (
+      if lib.versionOlder stateVersion "26.11" then pkgs.ocis_5-bin else pkgs.ocis_81-bin
+    );
 
     users.users.${defaultUser} = lib.mkIf (cfg.user == defaultUser) {
       group = cfg.group;
@@ -153,55 +252,49 @@ in
 
     users.groups = lib.mkIf (cfg.group == defaultGroup) { ${defaultGroup} = { }; };
 
-    systemd = {
-      services.ocis = {
-        description = "ownCloud Infinite Scale Stack";
-        wantedBy = [ "multi-user.target" ];
-        environment = {
-          PROXY_HTTP_ADDR = "${cfg.address}:${toString cfg.port}";
-          OCIS_URL = cfg.url;
-          OCIS_CONFIG_DIR = if (cfg.configDir == null) then "${cfg.stateDir}/config" else cfg.configDir;
-          OCIS_BASE_DATA_PATH = cfg.stateDir;
-        }
-        // cfg.environment;
-        serviceConfig = {
-          Type = "simple";
-          ExecStart = "${lib.getExe cfg.package} server";
-          WorkingDirectory = cfg.stateDir;
-          User = cfg.user;
-          Group = cfg.group;
-          Restart = "always";
-          EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
-          ReadWritePaths = [ cfg.stateDir ];
-          ReadOnlyPaths = [ cfg.configDir ];
-          MemoryDenyWriteExecute = true;
-          NoNewPrivileges = true;
-          PrivateTmp = true;
-          PrivateDevices = true;
-          ProtectSystem = "strict";
-          ProtectHome = true;
-          ProtectControlGroups = true;
-          ProtectKernelModules = true;
-          ProtectKernelTunables = true;
-          ProtectKernelLogs = true;
-          RestrictAddressFamilies = [
-            "AF_UNIX"
-            "AF_INET"
-            "AF_INET6"
-            "AF_NETLINK"
-          ];
-          RestrictNamespaces = true;
-          RestrictRealtime = true;
-          RestrictSUIDSGID = true;
-          LockPersonality = true;
-          SystemCallArchitectures = "native";
-        };
+    environment.systemPackages = [ ocisadm ];
+
+    systemd.services.ocis = {
+      description = "ownCloud Infinite Scale Stack";
+      wantedBy = [ "multi-user.target" ];
+      environment = serviceEnvironment;
+      serviceConfig = {
+        Type = "simple";
+        ExecStart = "${lib.getExe cfg.package} server";
+        WorkingDirectory = cfg.stateDir;
+        User = cfg.user;
+        Group = cfg.group;
+        Restart = "always";
+        EnvironmentFile = lib.optional (cfg.environmentFile != null) cfg.environmentFile;
+        ReadWritePaths = [ cfg.stateDir ];
+        ReadOnlyPaths = [ cfg.configDir ];
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        PrivateDevices = true;
+        ProtectSystem = "strict";
+        ProtectHome = true;
+        ProtectControlGroups = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectKernelLogs = true;
+        RestrictAddressFamilies = [
+          "AF_UNIX"
+          "AF_INET"
+          "AF_INET6"
+          "AF_NETLINK"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        LockPersonality = true;
+        SystemCallArchitectures = "native";
       };
     };
   };
 
-  meta.maintainers = with lib.maintainers; [
-    bhankas
-    ramblurr
-  ];
+  meta = {
+    maintainers = with lib.maintainers; [ ramblurr ];
+    doc = ./ocis.md;
+  };
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index a5752e5fd0aa..cd89446240d0 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1238,7 +1238,7 @@ in
   nzbhydra2 = runTest ./nzbhydra2.nix;
   obs-studio = runTest ./obs-studio.nix;
   oci-containers = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./oci-containers.nix { };
-  ocis = runTest ./ocis.nix;
+  ocis = recurseIntoAttrs (import ./ocis { inherit evalSystem pkgs runTest; });
   ocsinventory-agent = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./ocsinventory-agent.nix { };
   octoprint = runTest ./octoprint.nix;
   oddjobd = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./oddjobd.nix { };
diff --git a/nixos/tests/ocis.nix b/nixos/tests/ocis.nix
deleted file mode 100644
index 275a13799035..000000000000
--- a/nixos/tests/ocis.nix
+++ /dev/null
@@ -1,215 +0,0 @@
-{ lib, pkgs, ... }:
-
-let
-  # this is a demo user created by IDM_CREATE_DEMO_USERS=true
-  demoUser = "einstein";
-  demoPassword = "relativity";
-
-  adminUser = "admin";
-  adminPassword = "hunter2";
-  testRunner =
-    pkgs.writers.writePython3Bin "test-runner"
-      {
-        libraries = [ pkgs.python3Packages.selenium ];
-        flakeIgnore = [ "E501" ];
-      }
-      ''
-        import sys
-        from selenium.webdriver.common.by import By
-        from selenium.webdriver import Firefox
-        from selenium.webdriver.firefox.options import Options
-        from selenium.webdriver.support.ui import WebDriverWait
-        from selenium.webdriver.support import expected_conditions as EC
-
-        options = Options()
-        options.add_argument('--headless')
-        driver = Firefox(options=options)
-
-        user = sys.argv[1]
-        password = sys.argv[2]
-        driver.implicitly_wait(20)
-        driver.get('https://localhost:9200/login')
-        wait = WebDriverWait(driver, 10)
-        wait.until(EC.title_contains("Sign in"))
-        driver.find_element(By.XPATH, '//*[@id="oc-login-username"]').send_keys(user)
-        driver.find_element(By.XPATH, '//*[@id="oc-login-password"]').send_keys(password)
-        driver.find_element(By.XPATH, '//*[@id="root"]//button').click()
-        wait.until(EC.title_contains("Personal"))
-      '';
-
-  # This was generated with `ocis init --config-path testconfig/ --admin-password "hunter2" --insecure true`.
-  testConfig = ''
-    token_manager:
-      jwt_secret: kaKYgfso*d9GA-yTM.&BTOUEuMz%Ai0H
-    machine_auth_api_key: sGWRG1JZ&qe&pe@N1HKK4#qH*B&@xLnO
-    system_user_api_key: h+m4aHPUtOtUJFKrc5B2=04C=7fDZaT-
-    transfer_secret: 4-R6AfUjQn0P&+h2+$skf0lJqmre$j=x
-    system_user_id: db180e0a-b38a-4edf-a4cd-a3d358248537
-    admin_user_id: ea623f50-742d-4fd0-95bb-c61767b070d4
-    graph:
-      application:
-        id: 11971eab-d560-4b95-a2d4-50726676bbd0
-      events:
-        tls_insecure: true
-      spaces:
-        insecure: true
-      identity:
-        ldap:
-          bind_password: ^F&Vn7@mYGYGuxr$#qm^gGy@FVq=.w=y
-      service_account:
-        service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
-        service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
-    idp:
-      ldap:
-        bind_password: bv53IjS28x.nxth*%aRbE70%4TGNXbLU
-    idm:
-      service_user_passwords:
-        admin_password: hunter2
-        idm_password: ^F&Vn7@mYGYGuxr$#qm^gGy@FVq=.w=y
-        reva_password: z-%@fWipLliR8lD#fl.0teC#9QbhJ^eb
-        idp_password: bv53IjS28x.nxth*%aRbE70%4TGNXbLU
-    proxy:
-      oidc:
-        insecure: true
-      insecure_backends: true
-      service_account:
-        service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
-        service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
-    frontend:
-      app_handler:
-        insecure: true
-      archiver:
-        insecure: true
-      service_account:
-        service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
-        service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
-    auth_basic:
-      auth_providers:
-        ldap:
-          bind_password: z-%@fWipLliR8lD#fl.0teC#9QbhJ^eb
-    auth_bearer:
-      auth_providers:
-        oidc:
-          insecure: true
-    users:
-      drivers:
-        ldap:
-          bind_password: z-%@fWipLliR8lD#fl.0teC#9QbhJ^eb
-    groups:
-      drivers:
-        ldap:
-          bind_password: z-%@fWipLliR8lD#fl.0teC#9QbhJ^eb
-    ocdav:
-      insecure: true
-    ocm:
-      service_account:
-        service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
-        service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
-    thumbnails:
-      thumbnail:
-        transfer_secret: 2%11!zAu*AYE&=d*8dfoZs8jK&5ZMm*%
-        webdav_allow_insecure: true
-        cs3_allow_insecure: true
-    search:
-      events:
-        tls_insecure: true
-      service_account:
-        service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
-        service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
-    audit:
-      events:
-        tls_insecure: true
-    settings:
-      service_account_ids:
-      - df39a290-3f3e-4e39-b67b-8b810ca2abac
-    sharing:
-      events:
-        tls_insecure: true
-    storage_users:
-      events:
-        tls_insecure: true
-      mount_id: ef72cb8b-809c-4592-bfd2-1df603295205
-      service_account:
-        service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
-        service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
-    notifications:
-      notifications:
-        events:
-          tls_insecure: true
-      service_account:
-        service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
-        service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
-    nats:
-      nats:
-        tls_skip_verify_client_cert: true
-    gateway:
-      storage_registry:
-        storage_users_mount_id: ef72cb8b-809c-4592-bfd2-1df603295205
-    userlog:
-      service_account:
-        service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
-        service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
-    auth_service:
-      service_account:
-        service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
-        service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
-    clientlog:
-      service_account:
-        service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
-        service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE'';
-in
-
-{
-  name = "ocis";
-
-  meta.maintainers = with lib.maintainers; [
-    bhankas
-    ramblurr
-  ];
-
-  nodes.machine =
-    { config, ... }:
-    {
-      virtualisation.memorySize = 2048;
-      environment.systemPackages = [
-        pkgs.firefox-unwrapped
-        pkgs.geckodriver
-        testRunner
-      ];
-
-      # if you do this in production, dont put secrets in this file because it will be written to the world readable nix store
-      environment.etc."ocis/ocis.env".text = ''
-        ADMIN_PASSWORD=${adminPassword}
-        IDM_CREATE_DEMO_USERS=true
-      '';
-
-      # if you do this in production, dont put secrets in this file because it will be written to the world readable nix store
-      environment.etc."ocis/config/ocis.yaml".text = testConfig;
-
-      services.ocis = {
-        enable = true;
-        configDir = "/etc/ocis/config";
-        environment = {
-          OCIS_INSECURE = "true";
-        };
-        environmentFile = "/etc/ocis/ocis.env";
-      };
-    };
-
-  testScript = ''
-    start_all()
-    machine.wait_for_unit("ocis.service")
-    machine.wait_for_open_port(9200)
-    # wait for ocis to fully come up
-    machine.sleep(5)
-
-    with subtest("ocis bin works"):
-        machine.succeed("${lib.getExe pkgs.ocis_5-bin} version")
-
-    with subtest("use the web interface to log in with a demo user"):
-        machine.succeed("PYTHONUNBUFFERED=1 systemd-cat -t test-runner test-runner ${demoUser} ${demoPassword}")
-
-    with subtest("use the web interface to log in with the provisioned admin user"):
-        machine.succeed("PYTHONUNBUFFERED=1 systemd-cat -t test-runner test-runner ${adminUser} ${adminPassword}")
-  '';
-}
diff --git a/nixos/tests/ocis/basic.nix b/nixos/tests/ocis/basic.nix
new file mode 100644
index 000000000000..051f1edac19b
--- /dev/null
+++ b/nixos/tests/ocis/basic.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  package,
+  pkgs,
+  ...
+}:
+
+let
+  demoUser = "einstein";
+  demoPassword = "relativity";
+
+  rclone = pkgs.writeShellScript "ocis-rclone" ''
+    set -euo pipefail
+    export PATH="${lib.makeBinPath [ pkgs.rclone ]}:$PATH"
+    export RCLONE_CONFIG_OCIS_TYPE=webdav
+    export RCLONE_CONFIG_OCIS_VENDOR=owncloud
+    export RCLONE_CONFIG_OCIS_URL=https://ocis:9200/remote.php/webdav/
+    export RCLONE_CONFIG_OCIS_USER=${lib.escapeShellArg demoUser}
+    export RCLONE_CONFIG_OCIS_PASS="$(rclone obscure ${lib.escapeShellArg demoPassword})"
+    exec "$@"
+  '';
+
+  uploadSample = pkgs.writeShellScript "ocis-upload-sample" ''
+    set -euo pipefail
+    echo 'hello from ocis' | rclone --no-check-certificate rcat ocis:/test-shared-file
+  '';
+
+  checkSample = pkgs.writeShellScript "ocis-check-sample" ''
+    set -euo pipefail
+    diff <(echo 'hello from ocis') <(rclone --no-check-certificate cat ocis:/test-shared-file)
+  '';
+in
+{
+  meta.maintainers = with lib.maintainers; [ ramblurr ];
+
+  nodes = {
+    client = { };
+
+    ocis = {
+      networking.firewall.allowedTCPPorts = [ 9200 ];
+
+      environment.etc."ocis/ocis.env".text = ''
+        ADMIN_PASSWORD=hunter2
+        IDM_CREATE_DEMO_USERS=true
+      '';
+
+      environment.etc."ocis/config/ocis.yaml".source = ./config.yaml;
+
+      services.ocis = {
+        enable = true;
+        inherit package;
+        configDir = "/etc/ocis/config";
+        environment = {
+          OCIS_INSECURE = "true";
+          OCIS_URL = "https://ocis:9200";
+          PROXY_ENABLE_BASIC_AUTH = "true";
+          PROXY_HTTP_ADDR = "[::]:9200";
+        };
+        environmentFile = "/etc/ocis/ocis.env";
+      };
+    };
+  };
+
+  testScript = ''
+    start_all()
+    ocis.wait_for_unit("multi-user.target")
+    ocis.wait_for_unit("ocis.service")
+    ocis.wait_for_open_port(9200)
+
+    with subtest("selected oCIS package runs"):
+        ocis.succeed("${lib.getExe package} version")
+
+    with subtest("ocisadm uses the service configuration"):
+        ocis.succeed("ocisadm version")
+
+    with subtest("upload and download through WebDAV"):
+        ocis.succeed("${rclone} ${uploadSample}")
+        client.succeed("${rclone} ${checkSample}")
+  '';
+}
diff --git a/nixos/tests/ocis/config.yaml b/nixos/tests/ocis/config.yaml
new file mode 100644
index 000000000000..7c0b4144979b
--- /dev/null
+++ b/nixos/tests/ocis/config.yaml
@@ -0,0 +1,119 @@
+# Generated with `ocis init --config-path testconfig --admin-password hunter2 --insecure true`.
+token_manager:
+  jwt_secret: kaKYgfso*d9GA-yTM.&BTOUEuMz%Ai0H
+machine_auth_api_key: sGWRG1JZ&qe&pe@N1HKK4#qH*B&@xLnO
+system_user_api_key: h+m4aHPUtOtUJFKrc5B2=04C=7fDZaT-
+transfer_secret: 4-R6AfUjQn0P&+h2+$skf0lJqmre$j=x
+system_user_id: db180e0a-b38a-4edf-a4cd-a3d358248537
+admin_user_id: ea623f50-742d-4fd0-95bb-c61767b070d4
+graph:
+  application:
+    id: 11971eab-d560-4b95-a2d4-50726676bbd0
+  events:
+    tls_insecure: true
+  spaces:
+    insecure: true
+  identity:
+    ldap:
+      bind_password: ^F&Vn7@mYGYGuxr$#qm^gGy@FVq=.w=y
+  service_account:
+    service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
+    service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
+idp:
+  ldap:
+    bind_password: bv53IjS28x.nxth*%aRbE70%4TGNXbLU
+idm:
+  service_user_passwords:
+    admin_password: hunter2
+    idm_password: ^F&Vn7@mYGYGuxr$#qm^gGy@FVq=.w=y
+    reva_password: z-%@fWipLliR8lD#fl.0teC#9QbhJ^eb
+    idp_password: bv53IjS28x.nxth*%aRbE70%4TGNXbLU
+proxy:
+  oidc:
+    insecure: true
+  insecure_backends: true
+  service_account:
+    service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
+    service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
+frontend:
+  app_handler:
+    insecure: true
+  archiver:
+    insecure: true
+  service_account:
+    service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
+    service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
+auth_basic:
+  auth_providers:
+    ldap:
+      bind_password: z-%@fWipLliR8lD#fl.0teC#9QbhJ^eb
+auth_bearer:
+  auth_providers:
+    oidc:
+      insecure: true
+users:
+  drivers:
+    ldap:
+      bind_password: z-%@fWipLliR8lD#fl.0teC#9QbhJ^eb
+groups:
+  drivers:
+    ldap:
+      bind_password: z-%@fWipLliR8lD#fl.0teC#9QbhJ^eb
+ocdav:
+  insecure: true
+ocm:
+  service_account:
+    service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
+    service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
+thumbnails:
+  thumbnail:
+    transfer_secret: 2%11!zAu*AYE&=d*8dfoZs8jK&5ZMm*%
+    webdav_allow_insecure: true
+    cs3_allow_insecure: true
+search:
+  events:
+    tls_insecure: true
+  service_account:
+    service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
+    service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
+audit:
+  events:
+    tls_insecure: true
+settings:
+  service_account_ids:
+    - df39a290-3f3e-4e39-b67b-8b810ca2abac
+sharing:
+  events:
+    tls_insecure: true
+storage_users:
+  events:
+    tls_insecure: true
+  mount_id: ef72cb8b-809c-4592-bfd2-1df603295205
+  service_account:
+    service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
+    service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
+notifications:
+  notifications:
+    events:
+      tls_insecure: true
+  service_account:
+    service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
+    service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
+nats:
+  nats:
+    tls_skip_verify_client_cert: true
+gateway:
+  storage_registry:
+    storage_users_mount_id: ef72cb8b-809c-4592-bfd2-1df603295205
+userlog:
+  service_account:
+    service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
+    service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
+auth_service:
+  service_account:
+    service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
+    service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
+clientlog:
+  service_account:
+    service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
+    service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
diff --git a/nixos/tests/ocis/default.nix b/nixos/tests/ocis/default.nix
new file mode 100644
index 000000000000..d8afd784d445
--- /dev/null
+++ b/nixos/tests/ocis/default.nix
@@ -0,0 +1,192 @@
+{
+  evalSystem,
+  pkgs,
+  runTest,
+}:
+
+let
+  inherit (pkgs) lib;
+
+  packageNames = [
+    "ocis_5-bin"
+    "ocis_70-bin"
+    "ocis_71-bin"
+    "ocis_72-bin"
+    "ocis_73-bin"
+    "ocis_80-bin"
+    "ocis_81-bin"
+  ];
+
+  newPackageNames = lib.remove "ocis_5-bin" packageNames;
+
+  supportedSystems = [
+    "aarch64-darwin"
+    "aarch64-linux"
+    "armv7l-linux"
+    "i686-linux"
+    "x86_64-linux"
+  ];
+
+  makeIntegrationTest =
+    packageName:
+    runTest {
+      imports = [ ./basic.nix ];
+      name = "ocis-${packageName}";
+      _module.args.package = pkgs.${packageName};
+    };
+
+  evaluate =
+    {
+      stateVersion,
+      package ? null,
+    }:
+    (evalSystem {
+      system = {
+        inherit stateVersion;
+      };
+      services.ocis = {
+        enable = true;
+        package = lib.mkIf (package != null) package;
+      };
+    }).config;
+
+  ocisWarnings = config: lib.filter (lib.hasInfix "ownCloud Infinite Scale") config.warnings;
+
+  defaultCases = [
+    {
+      stateVersion = "25.11";
+      expected = "ocis_5-bin";
+    }
+    {
+      stateVersion = "26.05";
+      expected = "ocis_5-bin";
+    }
+    {
+      stateVersion = "26.11";
+      expected = "ocis_81-bin";
+    }
+  ];
+
+  warningCases = [
+    {
+      current = "ocis_5-bin";
+      next = "ocis_70-bin";
+    }
+    {
+      current = "ocis_70-bin";
+      next = "ocis_71-bin";
+    }
+    {
+      current = "ocis_71-bin";
+      next = "ocis_72-bin";
+    }
+    {
+      current = "ocis_72-bin";
+      next = "ocis_73-bin";
+    }
+    {
+      current = "ocis_73-bin";
+      next = "ocis_80-bin";
+    }
+    {
+      current = "ocis_80-bin";
+      next = "ocis_81-bin";
+    }
+  ];
+
+  defaultAssertions = map (
+    case:
+    let
+      actual = (evaluate { inherit (case) stateVersion; }).services.ocis.package.pname;
+    in
+    lib.assertMsg (actual == case.expected)
+      "services.ocis.package defaults to ${actual} for stateVersion ${case.stateVersion}, expected ${case.expected}"
+
+  ) defaultCases;
+
+  warningAssertions = map (
+    case:
+    let
+      warnings = ocisWarnings (evaluate {
+        stateVersion = "26.11";
+        package = pkgs.${case.current};
+      });
+      warning = builtins.head warnings;
+      unrelatedPackages = lib.remove case.current (lib.remove case.next packageNames);
+    in
+    lib.assertMsg (
+      builtins.length warnings == 1
+      && lib.hasInfix case.current warning
+      && lib.hasInfix case.next warning
+      && lib.all (packageName: !lib.hasInfix packageName warning) unrelatedPackages
+    ) "services.ocis must warn only that ${case.current} upgrades next to ${case.next}"
+  ) warningCases;
+
+  latestWarnings = ocisWarnings (evaluate {
+    stateVersion = "25.11";
+    package = pkgs.ocis_81-bin;
+  });
+
+  customPackage =
+    pkgs.runCommand "custom-ocis"
+      {
+        version = "unstable-2026-07-23";
+        meta.mainProgram = "ocis";
+      }
+      ''
+        mkdir -p $out/bin
+        touch $out/bin/ocis
+        chmod +x $out/bin/ocis
+      '';
+
+  customWarnings = ocisWarnings (evaluate {
+    stateVersion = "26.11";
+    package = customPackage;
+  });
+
+  platformAssertions = map (
+    packageName:
+    let
+      actual = lib.sort builtins.lessThan pkgs.${packageName}.meta.platforms;
+    in
+    lib.assertMsg (actual == supportedSystems)
+      "${packageName} advertises ${builtins.toJSON actual}, expected ${builtins.toJSON supportedSystems}"
+  ) newPackageNames;
+
+  canonicalUpdateScript = builtins.elemAt pkgs.ocis_70-bin.updateScript 0;
+
+  updateScriptAssertions = map (
+    packageName:
+    let
+      updateScript = pkgs.${packageName}.updateScript;
+    in
+    lib.assertMsg (
+      builtins.isList updateScript
+      && builtins.length updateScript == 2
+      && builtins.elemAt updateScript 0 == canonicalUpdateScript
+      && builtins.elemAt updateScript 1 == packageName
+    ) "${packageName} must invoke the shared updater with its package name"
+  ) newPackageNames;
+
+  moduleAssertions =
+    defaultAssertions
+    ++ warningAssertions
+    ++ platformAssertions
+    ++ updateScriptAssertions
+    ++ [
+      (lib.assertMsg (latestWarnings == [ ]) "ocis_81-bin must not emit an upgrade warning")
+      (lib.assertMsg (
+        customWarnings == [ ]
+      ) "an unknown custom oCIS package must not emit an upgrade warning")
+    ];
+in
+lib.genAttrs packageNames makeIntegrationTest
+// {
+  environment-only = runTest ./environment-only.nix;
+
+  module =
+    assert lib.all lib.id moduleAssertions;
+    pkgs.runCommand "nixos-ocis-module-test" { } ''
+      touch $out
+    '';
+}
diff --git a/nixos/tests/ocis/environment-only.nix b/nixos/tests/ocis/environment-only.nix
new file mode 100644
index 000000000000..0a3afb903ef6
--- /dev/null
+++ b/nixos/tests/ocis/environment-only.nix
@@ -0,0 +1,25 @@
+{ lib, pkgs, ... }:
+
+{
+  name = "ocis-environment-only";
+
+  meta.maintainers = with lib.maintainers; [ ramblurr ];
+
+  nodes.machine = {
+    services.ocis = {
+      enable = true;
+      package = pkgs.ocis_81-bin;
+    };
+
+    # The wrapper must work even when an environment-only deployment does not
+    # start the server or create the default configuration directory.
+    systemd.services.ocis.wantedBy = lib.mkForce [ ];
+  };
+
+  testScript = ''
+    start_all()
+    machine.wait_for_unit("multi-user.target")
+    machine.succeed("test ! -e /var/lib/ocis/config")
+    machine.succeed("ocisadm --help")
+  '';
+}
