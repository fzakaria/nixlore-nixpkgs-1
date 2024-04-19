From: "Tom Hubrecht" <tom@hubrecht.ovh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/stirling-pdf: init module
Date: Fri, 19 Apr 2024 13:20:49 +0000
Message-ID: <305307.patch.c372b264eadd@nixpkgs.nixlore.dev>
In-Reply-To: <305307@nixpkgs.nixlore.dev>
References: <305307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305307/commits/c372b264eadd6ea0584d258ba1b1f8716300391b
X-GitHub-Login: Tom-Hubrecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                 |   1 +
 .../services/web-apps/stirling-pdf.nix        | 179 ++++++++++++++++++
 2 files changed, 180 insertions(+)
 create mode 100644 nixos/modules/services/web-apps/stirling-pdf.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 111b5c129cb3..cf6548cd8ff1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1417,6 +1417,7 @@
   ./services/web-apps/slskd.nix
   ./services/web-apps/snipe-it.nix
   ./services/web-apps/sogo.nix
+  ./services/web-apps/stirling-pdf.nix
   ./services/web-apps/trilium.nix
   ./services/web-apps/tt-rss.nix
   ./services/web-apps/vikunja.nix
diff --git a/nixos/modules/services/web-apps/stirling-pdf.nix b/nixos/modules/services/web-apps/stirling-pdf.nix
new file mode 100644
index 000000000000..e32860b2bd15
--- /dev/null
+++ b/nixos/modules/services/web-apps/stirling-pdf.nix
@@ -0,0 +1,179 @@
+{
+  config,
+  lib,
+  options,
+  pkgs,
+  ...
+}:
+
+let
+  inherit (lib)
+    getExe
+    literalExpression
+    mkEnableOption
+    mkIf
+    mkMerge
+    mkOption
+    mkPackageOption
+    optional
+    ;
+
+  inherit (lib.types)
+    attrsOf
+    either
+    nullOr
+    path
+    port
+    str
+    ;
+
+  cfg = config.services.stirling-pdf;
+in
+
+{
+  meta.maintainers = with lib.maintainers; [ thubrecht ];
+
+  options.services.stirling-pdf = {
+    enable = mkEnableOption "Stirling-PDF, a web application for manipulating PDF files";
+
+    package = mkPackageOption pkgs "stirling-pdf" { };
+
+    port = mkOption {
+      type = port;
+      default = 8080;
+      description = ''
+        Port that Stirling-PDF will listen on.
+      '';
+    };
+
+    environment = mkOption {
+      type = attrsOf (nullOr (either str path));
+      defaultText = ''
+        {
+          SERVER_PORT = cfg.port;
+        }
+      '';
+      description = ''
+        Settings for the stirling-pdf app.
+      '';
+    };
+
+    environmentFile = mkOption {
+      type = nullOr path;
+      default = null;
+      description = ''
+        File containing additional environment variables to pass to Stirling PDF.
+      '';
+    };
+
+    domain = mkOption {
+      type = nullOr str;
+      default = null;
+      description = ''
+        The domain for the application.
+        This is used to set the Nginx options to the correct vhost.
+      '';
+    };
+
+    nginx = mkOption {
+      type = nullOr options.services.nginx.virtualHosts.type.nestedTypes.elemType;
+      default = null;
+      description = ''
+        With this option, you can customize the nginx virtualHost settings.
+      '';
+      example = literalExpression ''
+        {
+          # To enable encryption and let Let's Encrypt take care of certificate
+          forceSSL = true;
+          enableACME = true;
+        }
+      '';
+    };
+  };
+
+  config = mkIf cfg.enable {
+    assertions = [
+      {
+        assertion = cfg.nginx != { } -> cfg.domain != null;
+        message = "A domain is required to setup nginx.";
+      }
+    ];
+
+    systemd.services.stirling-pdf = {
+      inherit (cfg) environment;
+
+      path = with pkgs; [
+        calibre
+        ghostscript_headless
+        libreoffice
+        ocrmypdf
+        opencv
+        pngquant
+        tesseract
+        unoconv
+        unpaper
+
+        python3.pkgs.weasyprint
+      ];
+
+      wantedBy = [ "multi-user.target" ];
+
+      serviceConfig = {
+        BindReadOnlyPaths = [ "${pkgs.tesseract}/share/tessdata:/usr/share/tessdata" ];
+        CacheDirectory = "stirling-pdf";
+        Environment = [ "HOME=%S/stirling-pdf" ];
+        EnvironmentFile = optional (cfg.environmentFile != null) cfg.environmentFile;
+        ExecStart = getExe cfg.package;
+        RuntimeDirectory = "stirling-pdf";
+        StateDirectory = "stirling-pdf";
+        SuccessExitStatus = 143;
+        User = "stirling-pdf";
+        WorkingDirectory = "/var/lib/stirling-pdf";
+
+        # Hardening
+        CapabilityBoundingSet = "";
+        DynamicUser = true;
+        LockPersonality = true;
+        NoNewPrivileges = true;
+        PrivateDevices = true;
+        PrivateUsers = true;
+        ProcSubset = "pid";
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        RestrictAddressFamilies = [
+          "AF_INET"
+          "AF_INET6"
+          "AF_UNIX"
+        ];
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        SystemCallArchitectures = "native";
+        SystemCallFilter = [
+          "~@cpu-emulation @debug @keyring @mount @obsolete @privileged @resources @clock @setuid @chown"
+        ];
+        UMask = "0077";
+      };
+    };
+
+    services.stirling-pdf.environment = {
+      # Default values
+      SERVER_PORT = builtins.toString cfg.port;
+      INSTALL_BOOK_AND_ADVANCED_HTML_OPS = "true";
+    };
+
+    services.nginx = mkIf (cfg.nginx != null) {
+      enable = true;
+
+      virtualHosts.${cfg.domain} = mkMerge [
+        cfg.nginx
+        { locations."/".proxyPass = "http://127.0.0.1:${builtins.toString cfg.port}"; }
+      ];
+    };
+  };
+}
