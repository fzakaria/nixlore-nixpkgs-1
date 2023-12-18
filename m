From: "Rvfg" <i@rvf6.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos-firewall-tool: add nftables support
Date: Mon, 18 Dec 2023 05:18:56 +0000
Message-ID: <275126.patch.ff0ce0571855@nixpkgs.nixlore.dev>
In-Reply-To: <275126@nixpkgs.nixlore.dev>
References: <275126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275126/commits/ff0ce0571855c7aed0f93ef2bcefa5aaed785c01
X-GitHub-Login: duament
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2405.section.md   |  2 +
 .../services/networking/firewall-iptables.nix |  1 -
 .../modules/services/networking/firewall.nix  |  7 ++-
 .../nixos-firewall-tool-nftables.sh           | 49 +++++++++++++++++++
 .../ni/nixos-firewall-tool/package.nix        | 25 +++++++---
 5 files changed, 74 insertions(+), 10 deletions(-)
 create mode 100755 pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool-nftables.sh

diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
index e44369ea6f98..49b01c391024 100644
--- a/nixos/doc/manual/release-notes/rl-2405.section.md
+++ b/nixos/doc/manual/release-notes/rl-2405.section.md
@@ -79,6 +79,8 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
 
 - The `hardware.pulseaudio` module now sets permission of pulse user home directory to 755 when running in "systemWide" mode. It fixes [issue 114399](https://github.com/NixOS/nixpkgs/issues/114399).
 
+- `nixos-firewall-tool` now supports nftables and is installed by default when NixOS firewall is enabled.
+
 - The `btrbk` module now automatically selects and provides required compression
   program depending on the configured `stream_compress` option. Since this
   replaces the need for the `extraPackages` option, this option will be
diff --git a/nixos/modules/services/networking/firewall-iptables.nix b/nixos/modules/services/networking/firewall-iptables.nix
index e90086838720..63e952194d67 100644
--- a/nixos/modules/services/networking/firewall-iptables.nix
+++ b/nixos/modules/services/networking/firewall-iptables.nix
@@ -301,7 +301,6 @@ in
       }
     ];
 
-    environment.systemPackages = [ pkgs.nixos-firewall-tool ];
     networking.firewall.checkReversePath = mkIf (!kernelHasRPFilter) (mkDefault false);
 
     systemd.services.firewall = {
diff --git a/nixos/modules/services/networking/firewall.nix b/nixos/modules/services/networking/firewall.nix
index ac02a93836b8..41013b69ca99 100644
--- a/nixos/modules/services/networking/firewall.nix
+++ b/nixos/modules/services/networking/firewall.nix
@@ -6,6 +6,8 @@ let
 
   cfg = config.networking.firewall;
 
+  backend = if config.networking.nftables.enable then "nftables" else "iptables";
+
   canonicalizePortList =
     ports: lib.unique (builtins.sort builtins.lessThan ports);
 
@@ -277,7 +279,10 @@ in
 
     networking.firewall.trustedInterfaces = [ "lo" ];
 
-    environment.systemPackages = [ cfg.package ] ++ cfg.extraPackages;
+    environment.systemPackages = [
+      cfg.package
+      (pkgs.nixos-firewall-tool.override { inherit backend; })
+    ] ++ cfg.extraPackages;
 
     boot.kernelModules = (optional cfg.autoLoadConntrackHelpers "nf_conntrack")
       ++ map (x: "nf_conntrack_${x}") cfg.connectionTrackingModules;
diff --git a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool-nftables.sh b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool-nftables.sh
new file mode 100755
index 000000000000..eec6adec45d5
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool-nftables.sh
@@ -0,0 +1,49 @@
+#!/usr/bin/env bash
+
+set -euo pipefail
+
+show_help() {
+    echo "nixos-firewall-tool"
+    echo ""
+    echo "Can temporarily manipulate the NixOS firewall"
+    echo ""
+    echo "Open TCP port:"
+    echo " nixos-firewall-tool open tcp 8888"
+    echo ""
+    echo "Show all firewall rules:"
+    echo " nixos-firewall-tool show"
+    echo ""
+    echo "Open UDP port:"
+    echo " nixos-firewall-tool open udp 51820"
+    echo ""
+    echo "Reset firewall configuration to system settings:"
+    echo " nixos-firewall-tool reset"
+}
+
+if [[ -z ${1+x} ]]; then
+  show_help
+  exit 1
+fi
+
+case $1 in
+  "open")
+    protocol="$2"
+    port="$3"
+
+    nft add element inet nixos-fw "$protocol-ports" "{ $port }"
+  ;;
+  "show")
+    nft list table inet nixos-fw
+  ;;
+  "reset")
+    systemctl reload nftables.service
+  ;;
+  -h|--help|help)
+    show_help
+    exit 0
+  ;;
+  *)
+    show_help
+    exit 1
+  ;;
+esac
diff --git a/pkgs/by-name/ni/nixos-firewall-tool/package.nix b/pkgs/by-name/ni/nixos-firewall-tool/package.nix
index 78af5cb8d571..85de9d94d224 100644
--- a/pkgs/by-name/ni/nixos-firewall-tool/package.nix
+++ b/pkgs/by-name/ni/nixos-firewall-tool/package.nix
@@ -1,15 +1,24 @@
-{ writeShellApplication, iptables, lib }:
+{ writeShellApplication, iptables, lib
+, nftables, backend ? "iptables"
+}:
 
-writeShellApplication {
+writeShellApplication ({
   name = "nixos-firewall-tool";
-  text = builtins.readFile ./nixos-firewall-tool.sh;
-  runtimeInputs = [
-    iptables
-  ];
 
   meta = with lib; {
     description = "Temporarily manipulate the NixOS firewall";
     license = licenses.mit;
-    maintainers = with maintainers; [ clerie ];
+    maintainers = with maintainers; [ clerie rvfg ];
   };
-}
+} // (
+  if backend == "iptables" then {
+    text = builtins.readFile ./nixos-firewall-tool.sh;
+    runtimeInputs = [ iptables ];
+
+  } else if backend == "nftables" then {
+    text = builtins.readFile ./nixos-firewall-tool-nftables.sh;
+    runtimeInputs = [ nftables ];
+
+  } else
+    throw "Unknown firewall backend."
+))
