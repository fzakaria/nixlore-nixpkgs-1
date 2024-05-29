From: "Zhong Jianxin" <azuwis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos-option: Support flake
Date: Wed, 29 May 2024 14:54:27 +0000
Message-ID: <315654.patch.1bd0fb37624c@nixpkgs.nixlore.dev>
In-Reply-To: <315654@nixpkgs.nixlore.dev>
References: <315654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315654/commits/1bd0fb37624cc63976e8421a7d2102807f15b366
X-GitHub-Login: azuwis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/nix/nixos-option/nixos-option.sh | 26 +++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/pkgs/tools/nix/nixos-option/nixos-option.sh b/pkgs/tools/nix/nixos-option/nixos-option.sh
index 36dc394843b3..67bb136678ae 100644
--- a/pkgs/tools/nix/nixos-option/nixos-option.sh
+++ b/pkgs/tools/nix/nixos-option/nixos-option.sh
@@ -4,6 +4,7 @@ set -eou pipefail
 recursive=false
 positional_args=()
 nix_args=()
+flake=""
 
 while [[ $# -gt 0 ]]; do
   case "$1" in
@@ -21,6 +22,11 @@ while [[ $# -gt 0 ]]; do
       shift 2
       ;;
 
+    -F|--flake)
+      flake=$2
+      shift 2
+      ;;
+
     --show-trace)
       nix_args+=("$1")
       shift
@@ -38,6 +44,26 @@ while [[ $# -gt 0 ]]; do
   esac
 done
 
+if [ -z "$flake" ] && [ -e /etc/nixos/flake.nix ]; then
+  flake="$(dirname "$(readlink -f /etc/nixos/flake.nix)")"
+fi
+if [ -n "$flake" ]; then
+  if [[ $flake =~ ^(.*)\#([^\#\"]*)$ ]]; then
+    flake="${BASH_REMATCH[1]}"
+    flakeAttr="${BASH_REMATCH[2]}"
+  fi
+  if [ -z "${flakeAttr:-}" ]; then
+    hostname=$(hostname)
+    if [ -z "${hostname:-}" ]; then
+      hostname=default
+    fi
+    flakeAttr="nixosConfigurations.\"$hostname\""
+  else
+    flakeAttr="nixosConfigurations.\"$flakeAttr\""
+  fi
+  nix_args+=(--arg nixos "(builtins.getFlake \"$flake\").$flakeAttr")
+fi
+
 case ${#positional_args[@]} in
   0) path= ;;
   1) path="${positional_args[0]}" ;;
