From: "Gary Guo" <gary@garyguo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] nixos-firewall-tool: cleanup script
Date: Sat, 14 Dec 2024 16:10:25 +0000
Message-ID: <365207.patch.6ce2a3445a32@nixpkgs.nixlore.dev>
In-Reply-To: <365207@nixpkgs.nixlore.dev>
References: <365207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365207/commits/6ce2a3445a3262c1f59bb4c174e8b80d80072508
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-firewall-tool.sh                    | 80 ++++++++++---------
 1 file changed, 43 insertions(+), 37 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.sh b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.sh
index 6870277736e7..a9cb27881573 100755
--- a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.sh
+++ b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.sh
@@ -1,15 +1,16 @@
 #!/usr/bin/env bash
+# vim: set tabstop=2 shiftwidth=2 expandtab:
 
 set -euo pipefail
 
 # Detect if iptables or nftables-based firewall is used.
 if [[ -e /etc/systemd/system/firewall.service ]]; then
-    BACKEND=iptables
+  BACKEND=iptables
 elif [[ -e /etc/systemd/system/nftables.service ]]; then
-    BACKEND=nftables
+  BACKEND=nftables
 else
-    echo "nixos-firewall-tool: cannot detect firewall backend" >&2
-    exit 1
+  echo "nixos-firewall-tool: cannot detect firewall backend" >&2
+  exit 1
 fi
 
 ip46tables() {
@@ -18,21 +19,21 @@ ip46tables() {
 }
 
 show_help() {
-    echo "nixos-firewall-tool"
-    echo ""
-    echo "Can temporarily manipulate the NixOS firewall"
-    echo ""
-    echo "Open TCP port:"
-    echo " nixos-firewall-tool open tcp 8888"
-    echo ""
-    echo "Show all firewall rules:"
-    echo " nixos-firewall-tool show"
-    echo ""
-    echo "Open UDP port:"
-    echo " nixos-firewall-tool open udp 51820"
-    echo ""
-    echo "Reset firewall configuration to system settings:"
-    echo " nixos-firewall-tool reset"
+  echo "nixos-firewall-tool
+
+A tool to temporarily manipulate the NixOS firewall
+
+Open TCP port:
+  nixos-firewall-tool open tcp 8888
+
+Open UDP port:
+  nixos-firewall-tool open udp 51820
+
+Show all firewall rules:
+  nixos-firewall-tool show
+
+Reset firewall configuration to system settings:
+  nixos-firewall-tool reset"
 }
 
 if [[ -z ${1+x} ]]; then
@@ -42,36 +43,41 @@ fi
 
 case $1 in
   "open")
+    if [[ -z ${2+x} ]] || [[ -z ${3+x} ]]; then
+      show_help
+      exit 1
+    fi
+
     protocol="$2"
     port="$3"
 
     case $BACKEND in
-        iptables)
-            ip46tables -I nixos-fw -p "$protocol" --dport "$port" -j nixos-fw-accept
-            ;;
-        nftables)
-            nft add element inet nixos-fw "temp-ports" "{ $protocol . $port }"
-            ;;
+      iptables)
+        ip46tables -I nixos-fw -p "$protocol" --dport "$port" -j nixos-fw-accept
+        ;;
+      nftables)
+        nft add element inet nixos-fw "temp-ports" "{ $protocol . $port }"
+        ;;
     esac
   ;;
   "show")
     case $BACKEND in
-        iptables)
-            ip46tables --numeric --list nixos-fw
-            ;;
-        nftables)
-            nft list table inet nixos-fw
-            ;;
+      iptables)
+        ip46tables --numeric --list nixos-fw
+        ;;
+      nftables)
+        nft list table inet nixos-fw
+        ;;
     esac
   ;;
   "reset")
     case $BACKEND in
-        iptables)
-            systemctl restart firewall.service
-            ;;
-        nftables)
-            nft flush set inet nixos-fw "temp-ports"
-            ;;
+      iptables)
+        systemctl restart firewall.service
+        ;;
+      nftables)
+        nft flush set inet nixos-fw "temp-ports"
+        ;;
     esac
   ;;
   -h|--help|help)
