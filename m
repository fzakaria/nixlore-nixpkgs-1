From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] nixos-rebuild: use bash tests everywhere
Date: Thu, 26 Dec 2024 15:43:10 +0000
Message-ID: <368364.patch.907847da93f2@nixpkgs.nixlore.dev>
In-Reply-To: <368364@nixpkgs.nixlore.dev>
References: <368364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368364/commits/907847da93f22844d882c08362f657a7f27906c4
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simplify the script by only using Bash tests instead of a mixture
of bash [[ ]] and POSIX [ ] tests.

In general, Bash tests are a safer superset as they have less variable
escaping issues (eg: [[ -z $foo ]] is fine).
---
 .../by-name/ni/nixos-rebuild/nixos-rebuild.sh | 104 +++++++++---------
 1 file changed, 52 insertions(+), 52 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild/nixos-rebuild.sh b/pkgs/by-name/ni/nixos-rebuild/nixos-rebuild.sh
index 23e5c8c8972d..0aa2c73efbfa 100755
--- a/pkgs/by-name/ni/nixos-rebuild/nixos-rebuild.sh
+++ b/pkgs/by-name/ni/nixos-rebuild/nixos-rebuild.sh
@@ -1,7 +1,7 @@
 #! @runtimeShell@
 # shellcheck shell=bash
 
-if [ -x "@runtimeShell@" ]; then export SHELL="@runtimeShell@"; fi
+if [[ -x "@runtimeShell@" ]]; then export SHELL="@runtimeShell@"; fi
 
 set -e
 set -o pipefail
@@ -46,7 +46,7 @@ log() {
     echo "$@" >&2
 }
 
-while [ "$#" -gt 0 ]; do
+while [[ "$#" -gt 0 ]]; do
     i="$1"
     shift 1
     case "$i" in
@@ -54,17 +54,17 @@ while [ "$#" -gt 0 ]; do
         showSyntax
         ;;
     switch | boot | test | build | edit | repl | dry-build | dry-run | dry-activate | build-vm | build-vm-with-bootloader | build-image | list-generations)
-        if [ "$i" = dry-run ]; then i=dry-build; fi
-        if [ "$i" = list-generations ]; then
+        if [[ "$i" = dry-run ]]; then i=dry-build; fi
+        if [[ "$i" = list-generations ]]; then
             buildNix=
             fast=1
         fi
         # exactly one action mandatory, bail out if multiple are given
-        if [ -n "$action" ]; then showSyntax; fi
+        if [[ -n "$action" ]]; then showSyntax; fi
         action="$i"
         ;;
     --file | -f)
-        if [ -z "$1" ]; then
+        if [[ -z "$1" ]]; then
             log "$0: '$i' requires an argument"
             exit 1
         fi
@@ -73,7 +73,7 @@ while [ "$#" -gt 0 ]; do
         shift 1
         ;;
     --attr | -A)
-        if [ -z "$1" ]; then
+        if [[ -z "$1" ]]; then
             log "$0: '$i' requires an argument"
             exit 1
         fi
@@ -140,18 +140,18 @@ while [ "$#" -gt 0 ]; do
         fast=1
         ;;
     --profile-name | -p)
-        if [ -z "$1" ]; then
+        if [[ -z "$1" ]]; then
             log "$0: ‘--profile-name’ requires an argument"
             exit 1
         fi
-        if [ "$1" != system ]; then
+        if [[ "$1" != system ]]; then
             profile="/nix/var/nix/profiles/system-profiles/$1"
             (umask 022 && mkdir -p "$(dirname "$profile")")
         fi
         shift 1
         ;;
     --specialisation | -c)
-        if [ -z "$1" ]; then
+        if [[ -z "$1" ]]; then
             log "$0: ‘--specialisation’ requires an argument"
             exit 1
         fi
@@ -159,7 +159,7 @@ while [ "$#" -gt 0 ]; do
         shift 1
         ;;
     --image-variant)
-        if [ -z "$1" ]; then
+        if [[ -z "$1" ]]; then
             log "$0: ‘--image-variant’ requires an argument"
             exit 1
         fi
@@ -214,7 +214,7 @@ done
 
 # log the given argument to stderr if verbose mode is on
 logVerbose() {
-    if [ -n "$verboseScript" ]; then
+    if [[ -n "$verboseScript" ]]; then
         echo "$@" >&2
     fi
 }
@@ -233,9 +233,9 @@ buildHostCmd() {
         c=()
     fi
 
-    if [ -z "$buildHost" ]; then
+    if [[ -z "$buildHost" ]]; then
         runCmd "$@"
-    elif [ -n "$remoteNix" ]; then
+    elif [[ -n "$remoteNix" ]]; then
         runCmd ssh $SSHOPTS "$buildHost" "${c[@]}" env PATH="$remoteNix":'$PATH' "$@"
     else
         runCmd ssh $SSHOPTS "$buildHost" "${c[@]}" "$@"
@@ -250,7 +250,7 @@ targetHostCmd() {
         c=()
     fi
 
-    if [ -z "$targetHost" ]; then
+    if [[ -z "$targetHost" ]]; then
         runCmd "${c[@]}" "$@"
     else
         runCmd ssh $SSHOPTS "$targetHost" "${c[@]}" "$@"
@@ -263,7 +263,7 @@ targetHostSudoCmd() {
         t="-t"
     fi
 
-    if [ -n "$remoteSudo" ]; then
+    if [[ -n "$remoteSudo" ]]; then
         useSudo=1 SSHOPTS="$SSHOPTS $t" targetHostCmd "$@"
     else
         # While a tty might not be necessary, we apply it to be consistent with
@@ -274,11 +274,11 @@ targetHostSudoCmd() {
 }
 
 copyToTarget() {
-    if ! [ "$targetHost" = "$buildHost" ]; then
-        if [ -z "$targetHost" ]; then
+    if ! [[ "$targetHost" = "$buildHost" ]]; then
+        if [[ -z "$targetHost" ]]; then
             logVerbose "Running nix-copy-closure with these NIX_SSHOPTS: $SSHOPTS"
             NIX_SSHOPTS=$SSHOPTS runCmd nix-copy-closure "${copyFlags[@]}" --from "$buildHost" "$1"
-        elif [ -z "$buildHost" ]; then
+        elif [[ -z "$buildHost" ]]; then
             logVerbose "Running nix-copy-closure with these NIX_SSHOPTS: $SSHOPTS"
             NIX_SSHOPTS=$SSHOPTS runCmd nix-copy-closure "${copyFlags[@]}" --to "$targetHost" "$1"
         else
@@ -289,7 +289,7 @@ copyToTarget() {
 
 nixBuild() {
     logVerbose "Building in legacy (non-flake) mode."
-    if [ -z "$buildHost" ]; then
+    if [[ -z "$buildHost" ]]; then
         logVerbose "No --build-host given, running nix-build locally"
         runCmd nix-build "$@"
     else
@@ -298,7 +298,7 @@ nixBuild() {
         local buildArgs=()
         local drv=
 
-        while [ "$#" -gt 0 ]; do
+        while [[ "$#" -gt 0 ]]; do
             local i="$1"
             shift 1
             case "$i" in
@@ -331,7 +331,7 @@ nixBuild() {
         fi
 
         drv="$(runCmd nix-instantiate "${instArgs[@]}" "${extraBuildFlags[@]}")"
-        if [ -a "$drv" ]; then
+        if [[ -e "$drv" ]]; then
             logVerbose "Running nix-copy-closure with these NIX_SSHOPTS: $SSHOPTS"
             NIX_SSHOPTS=$SSHOPTS runCmd nix-copy-closure --to "$buildHost" "$drv"
             buildHostCmd nix-store -r "$drv" "${buildArgs[@]}"
@@ -347,7 +347,7 @@ nixFlakeBuild() {
     if [[ -z "$buildHost" && -z "$targetHost" && "$action" != switch && "$action" != boot && "$action" != test && "$action" != dry-activate ]]; then
         runCmd nix "${flakeFlags[@]}" build "$@"
         readlink -f ./result
-    elif [ -z "$buildHost" ]; then
+    elif [[ -z "$buildHost" ]]; then
         runCmd nix "${flakeFlags[@]}" build "$@" --out-link "${tmpDir}/result"
         readlink -f "${tmpDir}/result"
     else
@@ -357,7 +357,7 @@ nixFlakeBuild() {
         local buildArgs=()
         local drv=
 
-        while [ "$#" -gt 0 ]; do
+        while [[ "$#" -gt 0 ]]; do
             local i="$1"
             shift 1
             case "$i" in
@@ -385,7 +385,7 @@ nixFlakeBuild() {
         done
 
         drv="$(runCmd nix "${flakeFlags[@]}" eval --raw "${attr}.drvPath" "${evalArgs[@]}" "${extraBuildFlags[@]}")"
-        if [ -a "$drv" ]; then
+        if [[ -e "$drv" ]]; then
             logVerbose "Running nix with these NIX_SSHOPTS: $SSHOPTS"
             NIX_SSHOPTS=$SSHOPTS runCmd nix "${flakeFlags[@]}" copy "${copyFlags[@]}" --derivation --to "ssh://$buildHost" "$drv"
             buildHostCmd nix-store -r "$drv" "${buildArgs[@]}"
@@ -396,7 +396,7 @@ nixFlakeBuild() {
     fi
 }
 
-if [ -z "$action" ]; then showSyntax; fi
+if [[ -z "$action" ]]; then showSyntax; fi
 
 # Only run shell scripts from the Nixpkgs tree if the action is
 # "switch", "boot", or "test". With other actions (such as "build"),
@@ -427,7 +427,7 @@ if [[ -n $upgrade && -z $_NIXOS_REBUILD_REEXEC && -z $flake ]]; then
 
         if [[ "$channel_name" == "nixos" ]]; then
             runCmd nix-channel --update "$channel_name"
-        elif [ -e "$channelpath/.update-on-nixos-rebuild" ]; then
+        elif [[ -e "$channelpath/.update-on-nixos-rebuild" ]]; then
             runCmd nix-channel --update "$channel_name"
         elif [[ -n $upgrade_all ]]; then
             runCmd nix-channel --update "$channel_name"
@@ -442,7 +442,7 @@ fi
 # amd64 system the user has an i686 Nix package in her PATH, then we
 # would silently downgrade the whole system to be i686 NixOS on the
 # next reboot.
-if [ -z "$_NIXOS_REBUILD_REEXEC" ]; then
+if [[ -z "$_NIXOS_REBUILD_REEXEC" ]]; then
     export PATH=@nix@/bin:$PATH
 fi
 
@@ -520,7 +520,7 @@ if [[ -z $_NIXOS_REBUILD_REEXEC && -n $canRun && -z $fast ]]; then
 fi
 
 # Find configuration.nix and open editor instead of building.
-if [ "$action" = edit ]; then
+if [[ "$action" = edit ]]; then
     if [[ -z $buildingAttribute ]]; then
         log "error: '--file' and '--attr' are not supported with 'edit'"
         exit 1
@@ -552,7 +552,7 @@ nixSystem() {
 
 prebuiltNix() {
     machine="$1"
-    if [ "$machine" = x86_64 ]; then
+    if [[ "$machine" = x86_64 ]]; then
         echo @nix_x86_64_linux@
     elif [[ "$machine" =~ i.86 ]]; then
         echo @nix_i686_linux@
@@ -581,8 +581,8 @@ getNixDrv() {
         log "warning: don't know how to get latest Nix"
     fi
     # Older version of nix-store -r don't support --add-root.
-    [ -e "$tmpDir/nix" ] || ln -sf "$nixStorePath" "$tmpDir/nix"
-    if [ -n "$buildHost" ]; then
+    [[ -e "$tmpDir/nix" ]] || ln -sf "$nixStorePath" "$tmpDir/nix"
+    if [[ -n "$buildHost" ]]; then
         remoteNixStorePath="$(runCmd prebuiltNix "$(buildHostCmd uname -m)")"
         remoteNix="$remoteNixStorePath/bin"
         if ! buildHostCmd nix-store -r "$remoteNixStorePath" \
@@ -597,8 +597,8 @@ getVersion() {
     local dir="$1"
     local rev=
     local gitDir="$dir/.git"
-    if [ -e "$gitDir" ]; then
-        if [ -z "$(type -P git)" ]; then
+    if [[ -e "$gitDir" ]]; then
+        if [[ -z "$(type -P git)" ]]; then
             echo "warning: Git not found; cannot figure out revision of $dir" >&2
             return
         fi
@@ -609,7 +609,7 @@ getVersion() {
         fi
     fi
 
-    if [ -n "$rev" ]; then
+    if [[ -n "$rev" ]]; then
         echo ".git.$rev"
     fi
 }
@@ -617,9 +617,9 @@ getVersion() {
 if [[ -n $buildNix && -z $flake ]]; then
     log "building Nix..."
     getNixDrv
-    if [ -a "$nixDrv" ]; then
+    if [[ -e "$nixDrv" ]]; then
         nix-store -r "$nixDrv"'!'"out" --add-root "$tmpDir/nix" --indirect >/dev/null
-        if [ -n "$buildHost" ]; then
+        if [[ -n "$buildHost" ]]; then
             nix-copy-closure "${copyFlags[@]}" --to "$buildHost" "$nixDrv"
             # The nix build produces multiple outputs, we add them all to the remote path
             for p in $(buildHostCmd nix-store -r "$(readlink "$nixDrv")" "${buildArgs[@]}"); do
@@ -635,17 +635,17 @@ fi
 if [[ -n $canRun && -z $flake ]]; then
     if nixpkgs=$(runCmd nix-instantiate --find-file nixpkgs "${extraBuildFlags[@]}"); then
         suffix=$(getVersion "$nixpkgs" || true)
-        if [ -n "$suffix" ]; then
+        if [[ -n "$suffix" ]]; then
             echo -n "$suffix" >"$nixpkgs/.version-suffix" || true
         fi
     fi
 fi
 
-if [ "$action" = dry-build ]; then
+if [[ "$action" = dry-build ]]; then
     extraBuildFlags+=(--dry-run)
 fi
 
-if [ "$action" = repl ]; then
+if [[ "$action" = repl ]]; then
     # This is a very end user command, implemented using sub-optimal means.
     # You should feel free to improve its behavior, as well as resolve tech
     # debt in "breaking" ways. Humans adapt quite well.
@@ -716,8 +716,8 @@ if [ "$action" = repl ]; then
     fi
 fi
 
-if [ "$action" = list-generations ]; then
-    if [ ! -L "$profile" ]; then
+if [[ "$action" = list-generations ]]; then
+    if [[ ! -L "$profile" ]]; then
         log "No profile \`$(basename "$profile")' found"
         exit 1
     fi
@@ -741,7 +741,7 @@ if [ "$action" = list-generations ]; then
         # Old nixos-version output ignored unknown flags and just printed the version
         # therefore the following workaround is done not to show the default output
         nixos_version_default="$("$generation_dir/sw/bin/nixos-version")"
-        if [ "$configurationRevision" == "$nixos_version_default" ]; then
+        if [[ "$configurationRevision" == "$nixos_version_default" ]]; then
             configurationRevision=""
         fi
 
@@ -754,7 +754,7 @@ if [ "$action" = list-generations ]; then
 
         specialisations="$(jq --compact-output --null-input '$ARGS.positional' --args -- "${specialisation_list[@]}")"
 
-        if [ "$(basename "$generation_dir")" = "$(readlink "$profile")" ]; then
+        if [[ "$(basename "$generation_dir")" = "$(readlink "$profile")" ]]; then
             current_generation_tag="true"
         else
             current_generation_tag="false"
@@ -782,7 +782,7 @@ EOF
         while read -r generation_dir; do
             describe_generation "$generation_dir"
         done |
-        if [ -z "$json" ]; then
+        if [[ -z "$json" ]]; then
             jq --slurp -r '.[] | [
                     ([.generation, (if .current == true then "current" else "" end)] | join(" ")),
                     (.date | fromdate | strflocaltime("%Y-%m-%d %H:%M:%S")),
@@ -799,7 +799,7 @@ fi
 # Either upgrade the configuration in the system profile (for "switch"
 # or "boot"), or just build it and create a symlink "result" in the
 # current directory (for "build" and "test").
-if [ -z "$rollback" ]; then
+if [[ -z "$rollback" ]]; then
     log "building the system configuration..."
     if [[ "$action" = switch || "$action" = boot ]]; then
         if [[ -z $buildingAttribute ]]; then
@@ -819,7 +819,7 @@ if [ -z "$rollback" ]; then
         else
             pathToConfig="$(nixFlakeBuild "$flake#$flakeAttr.config.system.build.toplevel" "${extraBuildFlags[@]}" "${lockFlags[@]}")"
         fi
-    elif [ "$action" = build-vm ]; then
+    elif [[ "$action" = build-vm ]]; then
         if [[ -z $buildingAttribute ]]; then
             pathToConfig="$(nixBuild $buildFile -A "${attr:+$attr.}config.system.build.vm" "${extraBuildFlags[@]}")"
         elif [[ -z $flake ]]; then
@@ -827,7 +827,7 @@ if [ -z "$rollback" ]; then
         else
             pathToConfig="$(nixFlakeBuild "$flake#$flakeAttr.config.system.build.vm" "${extraBuildFlags[@]}" "${lockFlags[@]}")"
         fi
-    elif [ "$action" = build-vm-with-bootloader ]; then
+    elif [[ "$action" = build-vm-with-bootloader ]]; then
         if [[ -z $buildingAttribute ]]; then
             pathToConfig="$(nixBuild $buildFile -A "${attr:+$attr.}config.system.build.vmWithBootLoader" "${extraBuildFlags[@]}")"
         elif [[ -z $flake ]]; then
@@ -835,7 +835,7 @@ if [ -z "$rollback" ]; then
         else
             pathToConfig="$(nixFlakeBuild "$flake#$flakeAttr.config.system.build.vmWithBootLoader" "${extraBuildFlags[@]}" "${lockFlags[@]}")"
         fi
-    elif [ "$action" = build-image ]; then
+    elif [[ "$action" = build-image ]]; then
         if [[ -z $buildingAttribute ]]; then
             variants="$(
                 runCmd nix-instantiate --eval --strict --json --expr \
@@ -879,7 +879,7 @@ if [ -z "$rollback" ]; then
     if ! [[ "$action" = switch || "$action" = boot ]]; then
         copyToTarget "$pathToConfig"
     fi
-else # [ -n "$rollback" ]
+else # [[ -n "$rollback" ]]
     if [[ "$action" = switch || "$action" = boot ]]; then
         targetHostSudoCmd nix-env --rollback -p "$profile"
         pathToConfig="$profile"
@@ -889,7 +889,7 @@ else # [ -n "$rollback" ]
                 sed -n '/current/ {g; p;}; s/ *\([0-9]*\).*/\1/; h'
         )
         pathToConfig="$profile"-${systemNumber}-link
-        if [ -z "$targetHost" ]; then
+        if [[ -z "$targetHost" ]]; then
             ln -sT "$pathToConfig" ./result
         fi
     else
@@ -940,7 +940,7 @@ if [[ "$action" = switch || "$action" = boot || "$action" = test || "$action" =
     else
         cmd+=("$pathToConfig/specialisation/$specialisation/bin/switch-to-configuration")
 
-        if [ -z "$targetHost" ]; then
+        if [[ -z "$targetHost" ]]; then
             specialisationExists=$(test -f "${cmd[-1]}")
         else
             specialisationExists=$(targetHostCmd test -f "${cmd[-1]}")
