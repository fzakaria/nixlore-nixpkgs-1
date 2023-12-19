From: "Malte Neuss" <malteneuss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/ollama-webui: init service
Date: Tue, 19 Dec 2023 16:38:57 +0000
Message-ID: <275448.patch.d48979f4e62d@nixpkgs.nixlore.dev>
In-Reply-To: <275448@nixpkgs.nixlore.dev>
References: <275448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275448/commits/d48979f4e62d5e98a171f8c0ebf839997ea714f0
X-GitHub-Login: malteneuss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make it convenient to setup Ollama-Webui on a server to run
large language models (LLM).
---
 nixos/modules/module-list.nix                 |   1 +
 nixos/modules/services/misc/ollama.nix        | 120 ++++++++++++++----
 .../services/web-apps/ollama-webui.nix        |  94 ++++++++++++++
 3 files changed, 187 insertions(+), 28 deletions(-)
 create mode 100644 nixos/modules/services/web-apps/ollama-webui.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 4e3ce4d08896..ae615fd015a0 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1320,6 +1320,7 @@
   ./services/web-apps/nexus.nix
   ./services/web-apps/nifi.nix
   ./services/web-apps/node-red.nix
+  ./services/web-apps/ollama-webui.nix
   ./services/web-apps/onlyoffice.nix
   ./services/web-apps/openvscode-server.nix
   ./services/web-apps/mobilizon.nix
diff --git a/nixos/modules/services/misc/ollama.nix b/nixos/modules/services/misc/ollama.nix
index 9794bbbec464..b738fb3a47fe 100644
--- a/nixos/modules/services/misc/ollama.nix
+++ b/nixos/modules/services/misc/ollama.nix
@@ -1,42 +1,106 @@
-{ config, lib, pkgs, ... }: let
+{ config, pkgs, lib, ... }:
 
-  cfg = config.services.ollama;
+with lib;
 
-in {
+let cfg = config.services.ollama;
 
+in {
   options = {
     services.ollama = {
-      enable = lib.mkEnableOption (
-        lib.mdDoc "Server for local large language models"
-      );
-      package = lib.mkPackageOption pkgs "ollama" { };
+      enable = mkEnableOption (lib.mdDoc ''
+        Ollama backend service.
+        Run state-of-the-art AI large language models (LLM) similar to ChatGPT locally with privacy
+        on your personal computer.
+
+        This module provides the `ollama serve` backend runner service so that you can run
+        `ollam run <model-name>` locally in a terminal; this will automatically download the
+        LLM model and open a chat. See <https://github.com/jmorganca/ollama#quickstart>.
+        The model names can be looked up on <https://ollama.ai/library> and are available in
+        varying sizes to fit your CPU, GPU, RAM and disk storage.
+        See <https://github.com/jmorganca/ollama#model-library>.
+
+        Optional: This module is intended to be run locally, but can be served from a (home) server,
+        ideally behind a secured reverse-proxy.
+        Look at <https://nixos.wiki/wiki/Nginx> or <https://nixos.wiki/wiki/Caddy>
+        on how to set up a reverse proxy.
+
+        Optional: This service doesn't persist any chats and is only available in the terminal.
+        For a convenient, graphical web app on top of it, take look at
+        <https://github.com/ollama-webui/ollama-webui>, also as `ollama-webui` in Nixpkgs.
+      '');
+
+      ollama-package = mkPackageOption pkgs "ollama" { };
+
+      host = mkOption {
+        type = types.str;
+        default = "127.0.0.1";
+        description = lib.mdDoc ''
+          The host/domain name under which the Ollama backend service is reachable.
+        '';
+      };
+
+      port = mkOption {
+        type = types.port;
+        default = 11434;
+        description = lib.mdDoc "The port for the  Ollama backend service.";
+      };
+
+      cors_origins = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        example = "https://myserver:8080,http://10.0.0.10:*";
+        description = lib.mdDoc ''
+          Allow access from web apps that are served under some (different) URL.
+          If a web app like Ollama-WebUI is available/served on `https://myserver:8080`,
+          then add this URL here. Otherwise the Ollama backend server will reject the
+          UIs request and return 403 forbidden due to CORS.
+          See <https://developer.mozilla.org/en-US/docs/Web/HTTP/CORS>.
+        '';
+      };
+
+      openFirewall = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc "Open ports in the firewall for the Ollama backend service.";
+      };
     };
   };
 
-  config = lib.mkIf cfg.enable {
-
-    systemd = {
-      services.ollama = {
-        wantedBy = [ "multi-user.target" ];
-        description = "Server for local large language models";
-        after = [ "network.target" ];
-        environment = {
-          HOME = "%S/ollama";
-          OLLAMA_MODELS = "%S/ollama/models";
-        };
-        serviceConfig = {
-          ExecStart = "${lib.getExe cfg.package} serve";
-          WorkingDirectory = "/var/lib/ollama";
-          StateDirectory = [ "ollama" ];
-          DynamicUser = true;
-        };
+  config = mkIf cfg.enable {
+    systemd.services.ollama = {
+      description = "Ollama: A backend service for local large language models (LLM).";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+
+      environment = {
+        OLLAMA_HOST = "${cfg.host}:${toString cfg.port}";
+        OLLAMA_ORIGINS = cfg.cors_origins;
+        # Where to store LLM model files.
+        # Directory is managed by systemd DynamicUser feature, see below.
+        HOME = "%S/ollama";
+        OLLAMA_MODELS = "%S/ollama/models";
+      };
+
+      serviceConfig = {
+        ExecStart = "${lib.getExe cfg.ollama-package} serve";
+        # Systemd takes care of username, user id, security & permissions
+        # See https://0pointer.net/blog/dynamic-users-with-systemd.html
+        # Almost nothing on the disk is readable for this dynamic user; only a few places writable:
+        # See https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=
+        DynamicUser = "true";
+        Type = "simple";
+        Restart = "on-failure";
+        RestartSec = 3;
+        WorkingDirectory = "/var/lib/ollama";
+        # Persistent storage for model files, i.e. /var/lib/<StateDirectory>
+        StateDirectory = [ "ollama" ];
       };
     };
 
-    environment.systemPackages = [ cfg.package ];
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
 
   };
-
-  meta.maintainers = with lib.maintainers; [ onny ];
-
+  meta.maintainers = with lib.maintainers; [ onny malteneuss ];
 }
diff --git a/nixos/modules/services/web-apps/ollama-webui.nix b/nixos/modules/services/web-apps/ollama-webui.nix
new file mode 100644
index 000000000000..490f3450df7e
--- /dev/null
+++ b/nixos/modules/services/web-apps/ollama-webui.nix
@@ -0,0 +1,94 @@
+{ config, pkgs, lib, ... }:
+
+with lib;
+
+let cfg = config.services.ollama-webui;
+
+in {
+  options = {
+    services.ollama-webui = {
+      enable = mkEnableOption (lib.mdDoc ''
+        Ollama-WebUI frontend service for the Ollama backend service.
+        It's a single page web application that integrates with Ollama to
+        run state-of-the-art AI large language models (LLM) locally with privacy
+        on your personal computer.
+        It's look and feel is similar to ChatGPT, supports different LLM models,
+        it stores chats (in the browser storage), supports image uploads,
+        Markdown and Latex rendering etc.See <https://github.com/ollama-webui/ollama-webui>.
+
+        The model names can be looked up on <https://ollama.ai/library> and are available in
+        varying sizes to fit your CPU, GPU, RAM and disk storage.
+
+        Required: This module requires the Ollama backend runner service that actually runs the
+        LLM models. The Ollama backend can be running locally or on a server; it's available
+        as a Nix package or a NixOS module.
+        The URL to the Ollama backend service can be set in this module, but overriden
+        later in the running Ollama-WebUI as well.
+
+        Optional: This module is configured to run locally, but can be served from a (home) server,
+        ideally behind a secured reverse-proxy.
+        Look at <https://nixos.wiki/wiki/Nginx> or <https://nixos.wiki/wiki/Caddy>
+        on how to set up a reverse proxy.
+      '');
+
+      ollama-webui-package = mkPackageOption pkgs "ollama-webui" { };
+
+      host = mkOption {
+        type = types.str;
+        default = "127.0.0.1";
+        description = lib.mdDoc ''
+          The host/domain name under which the Ollama-WebUI service is reachable.
+        '';
+      };
+
+      port = mkOption {
+        type = types.port;
+        default = 8080;
+        description = lib.mdDoc "The port for the  Ollama-WebUI service.";
+      };
+
+      cors_origins = mkOption {
+        type = types.nullOr types.str;
+        default = null;
+        example = "*,https://myserver:8080,http://10.0.0.10:*";
+        description = lib.mdDoc ''
+          Allow access from web apps that are served under some (different) URL.
+          If a web app like Ollama-WebUI is available/served on `https://myserver:8080`,
+          then add this URL here. Otherwise the Ollama frontend server will reject the
+          UIs request and return 403 forbidden due to CORS.
+          See <https://developer.mozilla.org/en-US/docs/Web/HTTP/CORS>.
+        '';
+      };
+
+      openFirewall = mkOption {
+        type = types.bool;
+        default = false;
+        description = lib.mdDoc "Open ports in the firewall for the Ollama-WebUI service.";
+      };
+    };
+  };
+
+  config = mkIf cfg.enable {
+
+    systemd.services.ollama-webui = {
+      description = "Ollama WebUI Service";
+      wantedBy = [ "multi-user.target" ];
+      after = [ "network.target" ];
+
+      serviceConfig = let
+        cors-arg = if cfg.cors_origins == null then "" else "--cors='" + cfg.cors_origin +"'";
+      in {
+        ExecStart = "${cfg.ollama-webui-package}/bin/ollama-webui --port ${toString cfg.port} ${cors-arg}";
+        DynamicUser = "true";
+        Type = "simple";
+        Restart = "on-failure";
+      };
+    };
+
+    networking.firewall = mkIf cfg.openFirewall {
+      allowedTCPPorts = [ cfg.port ];
+    };
+
+  };
+  meta.maintainers = with lib.maintainers; [ malteneuss ];
+}
