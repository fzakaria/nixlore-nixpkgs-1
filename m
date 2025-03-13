From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] nixos-rebuild: deprecate default.nix in by-attrset build method for system.nix
Date: Thu, 13 Mar 2025 11:57:30 +0000
Message-ID: <389487.patch.464a11d48f87@nixpkgs.nixlore.dev>
In-Reply-To: <389487@nixpkgs.nixlore.dev>
References: <389487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389487/commits/464a11d48f8789f784a84915a5c8cfb30478e1b9
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../linux/nixos-rebuild/nixos-rebuild.sh        | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index a160e0ac00f1..ac18ec8a50f6 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -71,8 +71,11 @@ while [ "$#" -gt 0 ]; do
         fi
         if [ -f "$1" ]; then
             buildFile="$1"
-        else
+        elif [ -f "$1/default.nix" ]; then
+            log "$0: warning: in future release, system.nix will be used when directory is given instead of default.nix"
             buildFile="${1%/}/default.nix"
+        else
+            buildFile="${1%/}/system.nix"
         fi
         requestedBuildMethods["by-attrset"]=1
         shift 1
@@ -448,15 +451,25 @@ findByAttrset() {
     # - From nixos-system in nix path
     # - From default.nix up from the current directory
     # - Hardcoded to /etc/nixos/default.nix
+    # - From system.nix in the current directory
+    # - Hardcoded to /etc/nixos/system.nix
     if resolvedBuildFile="$(runCmd nix-instantiate --find-file nixos-system 2>/dev/null)"; then
         buildFile=$resolvedBuildFile
         return 0
     elif resolvedBuildFile="$(findInParents "$PWD" default.nix)"; then
+        log "$0: warning: in future release, system.nix will be used instead of default.nix"
         buildFile=$resolvedBuildFile
         return 0
     elif [[ -f "/etc/nixos/default.nix" ]]; then
+        log "$0: warning: in future release, /etc/nixos/system.nix will be used instead of /etc/nixos/default.nix"
         buildFile="/etc/nixos/default.nix"
         return 0
+    elif resolvedBuildFile="$(findInParents "$PWD" system.nix)"; then
+        buildFile=$resolvedBuildFile
+        return 0
+    elif [[ -f "/etc/nixos/system.nix" ]]; then
+        buildFile="/etc/nixos/system.nix"
+        return 0
     fi
     return 1
 }
@@ -501,7 +514,7 @@ elif [[ -n "${requestedBuildMethods["module"]}" && -z $NIXOS_CONFIG ]]; then
 fi
 
 if [[ -n "${requestedBuildMethods["by-attrset"]}" && -n $attr && -z $buildFile ]]; then
-    log "error: '--attr' cannot be used without '--file', a 'nixos-system' entry in 'NIX_PATH', or '/etc/nixos/default.nix' existing"
+    log "error: '--attr' cannot be used without '--file', a 'nixos-system' entry in 'NIX_PATH', or '/etc/nixos/system.nix' existing"
     exit 1
 fi
 
