From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] nixVersions: Add facilities for granular build
Date: Mon, 25 Nov 2024 15:57:25 +0000
Message-ID: <359030.patch.0dad06e4e283@nixpkgs.nixlore.dev>
In-Reply-To: <359030@nixpkgs.nixlore.dev>
References: <359030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359030/commits/0dad06e4e2837d8f7ecce58974359e85a08da00c
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/granular.md |  11 ++
 pkgs/tools/package-management/nix/update.sh   | 103 ++++++++++++++++++
 2 files changed, 114 insertions(+)
 create mode 100644 pkgs/tools/package-management/nix/granular.md
 create mode 100755 pkgs/tools/package-management/nix/update.sh

diff --git a/pkgs/tools/package-management/nix/granular.md b/pkgs/tools/package-management/nix/granular.md
new file mode 100644
index 000000000000..bf44f5a17ca0
--- /dev/null
+++ b/pkgs/tools/package-management/nix/granular.md
@@ -0,0 +1,11 @@
+# Nix granular build
+
+Nix >=2.26 are built with Meson in a granular manner, with a derivation per component (per library, etc)
+- Dependents only depend on what they need (e.g. Nix CLI users don't need the C API)
+- Matches upstream, improving predictability, and reducing maintenance
+
+`pkgs/tools/package-management/nix/<version>` contains Nix expressions that are copied from the Nixpkgs repository, for valid performance reasons (no IFD).
+Their directory structure is preserved so that the upstream files can be used verbatim.
+
+All path expressions (`./.`, `./data` etc) are consumed through functions that are implemented differently here vs upstream.
+Our implementation here treats all path values as "virtual" paths, so it is ok that they don't point to real locations.
diff --git a/pkgs/tools/package-management/nix/update.sh b/pkgs/tools/package-management/nix/update.sh
new file mode 100755
index 000000000000..2f6aa6f7d86c
--- /dev/null
+++ b/pkgs/tools/package-management/nix/update.sh
@@ -0,0 +1,103 @@
+#!/usr/bin/env nix
+#!nix shell
+#!nix ``nixpkgs/nixos-24.05#nix-prefetch-git``
+#!nix ``nixpkgs/nixos-24.05#bash``
+#!nix --command bash
+
+# This copies the required packaging files from a nix clone, as Nixpkgs can't
+# import from remote sources for valid performance reasons.
+
+set -euo pipefail
+
+set -x
+
+usage() {
+  cat <<EOF
+Usage: $0 subdir [OPTIONS]
+
+Example:
+  $0 2_25
+
+EOF
+}
+
+if [[ $# == 0 ]]; then
+  usage
+  exit 1
+fi
+
+get_tag_refs() {
+  git ls-remote --tags https://github.com/NixOS/nix.git
+}
+get_tags() {
+  get_tag_refs \
+    | sed -n 's^.*refs/tags/\([0-9][0-9.]*\)$^\1^p' \
+    | sort --version-sort \
+    ;
+}
+get_minor_tag() {
+  local version="$(<<<"$1" sed 's/\./\\./g')"
+  get_tags \
+    | grep "^$version." \
+    | tail -n 1 \
+    ;
+}
+dir_to_version() {
+  local dir="$1"
+  echo "${dir//_/.}"
+}
+
+subdir="$1"
+
+cd "$(dirname "${BASH_SOURCE[0]}")"
+
+nixpkgs="$(realpath ../../../../..)"
+
+tag=$(get_minor_tag "$(dir_to_version "$subdir")")
+ref=refs/tags/$tag
+
+mkdir -p "$subdir"
+cd "$subdir"
+
+nix-prefetch-github \
+  --rev $ref \
+  --json \
+  > source.json \
+  NixOS nix
+
+nix="$(
+  nix build \
+    --impure --no-link --print-out-paths \
+    --expr \
+    '{ json }: with import ../../../../.. {}; fetchFromGitHub (builtins.fromJSON json)' \
+    --arg-from-file json source.json \
+    ;
+)";
+
+# check that $nix looks like a Nix checkout
+(
+  set -x
+  [[ -f "$nix/.version" ]]
+  [[ -f "$nix/flake.nix" ]]
+  [[ -d "$nix/src" ]]
+) || {
+  echo "error: The path $nix does not look like it contains the Nix sources."
+  echo "       This script assumes nix and nixpkgs are siblings on your file system."
+  exit 1
+}
+
+mkdir -p packaging
+cp $nix/packaging/components.nix ./packaging/
+(
+  find $nix -name package.nix -mindepth 2
+  echo $nix/packaging/everything.nix
+  echo $nix/.version
+) | while read f; do
+  rel=$(realpath --relative-to $nix $f)
+  reldir=$(dirname $rel)
+  (
+    set -x
+    mkdir -p $reldir
+    cp --no-preserve=mode $nix/$rel $rel
+  )
+done
