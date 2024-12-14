From: "Gary Guo" <gary@garyguo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nixos-firewall-tool: build using mkDerivation
Date: Sat, 14 Dec 2024 16:10:26 +0000
Message-ID: <365207.patch.8b16f91638e9@nixpkgs.nixlore.dev>
In-Reply-To: <365207@nixpkgs.nixlore.dev>
References: <365207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/365207/commits/8b16f91638e9c08ce2c8a53a51d7b58c59c61f22
X-GitHub-Login: nbdd0121
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

writeShellApplication doesn't really fit the tool well (evident from
builtin.readFile) and it actually generates duplicate shebang lines.
---
 .../nixos-firewall-tool/nixos-firewall-tool   | 91 +++++++++++++++++++
 .../nixos-firewall-tool.sh                    | 91 -------------------
 .../ni/nixos-firewall-tool/package.nix        | 39 +++++++-
 3 files changed, 126 insertions(+), 95 deletions(-)
 create mode 100755 pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool
 delete mode 100755 pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.sh

diff --git a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool
new file mode 100755
index 000000000000..a9cb27881573
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool
@@ -0,0 +1,91 @@
+#!/usr/bin/env bash
+# vim: set tabstop=2 shiftwidth=2 expandtab:
+
+set -euo pipefail
+
+# Detect if iptables or nftables-based firewall is used.
+if [[ -e /etc/systemd/system/firewall.service ]]; then
+  BACKEND=iptables
+elif [[ -e /etc/systemd/system/nftables.service ]]; then
+  BACKEND=nftables
+else
+  echo "nixos-firewall-tool: cannot detect firewall backend" >&2
+  exit 1
+fi
+
+ip46tables() {
+  iptables -w "$@"
+  ip6tables -w "$@"
+}
+
+show_help() {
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
+}
+
+if [[ -z ${1+x} ]]; then
+  show_help
+  exit 1
+fi
+
+case $1 in
+  "open")
+    if [[ -z ${2+x} ]] || [[ -z ${3+x} ]]; then
+      show_help
+      exit 1
+    fi
+
+    protocol="$2"
+    port="$3"
+
+    case $BACKEND in
+      iptables)
+        ip46tables -I nixos-fw -p "$protocol" --dport "$port" -j nixos-fw-accept
+        ;;
+      nftables)
+        nft add element inet nixos-fw "temp-ports" "{ $protocol . $port }"
+        ;;
+    esac
+  ;;
+  "show")
+    case $BACKEND in
+      iptables)
+        ip46tables --numeric --list nixos-fw
+        ;;
+      nftables)
+        nft list table inet nixos-fw
+        ;;
+    esac
+  ;;
+  "reset")
+    case $BACKEND in
+      iptables)
+        systemctl restart firewall.service
+        ;;
+      nftables)
+        nft flush set inet nixos-fw "temp-ports"
+        ;;
+    esac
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
diff --git a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.sh b/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.sh
deleted file mode 100755
index a9cb27881573..000000000000
--- a/pkgs/by-name/ni/nixos-firewall-tool/nixos-firewall-tool.sh
+++ /dev/null
@@ -1,91 +0,0 @@
-#!/usr/bin/env bash
-# vim: set tabstop=2 shiftwidth=2 expandtab:
-
-set -euo pipefail
-
-# Detect if iptables or nftables-based firewall is used.
-if [[ -e /etc/systemd/system/firewall.service ]]; then
-  BACKEND=iptables
-elif [[ -e /etc/systemd/system/nftables.service ]]; then
-  BACKEND=nftables
-else
-  echo "nixos-firewall-tool: cannot detect firewall backend" >&2
-  exit 1
-fi
-
-ip46tables() {
-  iptables -w "$@"
-  ip6tables -w "$@"
-}
-
-show_help() {
-  echo "nixos-firewall-tool
-
-A tool to temporarily manipulate the NixOS firewall
-
-Open TCP port:
-  nixos-firewall-tool open tcp 8888
-
-Open UDP port:
-  nixos-firewall-tool open udp 51820
-
-Show all firewall rules:
-  nixos-firewall-tool show
-
-Reset firewall configuration to system settings:
-  nixos-firewall-tool reset"
-}
-
-if [[ -z ${1+x} ]]; then
-  show_help
-  exit 1
-fi
-
-case $1 in
-  "open")
-    if [[ -z ${2+x} ]] || [[ -z ${3+x} ]]; then
-      show_help
-      exit 1
-    fi
-
-    protocol="$2"
-    port="$3"
-
-    case $BACKEND in
-      iptables)
-        ip46tables -I nixos-fw -p "$protocol" --dport "$port" -j nixos-fw-accept
-        ;;
-      nftables)
-        nft add element inet nixos-fw "temp-ports" "{ $protocol . $port }"
-        ;;
-    esac
-  ;;
-  "show")
-    case $BACKEND in
-      iptables)
-        ip46tables --numeric --list nixos-fw
-        ;;
-      nftables)
-        nft list table inet nixos-fw
-        ;;
-    esac
-  ;;
-  "reset")
-    case $BACKEND in
-      iptables)
-        systemctl restart firewall.service
-        ;;
-      nftables)
-        nft flush set inet nixos-fw "temp-ports"
-        ;;
-    esac
-  ;;
-  -h|--help|help)
-    show_help
-    exit 0
-  ;;
-  *)
-    show_help
-    exit 1
-  ;;
-esac
diff --git a/pkgs/by-name/ni/nixos-firewall-tool/package.nix b/pkgs/by-name/ni/nixos-firewall-tool/package.nix
index eb05154124e7..eda737f0f98d 100644
--- a/pkgs/by-name/ni/nixos-firewall-tool/package.nix
+++ b/pkgs/by-name/ni/nixos-firewall-tool/package.nix
@@ -1,17 +1,48 @@
-{ writeShellApplication, lib }:
+{
+  stdenvNoCC,
+  lib,
+  bash,
+  installShellFiles,
+  shellcheck-minimal,
+}:
 
-writeShellApplication {
+stdenvNoCC.mkDerivation rec {
   name = "nixos-firewall-tool";
 
-  text = builtins.readFile ./nixos-firewall-tool.sh;
+  src = lib.fileset.toSource {
+    root = ./.;
+    fileset = lib.fileset.fileFilter (file: !file.hasExt "nix") ./.;
+  };
+
+  strictDeps = true;
+  buildInputs = [ bash ];
+  nativeBuildInputs = [ installShellFiles ];
+
+  postPatch = ''
+    patchShebangs --host nixos-firewall-tool
+  '';
+
+  installPhase = ''
+    installBin nixos-firewall-tool
+  '';
+
+  # Skip shellcheck if GHC is not available, see writeShellApplication.
+  doCheck =
+    lib.meta.availableOn stdenvNoCC.buildPlatform shellcheck-minimal.compiler
+    && (builtins.tryEval shellcheck-minimal.compiler.outPath).success;
+  checkPhase = ''
+    ${lib.getExe shellcheck-minimal} nixos-firewall-tool
+  '';
 
   meta = with lib; {
-    description = "Temporarily manipulate the NixOS firewall";
+    description = "A tool to temporarily manipulate the NixOS firewall";
     license = licenses.mit;
     maintainers = with maintainers; [
       clerie
       rvfg
       garyguo
     ];
+    platforms = platforms.linux;
+    mainProgram = "nixos-firewall-tool";
   };
 }
