From: "Jonathan Zielinski" <jozi@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos/opensearch-dashboards: init module
Date: Fri, 17 Nov 2023 08:45:00 +0000
Message-ID: <268062.patch.cc1d31d31c5a@nixpkgs.nixlore.dev>
In-Reply-To: <268062@nixpkgs.nixlore.dev>
References: <268062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268062/commits/cc1d31d31c5ade3ceebc56392693cd6f839cff45
X-GitHub-Login: 0z13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |  1 +
 .../services/search/opensearch-dashboards.nix | 85 +++++++++++++++++++
 2 files changed, 86 insertions(+)
 create mode 100644 nixos/modules/services/search/opensearch-dashboards.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 00da63992951..f4f541659276 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1150,6 +1150,7 @@
   ./services/search/kibana.nix
   ./services/search/meilisearch.nix
   ./services/search/opensearch.nix
+  ./services/search/opensearch-dashboards.nix
   ./services/search/qdrant.nix
   ./services/search/typesense.nix
   ./services/security/aesmd.nix
diff --git a/nixos/modules/services/search/opensearch-dashboards.nix b/nixos/modules/services/search/opensearch-dashboards.nix
new file mode 100644
index 000000000000..9112b7cf0d18
--- /dev/null
+++ b/nixos/modules/services/search/opensearch-dashboards.nix
@@ -0,0 +1,85 @@
+ { config, lib, options, pkgs, utils, ... }:
+let
+  inherit (lib)
+    mkEnableOption
+    mkIf
+    mkOption
+    types;
+
+  cfg = config.services.opensearch-dashboards;
+  yaml = pkgs.formats.yaml {};
+  stateDir = "/var/lib/opensearch-dashboards";
+in {
+  options.services.opensearch-dashboards = {
+    enable = mkEnableOption (lib.mdDoc "OpenSearch Dashboards service");
+
+    package = mkOption {
+      type = types.package;
+      default = pkgs.opensearch-dashboards;
+      description = lib.mdDoc ''
+        The OpenSearch Dashboards package to use.
+      '';
+    };
+
+    settings = mkOption {
+      type = types.submodule {
+        freeformType = yaml.type;
+      };
+      default = {};
+      example = lib.literalExpression ''
+        {
+          opensearch = {
+            username = "foo";
+            password._secret = "/run/keys/opensearch_password";
+          };
+
+          server = {
+            name = "your-hostname";
+            port = 5601;
+            maxPayloadbytes = 104857;
+          };
+        };
+      '';
+      description = lib.mdDoc ''
+        OpenSearch Dashboards settings.
+
+        Available settings can be found by looking at the
+        [opensearch_dashboards.yml](https://github.com/opensearch-project/OpenSearch-Dashboards/blob/main/config/opensearch_dashboards.yml)
+        from the Opensearch Dashboards repo.
+
+        {file}`config/nixos_site_settings.json` file,
+        attribute set containing the attribute
+        `_secret` - a string pointing to a file
+        containing the value the option should be set to. See the
+        example to get a better picture of this: in the resulting
+        {file}`opensearch_dashboards.yml` file,
+        the `opensearch.password` key will
+        be set to the contents of the
+        {file}`/run/keys/opensearch_password`
+        file.
+      '';
+    };
+  };
+
+  config = mkIf (cfg.enable) {
+    systemd.services.opensearch-dashboards = {
+      description = "OpenSearch Dashboards Service";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+      environment = { BABEL_CACHE_PATH = "${stateDir}/.babelcache.json"; };
+      serviceConfig = let configPath = stateDir + "/opensearch_dashboards.yml"; in {
+        ExecStartPre = pkgs.writeShellScript "dashboards-exec-pre" ''
+          set -euo pipefail
+          umask u=r,g=,o=
+          ${utils.genJqSecretsReplacementSnippet cfg.settings configPath}
+        '';
+        ExecStart =
+          "${cfg.package}/bin/opensearch-dashboards" +
+          " --config ${configPath}" +
+          " --path.data ${stateDir}";
+        StateDirectory = "opensearch-dashboards";
+        DynamicUser = true;
+      };
+    };
+  };
+}
