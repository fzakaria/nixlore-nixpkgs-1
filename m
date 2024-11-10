From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tree-wide: Indent .bash files like .sh
Date: Sun, 10 Nov 2024 01:05:39 +0000
Message-ID: <354885.patch.106ba63900ed@nixpkgs.nixlore.dev>
In-Reply-To: <354885@nixpkgs.nixlore.dev>
References: <354885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/354885/commits/106ba63900ed5d08c66c796b90f2d76d630625f3
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bootstrap-files/refresh-tarballs.bash     | 86 +++++++++----------
 .../builders/v1/hooks/php-script-utils.bash   |  4 +-
 .../builders/v2/hooks/php-script-utils.bash   |  4 +-
 .../compilers/dotnet/completions/dotnet.bash  |  8 +-
 .../av/update-test-samples.bash               | 46 +++++-----
 5 files changed, 74 insertions(+), 74 deletions(-)

diff --git a/maintainers/scripts/bootstrap-files/refresh-tarballs.bash b/maintainers/scripts/bootstrap-files/refresh-tarballs.bash
index 87731089a9dd..999215622dd2 100755
--- a/maintainers/scripts/bootstrap-files/refresh-tarballs.bash
+++ b/maintainers/scripts/bootstrap-files/refresh-tarballs.bash
@@ -35,15 +35,15 @@ Synopsis:
     This is usually done in the following cases:
 
     1. Single target fix: current bootstrap files for a single target
-       are problematic for some reason (target-specific bug). In this
-       case we can refresh just that target as:
+        are problematic for some reason (target-specific bug). In this
+        case we can refresh just that target as:
 
-       \$ $0 --commit --targets=i686-unknown-linux-gnu
+        \$ $0 --commit --targets=i686-unknown-linux-gnu
 
     2. Routine refresh: all bootstrap files should be refreshed to avoid
-       debugging problems that only occur on very old binaries.
+        debugging problems that only occur on very old binaries.
 
-       \$ $0 --commit --all-targets
+        \$ $0 --commit --all-targets
 
 To get help on uploading refreshed binaries to 'tarballs.nixos.org'
 please have a look at <maintainers/scripts/bootstrap-files/README.md>.
@@ -232,50 +232,50 @@ for target in "${targets[@]}"; do
 # - build time: ${build_time}
 {
 EOF
-      for p in "${outpath}/on-server"/*; do
-          fname=$(basename "$p")
-          fnames+=("$fname")
-          case "$fname" in
-              bootstrap-tools.tar.xz) attr=bootstrapTools ;;
-              busybox) attr=$fname ;;
-              unpack.nar.xz) attr=unpack ;;
-              *) die "Don't know how to map '$fname' to attribute name. Please update me."
-          esac
-
-          executable_arg=
-          executable_nix=
-          if [[ -x "$p" ]]; then
-              executable_arg="--executable"
-              executable_nix="executable = true;"
-          fi
-          unpack_nix=
-          name_nix=
-          if [[ $fname = *.nar.xz ]]; then
-              unpack_nix="unpack = true;"
-              name_nix="name = \"${fname%.nar.xz}\";"
-              sri=$(nar_sri_get "$p" "${fname%.nar.xz}")
-              [[ $? -ne 0 ]] && die "Failed to get hash of '$p'"
-          else
-              sha256=$(nix-prefetch-url $executable_arg --name "$fname" "file://$p")
-              [[ $? -ne 0 ]] && die "Failed to get the hash for '$p'"
-              sri=$(nix-hash --to-sri "sha256:$sha256")
-              [[ $? -ne 0 ]] && die "Failed to convert '$sha256' hash to an SRI form"
-          fi
-
-          # individual file entries
-          cat <<EOF
-  $attr = import <nix/fetchurl.nix> {
+        for p in "${outpath}/on-server"/*; do
+            fname=$(basename "$p")
+            fnames+=("$fname")
+            case "$fname" in
+                bootstrap-tools.tar.xz) attr=bootstrapTools ;;
+                busybox) attr=$fname ;;
+                unpack.nar.xz) attr=unpack ;;
+                *) die "Don't know how to map '$fname' to attribute name. Please update me."
+            esac
+
+            executable_arg=
+            executable_nix=
+            if [[ -x "$p" ]]; then
+                executable_arg="--executable"
+                executable_nix="executable = true;"
+            fi
+            unpack_nix=
+            name_nix=
+            if [[ $fname = *.nar.xz ]]; then
+                unpack_nix="unpack = true;"
+                name_nix="name = \"${fname%.nar.xz}\";"
+                sri=$(nar_sri_get "$p" "${fname%.nar.xz}")
+                [[ $? -ne 0 ]] && die "Failed to get hash of '$p'"
+            else
+                sha256=$(nix-prefetch-url $executable_arg --name "$fname" "file://$p")
+                [[ $? -ne 0 ]] && die "Failed to get the hash for '$p'"
+                sri=$(nix-hash --to-sri "sha256:$sha256")
+                [[ $? -ne 0 ]] && die "Failed to convert '$sha256' hash to an SRI form"
+            fi
+
+            # individual file entries
+            cat <<EOF
+$attr = import <nix/fetchurl.nix> {
     url = "http://tarballs.nixos.org/${s3_prefix}/${nixpkgs_revision}/$fname";
     hash = "${sri}";$(
     [[ -n ${executable_nix} ]] && printf "\n    %s" "${executable_nix}"
     [[ -n ${name_nix} ]]       && printf "\n    %s" "${name_nix}"
     [[ -n ${unpack_nix} ]]     && printf "\n    %s" "${unpack_nix}"
-)
-  };
+    )
+};
 EOF
-      done
-      # footer
-      cat <<EOF
+    done
+    # footer
+    cat <<EOF
 }
 EOF
     } > "${target_file}"
diff --git a/pkgs/build-support/php/builders/v1/hooks/php-script-utils.bash b/pkgs/build-support/php/builders/v1/hooks/php-script-utils.bash
index d1b8a25c949d..82d8aa20bca3 100644
--- a/pkgs/build-support/php/builders/v1/hooks/php-script-utils.bash
+++ b/pkgs/build-support/php/builders/v1/hooks/php-script-utils.bash
@@ -24,9 +24,9 @@ checkComposerValidate() {
     setComposerRootVersion
 
     if [ "1" == "${composerGlobal-}" ]; then
-      global="global";
+        global="global";
     else
-      global="";
+        global="";
     fi
 
     command="composer ${global} validate --strict --quiet --no-interaction --no-check-all --no-check-lock"
diff --git a/pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash b/pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash
index 573b82c2baff..d61e683725da 100644
--- a/pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash
+++ b/pkgs/build-support/php/builders/v2/hooks/php-script-utils.bash
@@ -22,9 +22,9 @@ setComposerEnvVariables() {
 
 checkComposerValidate() {
     if [ "1" == "${composerGlobal-}" ]; then
-      global="global";
+        global="global";
     else
-      global="";
+        global="";
     fi
 
     command="composer ${global} validate --strict --quiet --no-interaction --no-check-all --no-check-lock"
diff --git a/pkgs/development/compilers/dotnet/completions/dotnet.bash b/pkgs/development/compilers/dotnet/completions/dotnet.bash
index 56c599e4358d..3cc4f77f7d8e 100644
--- a/pkgs/development/compilers/dotnet/completions/dotnet.bash
+++ b/pkgs/development/compilers/dotnet/completions/dotnet.bash
@@ -2,12 +2,12 @@
 
 function _dotnet_bash_complete()
 {
-  local cur="${COMP_WORDS[COMP_CWORD]}" IFS=$'\n' # On Windows you may need to use use IFS=$'\r\n'
-  local candidates
+    local cur="${COMP_WORDS[COMP_CWORD]}" IFS=$'\n' # On Windows you may need to use use IFS=$'\r\n'
+    local candidates
 
-  read -d '' -ra candidates < <(dotnet complete --position "${COMP_POINT}" "${COMP_LINE}" 2>/dev/null)
+    read -d '' -ra candidates < <(dotnet complete --position "${COMP_POINT}" "${COMP_LINE}" 2>/dev/null)
 
-  read -d '' -ra COMPREPLY < <(compgen -W "${candidates[*]:-}" -- "$cur")
+    read -d '' -ra COMPREPLY < <(compgen -W "${candidates[*]:-}" -- "$cur")
 }
 
 complete -f -F _dotnet_bash_complete dotnet
diff --git a/pkgs/development/python-modules/av/update-test-samples.bash b/pkgs/development/python-modules/av/update-test-samples.bash
index 5b0b1966d43b..0ec4bdc2479f 100755
--- a/pkgs/development/python-modules/av/update-test-samples.bash
+++ b/pkgs/development/python-modules/av/update-test-samples.bash
@@ -4,8 +4,8 @@ set -o errexit
 set -o nounset
 
 if test "$#" != 1; then
-  printf >&2 'usage: update-test-samples.bash /path/to/PyAV/source\n'
-  exit 2
+    printf >&2 'usage: update-test-samples.bash /path/to/PyAV/source\n'
+    exit 2
 fi
 
 pyav_source=$1
@@ -13,31 +13,31 @@ pyav_source=$1
 exec > "$(dirname "$(readlink -f "$0")")/test-samples.toml"
 
 fetch() {
-  path=$1
-  url=$2
-  prefetch_json=$(nix store prefetch-file --json "${url}")
-  sri_hash=$(jq -r .hash <<< "${prefetch_json}")
-  printf '"%s" = { url = "%s", hash = "%s" }\n' "${path}" "${url}" "${sri_hash}"
+    path=$1
+    url=$2
+    prefetch_json=$(nix store prefetch-file --json "${url}")
+    sri_hash=$(jq -r .hash <<< "${prefetch_json}")
+    printf '"%s" = { url = "%s", hash = "%s" }\n' "${path}" "${url}" "${sri_hash}"
 }
 
 fetch_all() {
-  function=$1
-  base_path=$2
-  base_url=$3
-
-  samples=$(
-    rg \
-      --only-matching \
-      --no-filename \
-      "\\b${function}\\([\"']([^\"']+)[\"']\\)" \
-      --replace '$1' \
-      "${pyav_source}"
-  )
-  unique_samples=$(sort -u <<< "${samples}")
-
-  while IFS= read -r sample; do
+    function=$1
+    base_path=$2
+    base_url=$3
+
+    samples=$(
+        rg \
+            --only-matching \
+            --no-filename \
+            "\\b${function}\\([\"']([^\"']+)[\"']\\)" \
+            --replace '$1' \
+            "${pyav_source}"
+    )
+    unique_samples=$(sort -u <<< "${samples}")
+
+    while IFS= read -r sample; do
     fetch "${base_path}/${sample}" "${base_url}/${sample}"
-  done <<< "${unique_samples}"
+    done <<< "${unique_samples}"
 }
 
 fetch_all fate_suite fate-suite "http://fate.ffmpeg.org/fate-suite"
