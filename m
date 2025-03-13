From: "Wroclaw" <wroclaw223@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nixos-rebuild: use associative array for build method selection
Date: Thu, 13 Mar 2025 11:57:29 +0000
Message-ID: <389487.patch.cd80d10cbdf3@nixpkgs.nixlore.dev>
In-Reply-To: <389487@nixpkgs.nixlore.dev>
References: <389487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/389487/commits/cd80d10cbdf3853ce117e13eceb68ecee1271d1e
X-GitHub-Login: amozeo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

previously flake and buildingFile variables were used
to deduce which method to use
this originally came to that because flake variable
was used to check if script is building flake or module

after introduction of buildingFile variable, some parts got messy,
checking if building flake was with -z $flake,
checking if building module was with -n $flake,
and checking if building by attrset was with -n $buildingFile
don't forget about $noFlake in that mess

using single variable to check which build method to use
between two is fine, but when more methods are added,
in my opinion it's better to use associative array

using it also allows us easily check if user didn't use
arguments from different build methods at the same time
---
 .../linux/nixos-rebuild/nixos-rebuild.sh      | 202 +++++++++++++-----
 1 file changed, 149 insertions(+), 53 deletions(-)

diff --git a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
index 76c4983f68ea..a160e0ac00f1 100755
--- a/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh
@@ -35,10 +35,11 @@ targetHost=
 useSudo=
 noSSHTTY=
 verboseScript=
-noFlake=
 attr=
-buildFile=default.nix
-buildingAttribute=1
+buildFile=
+# keys: module, by-attrset, flake
+declare -A requestedBuildMethods
+declare -A blacklistedBuildMethods
 installBootloader=
 json=
 
@@ -68,8 +69,12 @@ while [ "$#" -gt 0 ]; do
             log "$0: '$i' requires an argument"
             exit 1
         fi
-        buildFile="$1"
-        buildingAttribute=
+        if [ -f "$1" ]; then
+            buildFile="$1"
+        else
+            buildFile="${1%/}/default.nix"
+        fi
+        requestedBuildMethods["by-attrset"]=1
         shift 1
         ;;
       --attr|-A)
@@ -78,7 +83,7 @@ while [ "$#" -gt 0 ]; do
             exit 1
         fi
         attr="$1"
-        buildingAttribute=
+        requestedBuildMethods["by-attrset"]=1
         shift 1
         ;;
       --install-grub)
@@ -178,10 +183,17 @@ while [ "$#" -gt 0 ]; do
         ;;
       --flake)
         flake="$1"
+        requestedBuildMethods["flake"]=1
         shift 1
         ;;
       --no-flake)
-        noFlake=1
+        blacklistedBuildMethods["flake"]=1
+        ;;
+      --no-by-attrset)
+        blacklistedBuildMethods["by-attrset"]=1
+        ;;
+      --no-module)
+        blacklistedBuildMethods["module"]=1
         ;;
       --recreate-lock-file|--no-update-lock-file|--no-write-lock-file|--no-registries|--commit-lock-file)
         lockFlags+=("$i")
@@ -316,7 +328,7 @@ nixBuild() {
             esac
         done
 
-        if [[ -z $buildingAttribute ]]; then
+        if [[ -n "${requestedBuildMethods["by-attrset"]}" ]]; then
             instArgs+=("$buildFile")
         fi
 
@@ -396,16 +408,106 @@ if [[ "$action" = switch || "$action" = boot || "$action" = test ]]; then
     canRun=1
 fi
 
-# Verify that user is not trying to use attribute building and flake
-# at the same time
-if [[ -z $buildingAttribute && -n $flake ]]; then
-    log "error: '--flake' cannot be used with '--file' or '--attr'"
+# Finds a specific file in a directory or its parents
+findInParents() {
+    local dir=$1
+    local filename=$2
+    while [[ ! -f "$dir/$filename" ]] && [[ "$dir" != / ]]; do
+        dir=$(dirname "$dir")
+    done
+    if [[ -f "$dir/$filename" ]]; then
+        echo "$dir/$filename"
+    else
+        return 1
+    fi
+}
+
+# remove blacklisted build methods from requested build methods
+for blacklistedMethod in "${!blacklistedBuildMethods[@]}"; do
+    logVerbose "blacklisting build method: $blacklistedMethod"
+    unset requestedBuildMethods["$blacklistedMethod"]
+done
+
+# If user requested multiple build methods, abort
+if [[ ${#requestedBuildMethods[@]} -gt 1 ]]; then
+    log "error: multiple build methods requested: ${requestedBuildMethods[@]}"
+    exit 1
+fi
+
+findFlake() {
+    # - Hardcoded resolved symlink /etc/nixos/flake.nix
+    if [[ -e /etc/nixos/flake.nix ]]; then
+        resolvedFlake="$(dirname "$(readlink -f /etc/nixos/flake.nix)")"
+        flake=$resolvedFlake
+        return 0
+    fi
+    return 1
+}
+
+findByAttrset() {
+    # - From nixos-system in nix path
+    # - From default.nix up from the current directory
+    # - Hardcoded to /etc/nixos/default.nix
+    if resolvedBuildFile="$(runCmd nix-instantiate --find-file nixos-system 2>/dev/null)"; then
+        buildFile=$resolvedBuildFile
+        return 0
+    elif resolvedBuildFile="$(findInParents "$PWD" default.nix)"; then
+        buildFile=$resolvedBuildFile
+        return 0
+    elif [[ -f "/etc/nixos/default.nix" ]]; then
+        buildFile="/etc/nixos/default.nix"
+        return 0
+    fi
+    return 1
+}
+
+findModule() {
+    # - From NIXOS_CONFIG environment variable
+    # - From nixos-config in nix path
+    if [[ -n $NIXOS_CONFIG ]]; then
+        return 0
+    elif resolvedNixosConfig="$(runCmd nix-instantiate --find-file nixos-config 2>/dev/null)"; then
+        NIXOS_CONFIG=$resolvedNixosConfig
+        return 0
+    fi
+    return 1
+}
+
+# If user didn't request a specific build method, try to find one
+if [[ ${#requestedBuildMethods[@]} -eq 0 ]]; then
+    logVerbose "No build method explicitly requested"
+    if [[ -z "${blacklistedBuildMethods["flake"]}" ]] && findFlake; then
+        requestedBuildMethods["flake"]=1
+        logVerbose "Found flake '$flake'"
+    elif [[ -z "${blacklistedBuildMethods["by-attrset"]}" ]] && findByAttrset; then
+        requestedBuildMethods["by-attrset"]=1
+        logVerbose "Found by-attrset '$buildFile'"
+    elif [[ -z "${blacklistedBuildMethods["module"]}" ]] && findModule; then
+        requestedBuildMethods["module"]=1
+        logVerbose "Found module '$NIXOS_CONFIG'"
+    else
+        log "error: no build method found"
+        exit 1
+    fi
+fi
+
+# find configuration files if not already found
+if [[ -n "${requestedBuildMethods["flake"]}" && -z $flake ]]; then
+    findFlake
+elif [[ -n "${requestedBuildMethods["by-attrset"]}" && -z $buildFile ]]; then
+    findByAttrset
+elif [[ -n "${requestedBuildMethods["module"]}" && -z $NIXOS_CONFIG ]]; then
+    findModule
+fi
+
+if [[ -n "${requestedBuildMethods["by-attrset"]}" && -n $attr && -z $buildFile ]]; then
+    log "error: '--attr' cannot be used without '--file', a 'nixos-system' entry in 'NIX_PATH', or '/etc/nixos/default.nix' existing"
     exit 1
 fi
 
 # If ‘--upgrade’ or `--upgrade-all` is given,
 # run ‘nix-channel --update nixos’.
-if [[ -n $upgrade && -z $_NIXOS_REBUILD_REEXEC && -z $flake ]]; then
+if [[ -z "${requestedBuildMethods["flake"]}" && -n $upgrade && -z $_NIXOS_REBUILD_REEXEC ]]; then
     # If --upgrade-all is passed, or there are other channels that
     # contain a file called ".update-on-nixos-rebuild", update them as
     # well. Also upgrade the nixos channel.
@@ -434,12 +536,6 @@ if [ -z "$_NIXOS_REBUILD_REEXEC" ]; then
     export PATH=@nix@/bin:$PATH
 fi
 
-# Use /etc/nixos/flake.nix if it exists. It can be a symlink to the
-# actual flake.
-if [[ -z $flake && -e /etc/nixos/flake.nix && -z $noFlake ]]; then
-    flake="$(dirname "$(readlink -f /etc/nixos/flake.nix)")"
-fi
-
 tmpDir=$(mktemp -t -d nixos-rebuild.XXXXXX)
 
 if [[ ${#tmpDir} -ge 60 ]]; then
@@ -461,7 +557,7 @@ SSHOPTS="$NIX_SSHOPTS -o ControlMaster=auto -o ControlPath=$tmpDir/ssh-%n -o Con
 
 # For convenience, use the hostname as the default configuration to
 # build from the flake.
-if [[ -n $flake ]]; then
+if [[ -n "${requestedBuildMethods["flake"]}" ]]; then
     if [[ $flake =~ ^(.*)\#([^\#\"]*)$ ]]; then
        flake="${BASH_REMATCH[1]}"
        flakeAttr="${BASH_REMATCH[2]}"
@@ -485,14 +581,14 @@ fi
 
 # Re-execute nixos-rebuild from the Nixpkgs tree.
 if [[ -z $_NIXOS_REBUILD_REEXEC && -n $canRun && -z $fast ]]; then
-    if [[ -z $buildingAttribute ]]; then
+    if [[ -n "${requestedBuildMethods["by-attrset"]}" ]]; then
         p=$(runCmd nix-build --no-out-link "$buildFile" -A "${attr:+$attr.}config.system.build.nixos-rebuild" "${extraBuildFlags[@]}")
         SHOULD_REEXEC=1
-    elif [[ -z $flake ]]; then
+    elif [[ -n "${requestedBuildMethods["module"]}" ]]; then
         if p=$(runCmd nix-build --no-out-link --expr 'with import <nixpkgs/nixos> {}; config.system.build.nixos-rebuild' "${extraBuildFlags[@]}"); then
             SHOULD_REEXEC=1
         fi
-    else
+    else # flake
         runCmd nix "${flakeFlags[@]}" build --out-link "${tmpDir}/nixos-rebuild" "$flake#$flakeAttr.config.system.build.nixos-rebuild" "${extraBuildFlags[@]}" "${lockFlags[@]}"
         if p=$(readlink -e "${tmpDir}/nixos-rebuild"); then
             SHOULD_REEXEC=1
@@ -510,16 +606,16 @@ fi
 
 # Find configuration.nix and open editor instead of building.
 if [ "$action" = edit ]; then
-    if [[ -z $buildingAttribute ]]; then
+    if [[ -n "${requestedBuildMethods["by-attrset"]}" ]]; then
         log "error: '--file' and '--attr' are not supported with 'edit'"
         exit 1
-    elif [[ -z $flake ]]; then
+    elif [[ -n "${requestedBuildMethods["module"]}" ]]; then
         NIXOS_CONFIG=${NIXOS_CONFIG:-$(runCmd nix-instantiate --find-file nixos-config)}
         if [[ -d $NIXOS_CONFIG ]]; then
             NIXOS_CONFIG=$NIXOS_CONFIG/default.nix
         fi
         runCmd exec ${EDITOR:-nano} "$NIXOS_CONFIG"
-    else
+    else # flake
         runCmd exec nix "${flakeFlags[@]}" edit "${lockFlags[@]}" -- "$flake#$flakeAttr"
     fi
     exit 1
@@ -556,7 +652,7 @@ prebuiltNix() {
 getNixDrv() {
     nixDrv=
 
-    if [[ -z $buildingAttribute ]]; then
+    if [[ -n "${requestedBuildMethods["by-attrset"]}" ]]; then
         if nixDrv="$(runCmd nix-instantiate "$buildFile" --add-root "$tmpDir/nix.drv" --indirect -A ${attr:+$attr.}config.nix.package.out "${extraBuildFlags[@]}")"; then return; fi
     fi
     if nixDrv="$(runCmd nix-instantiate '<nixpkgs/nixos>' --add-root "$tmpDir/nix.drv" --indirect -A config.nix.package.out "${extraBuildFlags[@]}")"; then return; fi
@@ -604,7 +700,7 @@ getVersion() {
 }
 
 
-if [[ -n $buildNix && -z $flake ]]; then
+if [[ -n $buildNix && -z "${requestedBuildMethods["flake"]}" ]]; then
     log "building Nix..."
     getNixDrv
     if [ -a "$nixDrv" ]; then
@@ -623,7 +719,7 @@ fi
 
 # Update the version suffix if we're building from Git (so that
 # nixos-version shows something useful).
-if [[ -n $canRun && -z $flake ]]; then
+if [[ -n $canRun && -z "${requestedBuildMethods["flake"]}" ]]; then
     if nixpkgs=$(runCmd nix-instantiate --find-file nixpkgs "${extraBuildFlags[@]}"); then
         suffix=$(getVersion "$nixpkgs" || true)
         if [ -n "$suffix" ]; then
@@ -641,11 +737,11 @@ if [ "$action" = repl ]; then
     # This is a very end user command, implemented using sub-optimal means.
     # You should feel free to improve its behavior, as well as resolve tech
     # debt in "breaking" ways. Humans adapt quite well.
-    if [[ -z $buildingAttribute ]]; then
+    if [[ -n "${requestedBuildMethods["by-attrset"]}" ]]; then
         exec nix repl --file "$buildFile" "$attr" "${extraBuildFlags[@]}"
-    elif [[ -z $flake ]]; then
+    elif [[ -n "${requestedBuildMethods["module"]}" ]]; then
         exec nix repl --file '<nixpkgs/nixos>' "${extraBuildFlags[@]}"
-    else
+    else # flake
         if [[ -n "${lockFlags[0]}" ]]; then
             # nix repl itself does not support locking flags
             log "nixos-rebuild repl does not support locking flags yet"
@@ -795,41 +891,41 @@ fi
 if [ -z "$rollback" ]; then
     log "building the system configuration..."
     if [[ "$action" = switch || "$action" = boot ]]; then
-        if [[ -z $buildingAttribute ]]; then
+        if [[ -n "${requestedBuildMethods["by-attrset"]}" ]]; then
             pathToConfig="$(nixBuild "$buildFile" -A "${attr:+$attr.}config.system.build.toplevel" "${extraBuildFlags[@]}")"
-        elif [[ -z $flake ]]; then
+        elif [[ -n "${requestedBuildMethods["module"]}" ]]; then
             pathToConfig="$(nixBuild '<nixpkgs/nixos>' --no-out-link -A system "${extraBuildFlags[@]}")"
-        else
+        else # flake
             pathToConfig="$(nixFlakeBuild "$flake#$flakeAttr.config.system.build.toplevel" "${extraBuildFlags[@]}" "${lockFlags[@]}")"
         fi
         copyToTarget "$pathToConfig"
         targetHostSudoCmd nix-env -p "$profile" --set "$pathToConfig"
     elif [[ "$action" = test || "$action" = build || "$action" = dry-build || "$action" = dry-activate ]]; then
-        if [[ -z $buildingAttribute ]]; then
+        if [[ -n "${requestedBuildMethods["by-attrset"]}" ]]; then
             pathToConfig="$(nixBuild "$buildFile" -A "${attr:+$attr.}config.system.build.toplevel" "${extraBuildFlags[@]}")"
-        elif [[ -z $flake ]]; then
+        elif [[ -n "${requestedBuildMethods["module"]}" ]]; then
             pathToConfig="$(nixBuild '<nixpkgs/nixos>' -A system -k "${extraBuildFlags[@]}")"
-        else
+        else # flake
             pathToConfig="$(nixFlakeBuild "$flake#$flakeAttr.config.system.build.toplevel" "${extraBuildFlags[@]}" "${lockFlags[@]}")"
         fi
     elif [ "$action" = build-vm ]; then
-        if [[ -z $buildingAttribute ]]; then
+        if [[ -n "${requestedBuildMethods["by-attrset"]}" ]]; then
             pathToConfig="$(nixBuild "$buildFile" -A "${attr:+$attr.}config.system.build.vm" "${extraBuildFlags[@]}")"
-        elif [[ -z $flake ]]; then
+        elif [[ -n "${requestedBuildMethods["module"]}" ]]; then
             pathToConfig="$(nixBuild '<nixpkgs/nixos>' -A vm -k "${extraBuildFlags[@]}")"
-        else
+        else # flake
             pathToConfig="$(nixFlakeBuild "$flake#$flakeAttr.config.system.build.vm" "${extraBuildFlags[@]}" "${lockFlags[@]}")"
         fi
     elif [ "$action" = build-vm-with-bootloader ]; then
-        if [[ -z $buildingAttribute ]]; then
+        if [[ -n "${requestedBuildMethods["by-attrset"]}" ]]; then
             pathToConfig="$(nixBuild "$buildFile" -A "${attr:+$attr.}config.system.build.vmWithBootLoader" "${extraBuildFlags[@]}")"
-        elif [[ -z $flake ]]; then
+        elif [[ -n "${requestedBuildMethods["module"]}" ]]; then
             pathToConfig="$(nixBuild '<nixpkgs/nixos>' -A vmWithBootLoader -k "${extraBuildFlags[@]}")"
-        else
+        else # flake
             pathToConfig="$(nixFlakeBuild "$flake#$flakeAttr.config.system.build.vmWithBootLoader" "${extraBuildFlags[@]}" "${lockFlags[@]}")"
         fi
     elif [ "$action" = build-image ]; then
-        if [[ -z $buildingAttribute ]]; then
+        if [[ -n "${requestedBuildMethods["by-attrset"]}" ]]; then
             variants="$(
                 runCmd nix-instantiate --eval --strict --json --expr \
                 "let
@@ -838,13 +934,13 @@ if [ -z "$rollback" ]; then
                 in builtins.attrNames set.${attr:+$attr.}config.system.build.images" \
                 "${extraBuildFlags[@]}"
             )"
-        elif [[ -z $flake ]]; then
+        elif [[ -n "${requestedBuildMethods["module"]}" ]]; then
             variants="$(
                 runCmd nix-instantiate --eval --strict --json --expr \
                 "with import <nixpkgs/nixos> {}; builtins.attrNames config.system.build.images" \
                 "${extraBuildFlags[@]}"
             )"
-        else
+        else # flake
             variants="$(
                 runCmd nix "${flakeFlags[@]}" eval --json \
                 "$flake#$flakeAttr.config.system.build.images" \
@@ -857,7 +953,7 @@ if [ -z "$rollback" ]; then
             exit 1
         fi
 
-        if [[ -z $buildingAttribute ]]; then
+        if [[ -n "${requestedBuildMethods["by-attrset"]}" ]]; then
             imageName="$(
                 runCmd nix-instantiate --eval --strict --json --expr \
                 "let
@@ -867,14 +963,14 @@ if [ -z "$rollback" ]; then
                 "${extraBuildFlags[@]}" \
                 | jq -r .
             )"
-        elif [[ -z $flake ]]; then
+        elif [[ -n "${requestedBuildMethods["module"]}" ]]; then
             imageName="$(
                 runCmd nix-instantiate --eval --strict --json --expr \
                 "with import <nixpkgs/nixos> {}; config.system.build.images.$imageVariant.passthru.filePath" \
                 "${extraBuildFlags[@]}" \
                 | jq -r .
             )"
-        else
+        else # flake
             imageName="$(
                 runCmd nix "${flakeFlags[@]}" eval --raw \
                 "$flake#$flakeAttr.config.system.build.images.$imageVariant.passthru.filePath" \
@@ -882,11 +978,11 @@ if [ -z "$rollback" ]; then
             )"
         fi
 
-        if [[ -z $buildingAttribute ]]; then
+        if [[ -n "${requestedBuildMethods["by-attrset"]}" ]]; then
             pathToConfig="$(nixBuild $buildFile -A "${attr:+$attr.}config.system.build.images.${imageVariant}" "${extraBuildFlags[@]}")"
-        elif [[ -z $flake ]]; then
+        elif [[ -n "${requestedBuildMethods["module"]}" ]]; then
             pathToConfig="$(nixBuild '<nixpkgs/nixos>' -A config.system.build.images.${imageVariant} -k "${extraBuildFlags[@]}")"
-        else
+        else # flake
             pathToConfig="$(nixFlakeBuild "$flake#$flakeAttr.config.system.build.images.${imageVariant}" "${extraBuildFlags[@]}" "${lockFlags[@]}")"
         fi
     else
