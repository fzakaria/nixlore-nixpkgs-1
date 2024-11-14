From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/mptcpd: init
Date: Thu, 14 Nov 2024 15:40:40 +0000
Message-ID: <355928.patch.39e22be2994a@nixpkgs.nixlore.dev>
In-Reply-To: <355928@nixpkgs.nixlore.dev>
References: <355928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/355928/commits/39e22be2994aaa0f275422112986373e2d80bdd0
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Martin Weinelt <mweinelt@users.noreply.github.com>
---
 nixos/modules/module-list.nix                |  1 +
 nixos/modules/services/networking/mptcpd.nix | 36 ++++++++++++++++++++
 2 files changed, 37 insertions(+)
 create mode 100644 nixos/modules/services/networking/mptcpd.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index 0537dbf3ad1c..b9c893ec5176 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -1104,6 +1104,7 @@
   ./services/networking/lxd-image-server.nix
   ./services/networking/magic-wormhole-mailbox-server.nix
   ./services/networking/matterbridge.nix
+  ./services/networking/mptcpd.nix
   ./services/networking/microsocks.nix
   ./services/networking/mihomo.nix
   ./services/networking/minidlna.nix
diff --git a/nixos/modules/services/networking/mptcpd.nix b/nixos/modules/services/networking/mptcpd.nix
new file mode 100644
index 000000000000..04279388d9de
--- /dev/null
+++ b/nixos/modules/services/networking/mptcpd.nix
@@ -0,0 +1,36 @@
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
+let
+
+  cfg = config.services.mptcpd;
+
+in
+
+{
+
+  options = {
+
+    services.mptcpd = {
+
+      enable = lib.mkEnableOption "the Multipath TCP path management daemon";
+
+      package = lib.mkPackageOption pkgs "mptcpd" { };
+
+    };
+
+  };
+
+  config = lib.mkIf cfg.enable {
+
+    environment.systemPackages = [ cfg.package ];
+
+    systemd.packages = [ cfg.package ];
+
+  };
+
+  meta.maintainers = with lib.maintainers; [ nim65s ];
+}
