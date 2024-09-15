From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/linkding: init
Date: Sun, 15 Sep 2024 03:00:17 +0000
Message-ID: <341963.patch.ab7e027b6ef1@nixpkgs.nixlore.dev>
In-Reply-To: <341963@nixpkgs.nixlore.dev>
References: <341963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341963/commits/ab7e027b6ef1dab742fc482289c255af89b2e588
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closes #341665.

Includes all relevant options
<https://linkding.link/options/#list-of-options>, leaving any options
with a `null`/`[]` default unset if not explicitly set to something
else.

Flips the semantics of some options to avoid double negatives in the
configuration.

Co-Authored-By: Pol Dellaiera <pol.dellaiera@protonmail.com>
---
 .../manual/release-notes/rl-2505.section.md   |   2 +
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/web-apps/linkding.nix  | 270 ++++++++++++++++++
 nixos/tests/all-tests.nix                     |   1 +
 nixos/tests/web-apps/linkding/default.nix     |   5 +
 nixos/tests/web-apps/linkding/defaults.nix    |  20 ++
 nixos/tests/web-apps/linkding/overrides.nix   |  34 +++
 7 files changed, 333 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/linkding.nix
 create mode 100644 nixos/tests/web-apps/linkding/default.nix
 create mode 100644 nixos/tests/web-apps/linkding/defaults.nix
 create mode 100644 nixos/tests/web-apps/linkding/overrides.nix

diff --git a/nixos/doc/manual/release-notes/rl-2505.section.md b/nixos/doc/manual/release-notes/rl-2505.section.md
index 4ef84b41b94b..497a55415a5a 100644
--- a/nixos/doc/manual/release-notes/rl-2505.section.md
+++ b/nixos/doc/manual/release-notes/rl-2505.section.md
@@ -72,6 +72,8 @@ Alongside many enhancements to NixOS modules and general system improvements, th
 
 - [ytdl-sub](https://github.com/jmbannon/ytdl-sub), a tool that downloads media via yt-dlp and prepares it for your favorite media player, including Kodi, Jellyfin, Plex, Emby, and modern music players. Available as [services.ytdl-sub](#opt-services.ytdl-sub.instances).
 
+- [linkding](https://linkding.link/), self-hosted bookmark manager. Available as [services.linkding](options.html#opt-services.linkding).
+
 - [MaryTTS](https://github.com/marytts/marytts), an open-source, multilingual text-to-speech synthesis system written in pure Java. Available as [services.marytts](#opt-services.marytts.enable).
 
 - [Continuwuity](https://continuwuity.org/), a federated chat server implementing the Matrix protocol, forked from Conduwuit. Available as [services.matrix-continuwuity](#opt-services.matrix-continuwuity.enable).
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 92899fd6115f..bb62bec94ee4 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1613,6 +1613,7 @@
   ./services/web-apps/lemmy.nix
   ./services/web-apps/libretranslate.nix
   ./services/web-apps/limesurvey.nix
+  ./services/web-apps/linkding.nix
   ./services/web-apps/mainsail.nix
   ./services/web-apps/mastodon.nix
   ./services/web-apps/matomo.nix
diff --git a/nixos/modules/services/web-apps/linkding.nix b/nixos/modules/services/web-apps/linkding.nix
new file mode 100644
index 000000000000..7a57f97f821e
--- /dev/null
+++ b/nixos/modules/services/web-apps/linkding.nix
@@ -0,0 +1,270 @@
+{
+  config,
+  lib,
+  options,
+  pkgs,
+  ...
+}:
+{
+  options.services.linkding = {
+    dataDir = lib.mkOption {
+      type = lib.types.str;
+      default = "/etc/linkding/data";
+      description = "The directory where linkding stores its data files.";
+    };
+
+    enable = lib.mkEnableOption "linkding service";
+
+    package = lib.mkPackageOption pkgs "linkding" { };
+
+    # Service configuration, in order of https://linkding.link/options/#list-of-options
+    enableBackgroundTasks = lib.mkOption {
+      default = true;
+      description = ''
+        Enable background tasks, such as creating snapshots for bookmarks on the the [Internet Archive Wayback Machine](https://archive.org/web/)
+        (`LD_DISABLE_BACKGROUND_TASKS` environment variable)[https://linkding.link/options/#ld_disable_background_tasks].
+      '';
+      type = lib.types.bool;
+    };
+
+    enableUrlValidation = lib.mkOption {
+      default = true;
+      description = ''
+        Enable URL validation for bookmarks
+        (`LD_DISABLE_URL_VALIDATION` environment variable)[https://linkding.link/options/#ld_disable_url_validation].
+      '';
+      type = lib.types.bool;
+    };
+
+    requestTimeoutSeconds = lib.mkOption {
+      default = 60;
+      description = ''
+        Request timeout in the uwsgi application server
+        (`LD_REQUEST_TIMEOUT` environment variable)[https://linkding.link/options/#ld_request_timeout].
+      '';
+      type = lib.types.ints.unsigned;
+    };
+
+    host = lib.mkOption {
+      default = "::1";
+      description = ''
+        Address for socket to bind to
+        (`LD_SERVER_HOST` environment variable)[https://linkding.link/options/#ld_server_host].
+      '';
+      type = lib.types.str;
+    };
+
+    port = lib.mkOption {
+      default = 9090;
+      description = ''
+        Port number
+        (`LD_SERVER_PORT` environment variable)[https://linkding.link/options/#ld_server_port].
+      '';
+      type = lib.types.port;
+    };
+
+    contextPath = lib.mkOption {
+      default = null;
+      description = ''
+        Context path of the website
+        (`LD_CONTEXT_PATH` environment variable)[https://linkding.link/options/#ld_context_path].
+      '';
+      type = lib.types.nullOr lib.types.str;
+    };
+
+    enableAuthProxy = lib.mkOption {
+      default = false;
+      description = ''
+        Enable support for authentication proxy
+        (`LD_ENABLE_AUTH_PROXY` environment variable)[https://linkding.link/options/#ld_enable_auth_proxy].
+      '';
+      type = lib.types.bool;
+    };
+
+    enableOidc = lib.mkOption {
+      default = false;
+      description = ''
+        Enable support for OpenID Connect (OIDC) authentication
+        (`LD_ENABLE_OIDC` environment variable)[https://linkding.link/options/#ld_enable_oidc].
+      '';
+      type = lib.types.bool;
+    };
+
+    csrfTrustedOrigins = lib.mkOption {
+      default = [ ];
+      description = ''
+        List of trusted origins to allow for POST requests
+        (`LD_CSRF_TRUSTED_ORIGINS` environment variable)[https://linkding.link/options/#ld_csrf_trusted_origins].
+      '';
+      type = lib.types.listOf lib.types.str;
+    };
+
+    logXForwardedFor = lib.mkOption {
+      default = false;
+      description = ''
+        Set uWSGI [log-x-forwarded-for](https://uwsgi-docs.readthedocs.io/en/latest/Options.html?#log-x-forwarded-for) parameter
+        (`LD_LOG_X_FORWARDED_FOR` environment variable)[https://linkding.link/options/#ld_log_x_forwarded_for].
+      '';
+      type = lib.types.bool;
+    };
+
+    databaseEngine = lib.mkOption {
+      default = "sqlite";
+      description = ''
+        Database engine used by linkding to store data
+        (`LD_DB_ENGINE` environment variable)[https://linkding.link/options/#ld_db_engine].
+      '';
+      type = lib.types.enum [
+        "postgres"
+        "sqlite"
+      ];
+    };
+
+    databaseName = lib.mkOption {
+      default = "linkding";
+      description = ''
+        Database name
+        (`LD_DB_DATABASE` environment variable)[https://linkding.link/options/#ld_db_database].
+      '';
+      type = lib.types.str;
+    };
+
+    databaseUser = lib.mkOption {
+      default = "linkding";
+      description = ''
+        Database username
+        (`LD_DB_USER` environment variable)[https://linkding.link/options/#ld_db_user].
+      '';
+      type = lib.types.str;
+    };
+
+    databasePassword = lib.mkOption {
+      default = null;
+      description = ''
+        Database username
+        (`LD_DB_PASSWORD` environment variable)[https://linkding.link/options/#ld_db_password].
+      '';
+      type = lib.types.nullOr lib.types.str;
+    };
+
+    databaseHost = lib.mkOption {
+      default = "127.0.0.1";
+      description = ''
+        Hostname or IP address of the database server
+        (`LD_DB_HOST` environment variable)[https://linkding.link/options/#ld_db_host].
+      '';
+      type = lib.types.str;
+    };
+
+    databasePort = lib.mkOption {
+      default = null;
+      description = ''
+        Database server port number
+        (`LD_DB_PORT` environment variable)[https://linkding.link/options/#ld_db_port].
+      '';
+      type = lib.types.nullOr lib.types.port;
+    };
+
+    databaseOptions = lib.mkOption {
+      default = { };
+      description = ''
+        Database server port number
+        (`LD_DB_OPTIONS` environment variable)[https://linkding.link/options/#ld_db_options].
+      '';
+      type = lib.types.attrsOf lib.types.str;
+    };
+
+    faviconProviderUrl = lib.mkOption {
+      default = "https://t1.gstatic.com/faviconV2?client=SOCIAL&type=FAVICON&fallback_opts=TYPE,SIZE,URL&url={url}&size=32";
+      description = ''
+        URL used for downloading favicons
+        (`LD_FAVICON_PROVIDER` environment variable)[https://linkding.link/options/#ld_favicon_provider].
+      '';
+      type = lib.types.str;
+    };
+
+    singleFileTimeoutSeconds = lib.mkOption {
+      default = 60.0;
+      description = ''
+        How long to wait for the snapshot to complete
+        (`LD_REQUEST_TIMEOUT` environment variable)[https://linkding.link/options/#ld_request_timeout].
+      '';
+      type = lib.types.addCheck (
+        lib.types.float
+        // {
+          name = "nonnegativeFloat";
+          description = "nonnegative floating point number, meaning >=0";
+          descriptionClass = "nonRestrictiveClause";
+        }
+      ) (n: n >= 0);
+    };
+
+    singleFileOptions = lib.mkOption {
+      default = null;
+      description = ''
+        `single-file` options for creating HTML archive snapshots
+        (`LD_SINGLEFILE_OPTIONS` environment variable)[https://linkding.link/options/#ld_singlefile_options].
+      '';
+      type = lib.types.nullOr lib.types.str;
+    };
+
+    enableRequestLogs = lib.mkOption {
+      default = true;
+      description = ''
+        Set uWSGI [disable-logging](https://uwsgi-docs.readthedocs.io/en/latest/Options.html#disable-logging) parameter
+        (`LD_DISABLE_REQUEST_LOGS` environment variable)[https://linkding.link/options/#ld_disable_request_logs].
+      '';
+      type = lib.types.bool;
+    };
+  };
+
+  config = lib.mkIf config.services.linkding.enable {
+    systemd.services.linkding = {
+      description = "linkding";
+
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      environment =
+        let
+          boolToPythonRepr = value: if value then "True" else "False";
+        in
+        {
+          LD_DISABLE_BACKGROUND_TASKS = boolToPythonRepr (!config.services.linkding.enableBackgroundTasks);
+          LD_DISABLE_URL_VALIDATION = boolToPythonRepr (!config.services.linkding.enableUrlValidation);
+          LD_REQUEST_TIMEOUT = builtins.toString config.services.linkding.requestTimeoutSeconds;
+          LD_SERVER_HOST = config.services.linkding.host;
+          LD_SERVER_PORT = builtins.toString config.services.linkding.port;
+          LD_ENABLE_AUTH_PROXY = boolToPythonRepr config.services.linkding.enableAuthProxy;
+          LD_ENABLE_OIDC = boolToPythonRepr config.services.linkding.enableOidc;
+          LD_LOG_X_FORWARDED_FOR = boolToPythonRepr config.services.linkding.logXForwardedFor;
+          LD_DB_ENGINE = config.services.linkding.databaseEngine;
+          LD_DB_DATABASE = config.services.linkding.databaseName;
+          LD_DB_USER = config.services.linkding.databaseUser;
+          LD_DB_HOST = config.services.linkding.databaseHost;
+          LD_DB_OPTIONS = builtins.toJSON config.services.linkding.databaseOptions;
+          LD_FAVICON_PROVIDER = config.services.linkding.faviconProviderUrl;
+          LD_SINGLEFILE_TIMEOUT_SEC = builtins.toString config.services.linkding.singleFileTimeoutSeconds;
+          LD_DISABLE_REQUEST_LOGS = boolToPythonRepr (!config.services.linkding.enableRequestLogs);
+        }
+        // lib.optionalAttrs (config.services.linkding.contextPath != null) {
+          LD_CONTEXT_PATH = config.services.linkding.contextPath;
+        }
+        // lib.optionalAttrs (config.services.linkding.csrfTrustedOrigins != [ ]) {
+          LD_CSRF_TRUSTED_ORIGINS = lib.strings.concatStringsSep "," config.services.linkding.csrfTrustedOrigins;
+        }
+        // lib.optionalAttrs (config.services.linkding.databasePassword != null) {
+          LD_DB_PASSWORD = config.services.linkding.databasePassword;
+        }
+        // lib.optionalAttrs (config.services.linkding.databasePort != null) {
+          LD_DB_PORT = config.services.linkding.databasePort;
+        }
+        // lib.optionalAttrs (config.services.linkding.singleFileOptions != null) {
+          LD_SINGLEFILE_OPTIONS = config.services.linkding.singleFileOptions;
+        };
+      serviceConfig.ExecStart = "${config.services.linkding.package}/bootstrap.sh";
+    };
+  };
+
+  meta.maintainers = [ lib.maintainers.l0b0 ];
+}
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 34af2e0f2202..1541d760ae53 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -690,6 +690,7 @@ in
   invidious = runTest ./invidious.nix;
   iosched = runTest ./iosched.nix;
   isolate = runTest ./isolate.nix;
+  linkding = runTest ./web-apps/linkding/overrides.nix;
   livebook-service = runTest ./livebook-service.nix;
   pyload = runTest ./pyload.nix;
   oci-containers = handleTestOn [ "aarch64-linux" "x86_64-linux" ] ./oci-containers.nix { };
diff --git a/nixos/tests/web-apps/linkding/default.nix b/nixos/tests/web-apps/linkding/default.nix
new file mode 100644
index 000000000000..696fd6111d70
--- /dev/null
+++ b/nixos/tests/web-apps/linkding/default.nix
@@ -0,0 +1,5 @@
+{ handleTest }:
+{
+  defaults = handleTest ./defaults.nix { };
+  overrides = handleTest ./overrides.nix { };
+}
diff --git a/nixos/tests/web-apps/linkding/defaults.nix b/nixos/tests/web-apps/linkding/defaults.nix
new file mode 100644
index 000000000000..1f8b583eb9f1
--- /dev/null
+++ b/nixos/tests/web-apps/linkding/defaults.nix
@@ -0,0 +1,20 @@
+import ../../make-test-python.nix (
+  { lib, ... }:
+  let
+    nodeName = "server";
+  in
+  {
+    name = "linkding-defaults";
+
+    nodes."${nodeName}" = {
+      services.linkding.enable = true;
+    };
+
+    testScript = ''
+      ${nodeName}.wait_for_unit("linkding.service")
+      ${nodeName}.succeed("curl --fail http://127.0.0.1:9090")
+    '';
+
+    meta.maintainers = [ lib.maintainers.l0b0 ];
+  }
+)
diff --git a/nixos/tests/web-apps/linkding/overrides.nix b/nixos/tests/web-apps/linkding/overrides.nix
new file mode 100644
index 000000000000..3df2b987cfd7
--- /dev/null
+++ b/nixos/tests/web-apps/linkding/overrides.nix
@@ -0,0 +1,34 @@
+import ../../make-test-python.nix (
+  { lib, ... }:
+  let
+    nodeName = "server";
+  in
+  {
+    name = "linkding-overrides";
+
+    nodes."${nodeName}" =
+      {
+        options,
+        pkgs,
+        ...
+      }:
+      {
+        services.linkding = {
+          dataDir = "/tmp/linkding";
+          enable = true;
+          package = pkgs.linkding.overrideAttrs (_old: {
+            name = "custom-linkding";
+          });
+          host = "127.0.0.2";
+          port = options.services.linkding.port.default + 1;
+        };
+      };
+
+    testScript = ''
+      ${nodeName}.wait_for_unit("linkding.service")
+      ${nodeName}.succeed("curl --fail http://127.0.0.2:8000")
+    '';
+
+    meta.maintainers = [ lib.maintainers.l0b0 ];
+  }
+)
