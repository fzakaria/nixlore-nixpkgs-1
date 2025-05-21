From: "Maxim Moskalets" <Maxim.Moskalets@kaspersky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxydetox: init serivce with rc support
Date: Wed, 21 May 2025 20:54:20 +0000
Message-ID: <409547.patch.fa53443989fb@nixpkgs.nixlore.dev>
In-Reply-To: <409547@nixpkgs.nixlore.dev>
References: <409547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/409547/commits/fa53443989fb191d1a887ee7885a7e69211b02d2
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Systemd user service for this http proxy with support of rc-file.
---
 maintainers/maintainer-list.nix               |  6 +++
 nixos/modules/module-list.nix                 |  1 +
 .../services/networking/proxydetox.nix        | 53 +++++++++++++++++++
 3 files changed, 60 insertions(+)
 create mode 100644 nixos/modules/services/networking/proxydetox.nix

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7628b396dff5..063188bbe7da 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15550,6 +15550,12 @@
     githubId = 1472826;
     name = "Max Smolin";
   };
+  maxmosk = {
+    email = "maximmosk4@gmail.com";
+    github = "maxmosk";
+    githubId = 89240935;
+    name = "Maxim Moskalets";
+  };
   maxstrid = {
     email = "mxwhenderson@gmail.com";
     github = "maxstrid";
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index ff65ce2125f1..488438293342 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1271,6 +1271,7 @@
   ./services/networking/pptpd.nix
   ./services/networking/privoxy.nix
   ./services/networking/prosody.nix
+  ./services/networking/proxydetox.nix
   ./services/networking/pyload.nix
   ./services/networking/quassel.nix
   ./services/networking/quicktun.nix
diff --git a/nixos/modules/services/networking/proxydetox.nix b/nixos/modules/services/networking/proxydetox.nix
new file mode 100644
index 000000000000..849a4251053c
--- /dev/null
+++ b/nixos/modules/services/networking/proxydetox.nix
@@ -0,0 +1,53 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+  cfg = config.services.proxydetox;
+in
+
+{
+
+  options.services.proxydetox = {
+
+    enable = lib.mkEnableOption ''
+      proxydetox, which can evaluate PAC files and
+      forward to the correct parent proxy with authentication
+    '';
+
+    rc = lib.mkOption {
+      type = lib.types.str;
+      default = "";
+      description = ''
+        Contents of /etc/proxydetox/proxydetoxrc, default
+        additional command line options
+      '';
+    };
+  };
+
+  ###### implementation
+
+  config = lib.mkIf cfg.enable {
+    systemd.user.services.proxydetox = {
+      description = "proxydetox is HTTP proxy";
+      after = [ "network.target" ];
+      wantedBy = [ "default.target" ];
+      serviceConfig = {
+        Type = "simple";
+        Restart = "on-failure";
+        ExecStart = ''
+          ${pkgs.proxydetox}/bin/proxydetox
+        '';
+      };
+    };
+
+    environment.etc."proxydetox/proxydetoxrc".text = cfg.rc;
+  };
+
+  meta.maintainers = with lib.maintainers; [
+    maxmosk
+    shved
+  ];
+}
