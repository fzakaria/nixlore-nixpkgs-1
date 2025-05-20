From: "Casey Link" <unnamedrambler@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] nixos/ocis: Add support for different oCIS versions
Date: Tue, 20 May 2025 17:53:35 +0000
Message-ID: <409137.patch.1acbf7a15d20@nixpkgs.nixlore.dev>
In-Reply-To: <409137@nixpkgs.nixlore.dev>
References: <409137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409137/commits/1acbf7a15d2091a492c795748585192a917c78d8
X-GitHub-Login: Ramblurr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add explicit support for different oCIS versions
- testing: add rclone upload/download test
- testing: test the different ocis-bin packages to ensure compat
- testing: use modular testing structure to prepare for future more
           advanced tests
---
 doc/release-notes/rl-2511.section.md          |   3 +-
 .../manual/release-notes/rl-2511.section.md   |   2 +
 nixos/modules/services/web-apps/ocis.md       | 165 +++++++++----
 nixos/modules/services/web-apps/ocis.nix      | 108 ++++++++-
 nixos/tests/all-tests.nix                     |   2 +-
 nixos/tests/ocis.nix                          | 217 ------------------
 nixos/tests/ocis/basic.nix                    | 101 ++++++++
 nixos/tests/ocis/config.yaml                  | 120 ++++++++++
 nixos/tests/ocis/default.nix                  | 151 ++++++++++++
 9 files changed, 598 insertions(+), 271 deletions(-)
 delete mode 100644 nixos/tests/ocis.nix
 create mode 100644 nixos/tests/ocis/basic.nix
 create mode 100644 nixos/tests/ocis/config.yaml
 create mode 100644 nixos/tests/ocis/default.nix

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index ba2d9f256d34..5f2a7480deae 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -15,7 +15,8 @@
 
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
-- Create the first release note entry in this section!
+- [`services.ocis`](#opt-services.ocis.enable) now supports the blessed Owncloud Infinite Scale upgrade path. See the [oCIS section of the NixOS manual](#module-services-ocis) for more information.
+
 
 ## Nixpkgs Library {#sec-nixpkgs-release-25.11-lib}
 
diff --git a/nixos/doc/manual/release-notes/rl-2511.section.md b/nixos/doc/manual/release-notes/rl-2511.section.md
index a396aa591703..9d8cf7a1d9ae 100644
--- a/nixos/doc/manual/release-notes/rl-2511.section.md
+++ b/nixos/doc/manual/release-notes/rl-2511.section.md
@@ -23,3 +23,5 @@
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
 
 - `services.clamsmtp` is unmaintained and was removed from Nixpkgs.
+
+- [`services.ocis`](#opt-services.ocis.enable) now supports the blessed Owncloud Infinite Scale upgrade path. See the [oCIS section of the NixOS manual](#module-services-ocis) for more information.
diff --git a/nixos/modules/services/web-apps/ocis.md b/nixos/modules/services/web-apps/ocis.md
index 9a21ca25f14a..d229528f20b0 100644
--- a/nixos/modules/services/web-apps/ocis.md
+++ b/nixos/modules/services/web-apps/ocis.md
@@ -7,6 +7,8 @@ The server setup can be automated using
 [services.ocis](#opt-services.ocis.enable). The desktop client is packaged at
 `pkgs.owncloud-client`.
 
+The current default version is `ocis_71-bin` (oCIS 7.1.x).
+
 ## Basic usage {#module-services-ocis-basic-usage}
 
 oCIS is a golang application and does not require an HTTP server (such as nginx)
@@ -37,7 +39,7 @@ However to make this configuration work you will need generate a configuration.
 You can do this with:
 
 ```console
-$ nix-shell -p ocis_5-bin
+$ nix-shell -p ocis_71-bin
 $ mkdir scratch/
 $ cd scratch/
 $ ocis init --config-path . --admin-password "changeme"
@@ -53,49 +55,14 @@ encouraged to use a secrets manager like sops-nix or agenix.
 Be careful not to write files containing secrets to the globally readable nix
 store.
 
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
+Please note that current NixOS module for oCIS is configured to run in
+`fullstack` mode (sometimes called single-process mode), which starts all the
+services for owncloud on single instance. This will start multiple ocis
+services and listen on multiple other ports.
+
+Upstream [has a list of services and their ports](https://doc.owncloud.com/ocis/7.1/deployment/services/ports-used.html).
+
+## Configuration via environment variables {#module-services-ocis-configuration-via-environment-variables }
 
 You can also eschew the config file entirely and pass everything to oCIS via
 environment variables. For this make use of
@@ -111,3 +78,113 @@ precedence
 
 [mod-env]: #opt-services.ocis.environment
 [mod-envFile]: #opt-services.ocis.environmentFile
+
+
+## Upgrading {#module-services-ocis-upgrading}
+
+When upgrading oCIS, it's crucial to follow the proper upgrade path to ensure
+data integrity and system stability. Please follow these guidelines:
+
+- **Always back up your data before upgrading**. This includes your oCIS
+   configuration, database, and user files.
+
+- **Upgrade sequentially through each major.minor version**. You cannot skip
+   versions listed in the [upstream upgrade
+   documentation](https://doc.owncloud.com/ocis/next/migration/upgrading-ocis.html).
+   For example, to upgrade from version 3.0.0 to 7.1.0, you must upgrade to
+   4.0.0, then 5.0.0, then 7.0.0, and finally to 7.1.0. Note that you can skip
+   versions not listed in the upgrade documentation (for example, 6.x is not
+   listed, so it can be skipped).
+
+- **Read the upstream documentation for each upgrade step**. Some upgrades
+   require manual intervention due to breaking changes or new configuration
+   requirements, while others don't. Even if an upgrade appears
+   straightforward, you should still follow the step-by-step process.
+
+- **Use the appropriate package for each version**. Maintainers of oCIS in
+   nixpkgs will ensure there exists an `ocis_X-bin` package in sequence for as
+   long as possible.
+
+- **Use the `ocisadm` tool**. The NixOS module provides the `ocisadm` tool,
+  which is a wrapper around the normal `ocis` cli tool, but when executed is
+  ran in the same systemd environment as the ocis service, so it is run as the
+  correct user and has access to the full configuration.
+
+For example to upgrade to version 5.0.x to 7.1.x, you must upgrade to 7.0.x in
+between. This would look like:
+
+```nix
+services.ocis = {
+  enable = true;
+  package = pkgs.ocis_5-bin; # Starting at version 5.0.x
+  # ...other configuration...
+};
+```
+
+Then when ready to upgrade and AFTER performing a backup:
+
+```nix
+services.ocis = {
+  enable = true;
+  package = pkgs.ocis_70-bin; # Upgrade to version 7.0.x
+  # ...other configuration...
+};
+```
+
+Then follow the [specific upgrade
+instructions](https://doc.owncloud.com/ocis/next/migration/upgrading_5.0.x_7.0.0.html#update-config-settings).
+When prompted to run `ocis init --diff` you should run `sudo ocisadm init
+--diff` instead.
+
+Then after ensuring 7.0.x upgrades starts properly:
+
+```nix
+services.ocis = {
+  enable = true;
+  package = pkgs.ocis_71-bin; # Final upgrade to version 7.1.x
+  # ...other configuration...
+};
+```
+
+Before performing any upgrade, thoroughly familiarize yourself with the
+[upstream upgrade
+documentation](https://doc.owncloud.com/ocis/next/migration/upgrading-ocis.html)
+for each specific version transition.
+
+
+## Maintainer information {#module-services-ocis-maintainer-info}
+
+We must provide a clean upgrade path for oCIS. This means that there *must*
+exist a package for every major *and* minor version, since you cannot move more
+than one major+minor version forward in a single upgrade.
+
+Patch-level upgrades are no problem they can be done in-place and should be
+backported to stable branches.
+
+Major and minor releases should be added as a new package in `nixpkgs` named
+like the python package with the major and minor version with the `.` removed
+(i.e., version 7.1.0 is `pkgs.ocis_71-bin`).
+
+To provide simple upgrade paths it's generally useful to backport those as well
+to stable branches. As long as the package-default isn't altered, this won't
+break existing installations.
+
+After that, the version warning in the nixos module should be updated to make
+sure that the [package](#opt-services.ocis.package)-option selects the latest
+version on new installations.
+
+If major-releases are abandoned by upstream, we should first check if those are
+needed in NixOS for a safe upgrade-path before removing those. In those cases
+we should keep the affected packages, but mark them as insecure in an
+expression like this (in `<nixpkgs/pkgs/by-name/oc/ocis_X-bin/package.nix>`):
+
+```nix
+/* ... */
+  meta = with lib; {
+    /* ... */
+    sourceProvenance = [ sourceTypes.binaryNativeCode ];
+    mainProgram = "ocis";
+    knownVulnerabilities = ["oCIS version ${version} is EOL"];
+  };
+/* ... */
+```
diff --git a/nixos/modules/services/web-apps/ocis.nix b/nixos/modules/services/web-apps/ocis.nix
index bc17dabade7f..8248c7227116 100644
--- a/nixos/modules/services/web-apps/ocis.nix
+++ b/nixos/modules/services/web-apps/ocis.nix
@@ -7,9 +7,70 @@
 
 let
   inherit (lib) types;
+  inherit (config.system) stateVersion;
+  inherit (lib.strings) toJSON;
   cfg = config.services.ocis;
   defaultUser = "ocis";
   defaultGroup = defaultUser;
+
+  serviceEnvironment = {
+    PROXY_HTTP_ADDR = "${cfg.address}:${toString cfg.port}";
+    OCIS_URL = cfg.url;
+    OCIS_CONFIG_DIR = if (cfg.configDir == null) then "${cfg.stateDir}/config" else cfg.configDir;
+    OCIS_BASE_DATA_PATH = cfg.stateDir;
+  } // cfg.environment;
+
+  env = lib.concatMapStrings (
+    n:
+    lib.optionalString (
+      serviceEnvironment.${n} != null
+    ) "--property='Environment=${toJSON "${n}=${serviceEnvironment.${n}}"}' "
+  ) (lib.attrNames serviceEnvironment);
+
+  ocisShim = pkgs.writeShellScript "ocis-shim" ''
+    if [ -n "$OCIS_CONFIG_DIR" ]; then
+      cd "$OCIS_CONFIG_DIR"
+      if [ "$?" != "0" ]; then
+        >&2 echo "Warning: Failed to change directory to $OCIS_CONFIG_DIR"
+      fi
+    fi
+
+    exec ${cfg.package}/bin/ocis "$@"
+  '';
+
+  # Note: this tool is not quite as hardened as the
+  #       systemd service because it needs to be able to do things like
+  #       edit the config.
+  ocisadmWrapper = pkgs.writeShellScriptBin "ocisadm" ''
+    exec systemd-run \
+      --quiet \
+      --pipe \
+      --pty \
+      --wait \
+      --collect \
+      --service-type=exec \
+      ${env} \
+      ${lib.optionalString (cfg.environmentFile != null) "--property=EnvironmentFile=${cfg.environmentFile}"} \
+      --property=User="${cfg.user}" \
+      --property=Group="${cfg.group}" \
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
+      --working-directory="${cfg.stateDir}" \
+      -- \
+      ${ocisShim} "$@"
+  '';
 in
 {
   options = {
@@ -19,7 +80,11 @@ in
       package = lib.mkOption {
         type = types.package;
         description = "Which package to use for the ownCloud Infinite Scale instance.";
-        relatedPackages = [ "ocis_5-bin" ];
+        relatedPackages = [
+          "ocis_5-bin"
+          "ocis_70-bin"
+          "ocis_71-bin"
+        ];
       };
 
       configDir = lib.mkOption {
@@ -141,7 +206,35 @@ in
   };
 
   config = lib.mkIf cfg.enable {
-    services.ocis.package = lib.mkDefault pkgs.ocis_5-bin;
+    warnings =
+      let
+        latest = "7.1";
+        versionToPkgSuffix =
+          version: builtins.replaceStrings [ "." ] [ "" ] (lib.versions.majorMinor version);
+        upgradeWarning = majorMinor: nextMajorMinor: nixos: ''
+          A legacy owncloud Infinite Scale install (from before NixOS ${nixos}) may be installed.
+
+          After ocis_${versionToPkgSuffix majorMinor}-bin is installed successfully, you can safely upgrade
+          to ocis_${versionToPkgSuffix nextMajorMinor}-bin. The latest version available is ocis_${versionToPkgSuffix latest}-bin.
+
+          Please note that oCIS doesn't support upgrades across multiple major nor minor production versions
+          (i.e. an upgrade from 5.0.x is possible to 7.0.y, but not 5.0.x to 7.1.y).
+
+          Please study the upstream documentation before attempting an upgrade:
+
+            https://doc.owncloud.com/ocis/next/migration/upgrading-ocis.html
+
+          The package can be upgraded by explicitly declaring the service-option
+          `services.ocis.package`.
+        '';
+      in
+      (lib.optional (lib.versionOlder (lib.versions.majorMinor cfg.package.version) "7.0") (
+        upgradeWarning "7.0" "7.1" "25.11"
+      ));
+
+    services.ocis.package = lib.mkDefault (
+      if lib.versionOlder stateVersion "25.11" then pkgs.ocis_5-bin else pkgs.ocis_71-bin
+    );
 
     users.users.${defaultUser} = lib.mkIf (cfg.user == defaultUser) {
       group = cfg.group;
@@ -153,16 +246,14 @@ in
 
     users.groups = lib.mkIf (cfg.group == defaultGroup) { ${defaultGroup} = { }; };
 
+    environment.systemPackages = [
+      ocisadmWrapper
+    ];
     systemd = {
       services.ocis = {
         description = "ownCloud Infinite Scale Stack";
         wantedBy = [ "multi-user.target" ];
-        environment = {
-          PROXY_HTTP_ADDR = "${cfg.address}:${toString cfg.port}";
-          OCIS_URL = cfg.url;
-          OCIS_CONFIG_DIR = if (cfg.configDir == null) then "${cfg.stateDir}/config" else cfg.configDir;
-          OCIS_BASE_DATA_PATH = cfg.stateDir;
-        } // cfg.environment;
+        environment = serviceEnvironment;
         serviceConfig = {
           Type = "simple";
           ExecStart = "${lib.getExe cfg.package} server";
@@ -204,4 +295,5 @@ in
     danth
     ramblurr
   ];
+  meta.doc = ./ocis.md;
 }
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 03a736fdd7dc..1268bee7e2a2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -964,7 +964,7 @@ in
   nvmetcfg = handleTest ./nvmetcfg.nix { };
   nzbget = handleTest ./nzbget.nix { };
   nzbhydra2 = handleTest ./nzbhydra2.nix { };
-  ocis = handleTest ./ocis.nix { };
+  ocis = handleTest ./ocis {};
   oddjobd = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./oddjobd.nix { };
   obs-studio = runTest ./obs-studio.nix;
   oh-my-zsh = handleTest ./oh-my-zsh.nix { };
diff --git a/nixos/tests/ocis.nix b/nixos/tests/ocis.nix
deleted file mode 100644
index a529b4385663..000000000000
--- a/nixos/tests/ocis.nix
+++ /dev/null
@@ -1,217 +0,0 @@
-import ./make-test-python.nix (
-  { lib, pkgs, ... }:
-
-  let
-    # this is a demo user created by IDM_CREATE_DEMO_USERS=true
-    demoUser = "einstein";
-    demoPassword = "relativity";
-
-    adminUser = "admin";
-    adminPassword = "hunter2";
-    testRunner =
-      pkgs.writers.writePython3Bin "test-runner"
-        {
-          libraries = [ pkgs.python3Packages.selenium ];
-          flakeIgnore = [ "E501" ];
-        }
-        ''
-          import sys
-          from selenium.webdriver.common.by import By
-          from selenium.webdriver import Firefox
-          from selenium.webdriver.firefox.options import Options
-          from selenium.webdriver.support.ui import WebDriverWait
-          from selenium.webdriver.support import expected_conditions as EC
-
-          options = Options()
-          options.add_argument('--headless')
-          driver = Firefox(options=options)
-
-          user = sys.argv[1]
-          password = sys.argv[2]
-          driver.implicitly_wait(20)
-          driver.get('https://localhost:9200/login')
-          wait = WebDriverWait(driver, 10)
-          wait.until(EC.title_contains("Sign in"))
-          driver.find_element(By.XPATH, '//*[@id="oc-login-username"]').send_keys(user)
-          driver.find_element(By.XPATH, '//*[@id="oc-login-password"]').send_keys(password)
-          driver.find_element(By.XPATH, '//*[@id="root"]//button').click()
-          wait.until(EC.title_contains("Personal"))
-        '';
-
-    # This was generated with `ocis init --config-path testconfig/ --admin-password "hunter2" --insecure true`.
-    testConfig = ''
-      token_manager:
-        jwt_secret: kaKYgfso*d9GA-yTM.&BTOUEuMz%Ai0H
-      machine_auth_api_key: sGWRG1JZ&qe&pe@N1HKK4#qH*B&@xLnO
-      system_user_api_key: h+m4aHPUtOtUJFKrc5B2=04C=7fDZaT-
-      transfer_secret: 4-R6AfUjQn0P&+h2+$skf0lJqmre$j=x
-      system_user_id: db180e0a-b38a-4edf-a4cd-a3d358248537
-      admin_user_id: ea623f50-742d-4fd0-95bb-c61767b070d4
-      graph:
-        application:
-          id: 11971eab-d560-4b95-a2d4-50726676bbd0
-        events:
-          tls_insecure: true
-        spaces:
-          insecure: true
-        identity:
-          ldap:
-            bind_password: ^F&Vn7@mYGYGuxr$#qm^gGy@FVq=.w=y
-        service_account:
-          service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
-          service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
-      idp:
-        ldap:
-          bind_password: bv53IjS28x.nxth*%aRbE70%4TGNXbLU
-      idm:
-        service_user_passwords:
-          admin_password: hunter2
-          idm_password: ^F&Vn7@mYGYGuxr$#qm^gGy@FVq=.w=y
-          reva_password: z-%@fWipLliR8lD#fl.0teC#9QbhJ^eb
-          idp_password: bv53IjS28x.nxth*%aRbE70%4TGNXbLU
-      proxy:
-        oidc:
-          insecure: true
-        insecure_backends: true
-        service_account:
-          service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
-          service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
-      frontend:
-        app_handler:
-          insecure: true
-        archiver:
-          insecure: true
-        service_account:
-          service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
-          service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
-      auth_basic:
-        auth_providers:
-          ldap:
-            bind_password: z-%@fWipLliR8lD#fl.0teC#9QbhJ^eb
-      auth_bearer:
-        auth_providers:
-          oidc:
-            insecure: true
-      users:
-        drivers:
-          ldap:
-            bind_password: z-%@fWipLliR8lD#fl.0teC#9QbhJ^eb
-      groups:
-        drivers:
-          ldap:
-            bind_password: z-%@fWipLliR8lD#fl.0teC#9QbhJ^eb
-      ocdav:
-        insecure: true
-      ocm:
-        service_account:
-          service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
-          service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
-      thumbnails:
-        thumbnail:
-          transfer_secret: 2%11!zAu*AYE&=d*8dfoZs8jK&5ZMm*%
-          webdav_allow_insecure: true
-          cs3_allow_insecure: true
-      search:
-        events:
-          tls_insecure: true
-        service_account:
-          service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
-          service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
-      audit:
-        events:
-          tls_insecure: true
-      settings:
-        service_account_ids:
-        - df39a290-3f3e-4e39-b67b-8b810ca2abac
-      sharing:
-        events:
-          tls_insecure: true
-      storage_users:
-        events:
-          tls_insecure: true
-        mount_id: ef72cb8b-809c-4592-bfd2-1df603295205
-        service_account:
-          service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
-          service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
-      notifications:
-        notifications:
-          events:
-            tls_insecure: true
-        service_account:
-          service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
-          service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
-      nats:
-        nats:
-          tls_skip_verify_client_cert: true
-      gateway:
-        storage_registry:
-          storage_users_mount_id: ef72cb8b-809c-4592-bfd2-1df603295205
-      userlog:
-        service_account:
-          service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
-          service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
-      auth_service:
-        service_account:
-          service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
-          service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE
-      clientlog:
-        service_account:
-          service_account_id: df39a290-3f3e-4e39-b67b-8b810ca2abac
-          service_account_secret: .demKypQ$=pGl+yRar!#YaFjLYCr4YwE'';
-  in
-
-  {
-    name = "ocis";
-
-    meta.maintainers = with lib.maintainers; [
-      bhankas
-      ramblurr
-    ];
-
-    nodes.machine =
-      { config, ... }:
-      {
-        virtualisation.memorySize = 2048;
-        environment.systemPackages = [
-          pkgs.firefox-unwrapped
-          pkgs.geckodriver
-          testRunner
-        ];
-
-        # if you do this in production, dont put secrets in this file because it will be written to the world readable nix store
-        environment.etc."ocis/ocis.env".text = ''
-          ADMIN_PASSWORD=${adminPassword}
-          IDM_CREATE_DEMO_USERS=true
-        '';
-
-        # if you do this in production, dont put secrets in this file because it will be written to the world readable nix store
-        environment.etc."ocis/config/ocis.yaml".text = testConfig;
-
-        services.ocis = {
-          enable = true;
-          configDir = "/etc/ocis/config";
-          environment = {
-            OCIS_INSECURE = "true";
-          };
-          environmentFile = "/etc/ocis/ocis.env";
-        };
-      };
-
-    testScript = ''
-      start_all()
-      machine.wait_for_unit("ocis.service")
-      machine.wait_for_open_port(9200)
-      # wait for ocis to fully come up
-      machine.sleep(5)
-
-      with subtest("ocis bin works"):
-          machine.succeed("${lib.getExe pkgs.ocis_5-bin} version")
-
-      with subtest("use the web interface to log in with a demo user"):
-          machine.succeed("PYTHONUNBUFFERED=1 systemd-cat -t test-runner test-runner ${demoUser} ${demoPassword}")
-
-      with subtest("use the web interface to log in with the provisioned admin user"):
-          machine.succeed("PYTHONUNBUFFERED=1 systemd-cat -t test-runner test-runner ${adminUser} ${adminPassword}")
-    '';
-  }
-)
diff --git a/nixos/tests/ocis/basic.nix b/nixos/tests/ocis/basic.nix
new file mode 100644
index 000000000000..9789d1419f9b
--- /dev/null
+++ b/nixos/tests/ocis/basic.nix
@@ -0,0 +1,101 @@
+{
+  name,
+  pkgs,
+  testBase,
+  system,
+  ...
+}:
+
+with import ../../lib/testing-python.nix { inherit system pkgs; };
+runTest (
+  { config, lib, ... }:
+  {
+    inherit name;
+    meta = with lib.maintainers; {
+      maintainers = [
+        bhankas
+        ramblurr
+      ];
+    };
+
+    imports = [ testBase ];
+
+    nodes = {
+      ocis =
+        { pkgs, ... }:
+        let
+
+          testRunner =
+            pkgs.writers.writePython3Bin "test-runner"
+              {
+                libraries = [ pkgs.python3Packages.selenium ];
+                flakeIgnore = [ "E501" ];
+              }
+              ''
+                import sys
+                from selenium.webdriver.common.by import By
+                from selenium.webdriver import Firefox
+                from selenium.webdriver.firefox.options import Options
+                from selenium.webdriver.support.ui import WebDriverWait
+                from selenium.webdriver.support import expected_conditions as EC
+
+                options = Options()
+                options.add_argument('--headless')
+                driver = Firefox(options=options)
+
+                user = sys.argv[1]
+                password = sys.argv[2]
+                driver.implicitly_wait(20)
+                driver.get('https://ocis:9200/login')
+                wait = WebDriverWait(driver, 10)
+                wait.until(EC.title_contains("Sign in"))
+                driver.find_element(By.XPATH, '//*[@id="oc-login-username"]').send_keys(user)
+                driver.find_element(By.XPATH, '//*[@id="oc-login-password"]').send_keys(password)
+                driver.find_element(By.XPATH, '//*[@id="root"]//button').click()
+                wait.until(EC.title_contains("Personal"))
+                print("Test succeeded")
+              '';
+        in
+
+        {
+          virtualisation.memorySize = 2048;
+          environment.systemPackages = [
+            pkgs.firefox-unwrapped
+            pkgs.geckodriver
+            testRunner
+          ];
+          networking.firewall.allowedTCPPorts = [ 9200 ];
+          # if you do this in production, dont put secrets in this file because it will be written to the world readable nix store
+          environment.etc."ocis/ocis.env".text = ''
+            ADMIN_PASSWORD=${config.adminPassword}
+            IDM_CREATE_DEMO_USERS=true
+          '';
+
+          # if you do this in production, dont put secrets in this file because it will be written to the world readable nix store
+          environment.etc."ocis/config/ocis.yaml".text = builtins.readFile ./config.yaml;
+
+          services.ocis = {
+            enable = true;
+            configDir = "/etc/ocis/config";
+            environment = {
+              OCIS_INSECURE = "true";
+              PROXY_ENABLE_BASIC_AUTH = "true";
+              PROXY_HTTP_ADDR = "[::]:9200";
+              OCIS_URL = "https://ocis:9200";
+            };
+            environmentFile = "/etc/ocis/ocis.env";
+          };
+        };
+    };
+    test-helpers.extraTests =
+      { ... }:
+      ''
+        with subtest("use the web interface to log in with a demo user"):
+            ocis.succeed("PYTHONUNBUFFERED=1 systemd-cat -t test-runner test-runner ${config.demoUser} ${config.demoPassword}")
+
+        with subtest("use the web interface to log in with the provisioned admin user"):
+            ocis.succeed("PYTHONUNBUFFERED=1 systemd-cat -t test-runner test-runner ${config.adminUser} ${config.adminPassword}")
+      '';
+
+  }
+)
diff --git a/nixos/tests/ocis/config.yaml b/nixos/tests/ocis/config.yaml
new file mode 100644
index 000000000000..f8ce29e6cfb0
--- /dev/null
+++ b/nixos/tests/ocis/config.yaml
@@ -0,0 +1,120 @@
+---
+# This was generated with `ocis init --config-path testconfig/ --admin-password "hunter2" --insecure true`.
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
+  - df39a290-3f3e-4e39-b67b-8b810ca2abac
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
index 000000000000..0151a3f984ba
--- /dev/null
+++ b/nixos/tests/ocis/default.nix
@@ -0,0 +1,151 @@
+{
+  system ? builtins.currentSystem,
+  config ? { },
+  pkgs ? import ../../.. { inherit system config; },
+}:
+
+let
+  inherit (pkgs.lib)
+    listToAttrs
+    concatMap
+    optionalString
+    nameValuePair
+    mkBefore
+    getExe
+    isFunction
+    removeSuffix
+    mkOption
+    types
+    ;
+
+
+  baseModule =
+    pkg:
+    { config, ... }:
+    {
+      imports = [
+        {
+          options.test-helpers = {
+            rclone = mkOption { type = types.str; };
+            upload-sample = mkOption { type = types.str; };
+            check-sample = mkOption { type = types.str; };
+            init = mkOption {
+              type = types.str;
+              default = "";
+            };
+            extraTests = mkOption {
+              type = types.either types.str (types.functionTo types.str);
+              default = "";
+            };
+          };
+
+          options.adminUser = mkOption { type = types.str; };
+          options.adminPassword = mkOption { type = types.str; };
+          options.demoUser = mkOption { type = types.str; };
+          options.demoPassword = mkOption { type = types.str; };
+        }
+      ];
+
+      # this is a demo user created by IDM_CREATE_DEMO_USERS=true
+      demoUser = "einstein";
+      demoPassword = "relativity";
+      adminUser = "admin";
+      adminPassword = "hunter2";
+
+      test-helpers.rclone = "${pkgs.writeShellScript "rclone" ''
+        set -euo pipefail
+        export PATH="${pkgs.rclone}/bin:$PATH"
+        export RCLONE_CONFIG_OCIS_TYPE=webdav
+        export RCLONE_CONFIG_OCIS_VENDOR=owncloud
+        export RCLONE_CONFIG_OCIS_URL=https://ocis:9200/remote.php/webdav/
+        export RCLONE_CONFIG_OCIS_USER="${config.demoUser}"
+        export RCLONE_CONFIG_OCIS_PASS=$(rclone obscure ${config.demoPassword})
+        export RCLONE_LOG_LEVEL=DEBUG
+        exec "$@"
+      ''}";
+
+      test-helpers.upload-sample = "${pkgs.writeShellScript "rclone-upload" ''
+        set -euo pipefail
+        echo 'hi' | rclone --no-check-certificate rcat ocis:/test-shared-file
+      ''}";
+      test-helpers.check-sample = "${pkgs.writeShellScript "check-sample" ''
+        set -euo pipefail
+        diff <(echo 'hi') <(rclone --no-check-certificate cat ocis:/test-shared-file)
+      ''}";
+
+      nodes = {
+        client = { ... }: { };
+        ocis = { ... }: { };
+      };
+      testScript =
+        args@{ nodes, ... }:
+        let
+          inherit (config) test-helpers;
+        in
+        mkBefore ''
+          ocis.start()
+          client.start()
+          ocis.wait_for_unit("multi-user.target")
+          ocis.wait_for_open_port(9200)
+
+          with subtest("ocis is online"):
+              ocis.wait_until_succeeds("${getExe pkgs.${pkg}} version")
+
+          ${test-helpers.init}
+
+          with subtest("ocisadm works"):
+              print(ocis.succeed("ocisadm version"))
+
+          with subtest("Upload/Download test"):
+              ocis.succeed(
+                  "${test-helpers.rclone} ${test-helpers.upload-sample}"
+              )
+              client.wait_for_unit("multi-user.target")
+              client.succeed(
+                  "${test-helpers.rclone} ${test-helpers.check-sample}"
+              )
+
+          ${
+
+            if isFunction test-helpers.extraTests then test-helpers.extraTests args else test-helpers.extraTests
+          }
+        '';
+    };
+
+  genTests =
+    pkg:
+    let
+      testBase.imports = [
+        (baseModule pkg)
+        {
+          nodes.ocis =
+            { pkgs, ... }:
+            {
+              services.ocis.package = pkgs.${pkg};
+            };
+        }
+      ];
+
+      callOCISTest =
+        path:
+        let
+          name = "${removeSuffix ".nix" (baseNameOf path)}-${pkg}";
+        in
+        nameValuePair name (
+          import path {
+            inherit system pkgs testBase;
+            name = "ocis-${name}";
+          }
+        );
+    in
+    map callOCISTest [
+      ./basic.nix
+    ];
+in
+listToAttrs (
+  concatMap genTests [
+    "ocis_5-bin"
+    "ocis_70-bin"
+    "ocis_71-bin"
+  ]
+)
