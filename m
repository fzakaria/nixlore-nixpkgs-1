From: "jason" <jason@whydoesnothing.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] cloud-ddns: init at version 0.5.0
Date: Thu, 03 Jul 2025 20:59:12 +0000
Message-ID: <422214.patch.e6b97449daa8@nixpkgs.nixlore.dev>
In-Reply-To: <422214@nixpkgs.nixlore.dev>
References: <422214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422214/commits/e6b97449daa82eee80ec8dc8be1ae6e247a459ed
X-GitHub-Login: jason-m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Add cloud-ddns package
- Add NixOS service module with systemd integration
- Support for configuration management
---
 nixos/modules/module-list.nix                 |  1 +
 .../services/networking/cloud-ddns.nix        | 51 +++++++++++++++++++
 pkgs/by-name/cl/cloud-ddns/package.nix        | 35 +++++++++++++
 pkgs/tools/networking/cloud-ddns/default.nix  | 35 +++++++++++++
 4 files changed, 122 insertions(+)
 create mode 100644 nixos/modules/services/networking/cloud-ddns.nix
 create mode 100644 pkgs/by-name/cl/cloud-ddns/package.nix
 create mode 100644 pkgs/tools/networking/cloud-ddns/default.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 5eb40adc5647..d31acf12ccb6 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1090,6 +1090,7 @@
   ./services/networking/chisel-server.nix
   ./services/networking/cjdns.nix
   ./services/networking/clatd.nix
+  ./services/networking/cloud-ddns.nix
   ./services/networking/cloudflare-dyndns.nix
   ./services/networking/cloudflare-warp.nix
   ./services/networking/cloudflared.nix
diff --git a/nixos/modules/services/networking/cloud-ddns.nix b/nixos/modules/services/networking/cloud-ddns.nix
new file mode 100644
index 000000000000..6f413e0fbf2c
--- /dev/null
+++ b/nixos/modules/services/networking/cloud-ddns.nix
@@ -0,0 +1,51 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+
+let
+  cfg = config.services.cloud-ddns;
+in
+{
+  options.services.cloud-ddns = {
+    enable = lib.mkEnableOption "cloud-ddns";
+
+    package = lib.mkOption {
+      type = lib.types.package;
+      default = pkgs.cloud-ddns;
+      description = ''
+        This is a Go application that acts as a Dynamic DNS (DDNS) bridge,
+        converting DynDNS-formatted HTTP requests into API calls for cloud DNS services.
+      '';
+    };
+    ipAddr = lib.mkOption {
+      type = lib.types.str;
+      default = "0.0.0.0";
+      description = "bind to ip";
+    };
+
+    port = lib.mkOption {
+      type = lib.types.int;
+      default = 8080;
+      description = "Bind to port";
+    };
+
+  };
+
+  config = lib.mkIf cfg.enable {
+    systemd.services.cloud-ddns = {
+      description = "Cloud DDNS service";
+      after = [ "network.target" ];
+      wantedBy = [ "multi-user.target" ];
+      serviceConfig = {
+        ExecStart = "${cfg.package}/bin/cloud-ddns ${cfg.ipAddr} ${toString cfg.port}";
+        Restart = "always";
+      };
+    };
+  };
+  meta.maintainers = with lib.maintainers; [
+    jason-m
+  ];
+}
diff --git a/pkgs/by-name/cl/cloud-ddns/package.nix b/pkgs/by-name/cl/cloud-ddns/package.nix
new file mode 100644
index 000000000000..4ca6cd252d89
--- /dev/null
+++ b/pkgs/by-name/cl/cloud-ddns/package.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "cloud-ddns";
+  version = "0.5";
+
+  src = fetchFromGitHub {
+    owner = "jason-m";
+    repo = pname;
+    rev = "70b82c9";
+    sha256 = "sha256-4JGSWaEHeFRHBkGBOEefsdiLgql4zff1lZvzMsc8xg0=";
+  };
+
+  vendorHash = "sha256-gD766ZPFJ9km3udSAB8TtmDk/J8OMd0863bvHqalMFo=";
+
+  subPackages = [ "." ];
+
+  meta = with lib; {
+    description = "Dynamic DNS bridge converting DynDNS requests to cloud DNS API calls";
+    longDescription = ''
+      This is a Go application that acts as a Dynamic DNS (DDNS) bridge,
+      converting DynDNS-formatted HTTP requests into API calls for cloud DNS services.
+      Supports AWS Route53, Cloudflare, Azure DNS, and DigitalOcean.
+    '';
+    homepage = "https://github.com/jason-m/cloud-ddns";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ jason-m ];
+    platforms = platforms.unix;
+    mainProgram = "cloud-ddns";
+  };
+}
diff --git a/pkgs/tools/networking/cloud-ddns/default.nix b/pkgs/tools/networking/cloud-ddns/default.nix
new file mode 100644
index 000000000000..4ca6cd252d89
--- /dev/null
+++ b/pkgs/tools/networking/cloud-ddns/default.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildGoModule,
+  fetchFromGitHub,
+}:
+
+buildGoModule rec {
+  pname = "cloud-ddns";
+  version = "0.5";
+
+  src = fetchFromGitHub {
+    owner = "jason-m";
+    repo = pname;
+    rev = "70b82c9";
+    sha256 = "sha256-4JGSWaEHeFRHBkGBOEefsdiLgql4zff1lZvzMsc8xg0=";
+  };
+
+  vendorHash = "sha256-gD766ZPFJ9km3udSAB8TtmDk/J8OMd0863bvHqalMFo=";
+
+  subPackages = [ "." ];
+
+  meta = with lib; {
+    description = "Dynamic DNS bridge converting DynDNS requests to cloud DNS API calls";
+    longDescription = ''
+      This is a Go application that acts as a Dynamic DNS (DDNS) bridge,
+      converting DynDNS-formatted HTTP requests into API calls for cloud DNS services.
+      Supports AWS Route53, Cloudflare, Azure DNS, and DigitalOcean.
+    '';
+    homepage = "https://github.com/jason-m/cloud-ddns";
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ jason-m ];
+    platforms = platforms.unix;
+    mainProgram = "cloud-ddns";
+  };
+}
