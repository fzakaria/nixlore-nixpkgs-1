From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] workflows/check-bash-scripts: init
Date: Sun, 03 Nov 2024 20:36:58 +0000
Message-ID: <353490.patch.096a3e4da75a@nixpkgs.nixlore.dev>
In-Reply-To: <353490@nixpkgs.nixlore.dev>
References: <353490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/353490/commits/096a3e4da75aaa38648cf665e026453ec4a34106
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Make sure that once files pass shellcheck linting, they will not be
messed up again.

Works similar to the check-nix-format workflow in that it allows a
transition period for non-conforming files on the target branch.
---
 .github/workflows/check-bash-scripts.yml      | 90 +++++++++++++++++++
 .github/workflows/check-shell.yml             |  6 +-
 .shellcheckrc                                 |  8 ++
 .../rust/hooks/cargo-build-hook.sh            |  5 +-
 .../rust/hooks/cargo-check-hook.sh            |  5 +-
 .../rust/hooks/cargo-nextest-hook.sh          |  5 +-
 .../rust/hooks/maturin-build-hook.sh          |  3 +-
 .../rust/hooks/rust-bindgen-hook.sh           |  3 +
 .../setup-hooks/multiple-outputs.sh           | 10 +++
 pkgs/by-name/ca/cargo-tauri/hook.sh           |  3 +-
 .../tools/build-managers/gn/setup-hook.sh     |  4 +-
 .../extra-cmake-modules/ecm-hook.sh           |  5 +-
 pkgs/os-specific/bsd/setup-hook.sh            |  3 +-
 pkgs/stdenv/generic/default.nix               |  1 +
 pkgs/stdenv/generic/setup.sh                  |  4 +-
 pkgs/stdenv/generic/stdenv.sh                 | 63 +++++++++++++
 shell.nix                                     |  2 +
 17 files changed, 205 insertions(+), 15 deletions(-)
 create mode 100644 .github/workflows/check-bash-scripts.yml
 create mode 100644 .shellcheckrc
 create mode 100644 pkgs/stdenv/generic/stdenv.sh

diff --git a/.github/workflows/check-bash-scripts.yml b/.github/workflows/check-bash-scripts.yml
new file mode 100644
index 000000000000..7ba524c134df
--- /dev/null
+++ b/.github/workflows/check-bash-scripts.yml
@@ -0,0 +1,90 @@
+# This file was copied from check-nix-format.yml for the logic to apply
+# this only to those files which are already conforming on the target branch.
+name: Check that shell scripts are shellcheck-ed
+
+on:
+  pull_request_target:
+    # See the comment at the same location in ./nixpkgs-vet.yml
+    types: [opened, synchronize, reopened, edited]
+permissions:
+  contents: read
+
+jobs:
+  nixos:
+    name: shell-check
+    runs-on: ubuntu-latest
+    if: "!contains(github.event.pull_request.title, '[skip treewide]')"
+    steps:
+      - uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
+        with:
+          # pull_request_target checks out the base branch by default
+          ref: refs/pull/${{ github.event.pull_request.number }}/merge
+          # Fetches the merge commit and its parents
+          fetch-depth: 2
+      - name: Checking out base branch
+        run: |
+          base=$(mktemp -d)
+          baseRev=$(git rev-parse HEAD^1)
+          git worktree add "$base" "$baseRev"
+          echo "baseRev=$baseRev" >> "$GITHUB_ENV"
+          echo "base=$base" >> "$GITHUB_ENV"
+      - name: Get Nixpkgs revision for shellcheck
+        run: |
+          # Pin to a commit from nixpkgs-unstable to avoid e.g. building shellcheck
+          # from staging.
+          # This should not be a URL, because it would allow PRs to run arbitrary code in CI!
+          rev=$(jq -r .rev ci/pinned-nixpkgs.json)
+          echo "url=https://github.com/NixOS/nixpkgs/archive/$rev.tar.gz" >> "$GITHUB_ENV"
+      - uses: cachix/install-nix-action@08dcb3a5e62fa31e2da3d490afc4176ef55ecd72 # v30
+        with:
+          # explicitly enable sandbox
+          extra_nix_config: sandbox = true
+          nix_path: nixpkgs=${{ env.url }}
+      - name: Install shellcheck
+        run: "nix-env -f '<nixpkgs>' -iAP shellcheck"
+      - name: Check that shell scripts are conforming
+        run: |
+          shellcheckFiles=()
+
+          # TODO: Make this more parallel
+
+          # Loop through all .sh files touched by the PR
+          while readarray -d '' -n 2 entry && (( ${#entry[@]} != 0 )); do
+            type=${entry[0]}
+            file=${entry[1]}
+            case $type in
+              A*)
+                source=""
+                dest=$file
+                ;;
+              M*)
+                source=$file
+                dest=$file
+                ;;
+              C*|R*)
+                source=$file
+                read -r -d '' dest
+                ;;
+              *)
+                echo "Ignoring file $file with type $type"
+                continue
+            esac
+
+            # Ignore files that weren't already shellcheck-ed
+            if [[ -n "$source" ]] && ! shellcheck ${{ env.base }}/"$source" >/dev/null; then
+              echo "Ignoring file $file because it's not shellcheck-ed in the base commit"
+            elif ! shellcheck "$dest"; then
+              shellcheckFiles+=("$dest")
+            fi
+          done < <(git diff -z --name-status ${{ env.baseRev }} -- '*.sh')
+
+          if (( "${#shellcheckFiles[@]}" > 0 )); then
+            echo "Some new/changed shell scripts are not properly shellcheck-ed"
+            echo "Please go to the Nixpkgs root directory, run \`nix-shell\`, then:"
+            echo "shellcheck ${shellcheckFiles[*]@Q}"
+            echo
+          fi
+
+          if (( "${#shellcheckFiles[@]}" > 0 ))
+            exit 1
+          fi
diff --git a/.github/workflows/check-shell.yml b/.github/workflows/check-shell.yml
index 82bc43fb9294..0d3d90d80320 100644
--- a/.github/workflows/check-shell.yml
+++ b/.github/workflows/check-shell.yml
@@ -1,4 +1,4 @@
-name: "Check shell"
+name: "Check shell.nix"
 
 on:
   pull_request_target:
@@ -7,7 +7,7 @@ permissions: {}
 
 jobs:
   x86_64-linux:
-    name: shell-check-x86_64-linux
+    name: shell-nix-check-x86_64-linux
     runs-on: ubuntu-latest
     steps:
       - uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
@@ -19,7 +19,7 @@ jobs:
         run: nix-build shell.nix
 
   aarch64-darwin:
-    name: shell-check-aarch64-darwin
+    name: shell-nix-check-aarch64-darwin
     runs-on: macos-latest
     steps:
       - uses: actions/checkout@11bd71901bbe5b1630ceea73d27597364c9af683 # v4.2.2
diff --git a/.shellcheckrc b/.shellcheckrc
new file mode 100644
index 000000000000..fb2496fe6c13
--- /dev/null
+++ b/.shellcheckrc
@@ -0,0 +1,8 @@
+# supports source=pkgs/stdenv/generic/setup.sh directives
+external-sources=true
+source-path=pkgs/stdenv/generic
+shell=bash
+
+# Otherwise all xxxPhase=... will fail this rule:
+#   xxxPhase appears unused. Verify use (...).
+disable=SC2034
diff --git a/pkgs/build-support/rust/hooks/cargo-build-hook.sh b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
index 749ebed8b01b..83b1d4b7e022 100644
--- a/pkgs/build-support/rust/hooks/cargo-build-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-build-hook.sh
@@ -1,4 +1,7 @@
-# shellcheck shell=bash disable=SC2154,SC2164
+# shellcheck source=stdenv.sh
+. /dev/null
+
+declare cargoBuildType
 
 cargoBuildHook() {
     echo "Executing cargoBuildHook"
diff --git a/pkgs/build-support/rust/hooks/cargo-check-hook.sh b/pkgs/build-support/rust/hooks/cargo-check-hook.sh
index 965e2b451447..b0acfa00da14 100644
--- a/pkgs/build-support/rust/hooks/cargo-check-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-check-hook.sh
@@ -1,4 +1,7 @@
-# shellcheck shell=bash disable=SC2154,SC2164
+# shellcheck source=stdenv.sh
+. /dev/null
+
+declare cargoCheckType
 
 cargoCheckHook() {
     echo "Executing cargoCheckHook"
diff --git a/pkgs/build-support/rust/hooks/cargo-nextest-hook.sh b/pkgs/build-support/rust/hooks/cargo-nextest-hook.sh
index 4719d1bad8ae..bc255329b384 100644
--- a/pkgs/build-support/rust/hooks/cargo-nextest-hook.sh
+++ b/pkgs/build-support/rust/hooks/cargo-nextest-hook.sh
@@ -1,4 +1,7 @@
-# shellcheck shell=bash disable=SC2154,SC2164
+# shellcheck source=stdenv.sh
+. /dev/null
+
+declare cargoCheckType
 
 cargoNextestHook() {
     echo "Executing cargoNextestHook"
diff --git a/pkgs/build-support/rust/hooks/maturin-build-hook.sh b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
index 2eab2124e70b..edf3f4c0b652 100644
--- a/pkgs/build-support/rust/hooks/maturin-build-hook.sh
+++ b/pkgs/build-support/rust/hooks/maturin-build-hook.sh
@@ -1,4 +1,5 @@
-# shellcheck shell=bash disable=SC2154,SC2164
+# shellcheck source=stdenv.sh
+. /dev/null
 
 maturinBuildHook() {
     echo "Executing maturinBuildHook"
diff --git a/pkgs/build-support/rust/hooks/rust-bindgen-hook.sh b/pkgs/build-support/rust/hooks/rust-bindgen-hook.sh
index 53624b124f2b..7d5422f985b5 100644
--- a/pkgs/build-support/rust/hooks/rust-bindgen-hook.sh
+++ b/pkgs/build-support/rust/hooks/rust-bindgen-hook.sh
@@ -1,3 +1,6 @@
+# shellcheck source=stdenv.sh
+. /dev/null
+
 # populates LIBCLANG_PATH and BINDGEN_EXTRA_CLANG_ARGS for rust projects that
 # depend on the bindgen crate
 
diff --git a/pkgs/build-support/setup-hooks/multiple-outputs.sh b/pkgs/build-support/setup-hooks/multiple-outputs.sh
index 45096d833b42..7fd6501d5e3f 100644
--- a/pkgs/build-support/setup-hooks/multiple-outputs.sh
+++ b/pkgs/build-support/setup-hooks/multiple-outputs.sh
@@ -45,20 +45,30 @@ _overrideFirst() {
 # Setup chains of sane default values with easy overridability.
 # The variables are global to be usable anywhere during the build.
 # Typical usage in package is defining outputBin = "dev";
+# Each variable is declare'd to make shellcheck aware of it.
 
+declare outputDev
 _overrideFirst outputDev "dev" "out"
+declare outputBin
 _overrideFirst outputBin "bin" "out"
 
+declare outputInclude
 _overrideFirst outputInclude "$outputDev"
 
 # so-libs are often among the main things to keep, and so go to $out
+declare outputLib
 _overrideFirst outputLib "lib" "out"
 
+declare outputDoc
 _overrideFirst outputDoc "doc" "out"
+declare outputDevdoc
 _overrideFirst outputDevdoc "devdoc" REMOVE # documentation for developers
 # man and info pages are small and often useful to distribute with binaries
+declare outputMan
 _overrideFirst outputMan "man" "$outputBin"
+declare outputDevman
 _overrideFirst outputDevman "devman" "devdoc" "$outputMan"
+declare outputInfo
 _overrideFirst outputInfo "info" "$outputBin"
 
 
diff --git a/pkgs/by-name/ca/cargo-tauri/hook.sh b/pkgs/by-name/ca/cargo-tauri/hook.sh
index adfa24b515b8..47dc5188f8ef 100644
--- a/pkgs/by-name/ca/cargo-tauri/hook.sh
+++ b/pkgs/by-name/ca/cargo-tauri/hook.sh
@@ -1,4 +1,5 @@
-# shellcheck shell=bash disable=SC2034,SC2154,SC2164
+# shellcheck source=stdenv.sh
+. /dev/null
 
 # We replace these
 export dontCargoBuild=true
diff --git a/pkgs/development/tools/build-managers/gn/setup-hook.sh b/pkgs/development/tools/build-managers/gn/setup-hook.sh
index f459e979aa0f..6e9dbf945231 100644
--- a/pkgs/development/tools/build-managers/gn/setup-hook.sh
+++ b/pkgs/development/tools/build-managers/gn/setup-hook.sh
@@ -1,4 +1,5 @@
-# shellcheck shell=bash
+# shellcheck source=stdenv.sh
+. /dev/null
 
 gnConfigurePhase() {
     runHook preConfigure
@@ -9,7 +10,6 @@ gnConfigurePhase() {
     echoCmd 'gn flags' "${flagsArray[@]}"
 
     gn gen out/Release --args="${flagsArray[*]}"
-    # shellcheck disable=SC2164
     cd out/Release/
 
     runHook postConfigure
diff --git a/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh b/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh
index c635816777f5..7eed38a6e891 100644
--- a/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh
+++ b/pkgs/kde/frameworks/extra-cmake-modules/ecm-hook.sh
@@ -1,6 +1,5 @@
-# shellcheck shell=bash
-# Variables we use here are set by the stdenv, no use complaining about them
-# shellcheck disable=SC2164
+# shellcheck source=stdenv.sh
+. /dev/null
 
 ecmEnvHook() {
     addToSearchPath XDG_DATA_DIRS "$1/share"
diff --git a/pkgs/os-specific/bsd/setup-hook.sh b/pkgs/os-specific/bsd/setup-hook.sh
index 08dfdd4b14b6..bc084b6d54d1 100644
--- a/pkgs/os-specific/bsd/setup-hook.sh
+++ b/pkgs/os-specific/bsd/setup-hook.sh
@@ -1,4 +1,5 @@
-# shellcheck shell=bash disable=SC2154,SC2164
+# shellcheck source=stdenv.sh
+. /dev/null
 
 # BSD makefiles should be able to detect this
 # but without they end up using gcc on Darwin stdenv
diff --git a/pkgs/stdenv/generic/default.nix b/pkgs/stdenv/generic/default.nix
index 2cbd2636a463..204dbd8a6059 100644
--- a/pkgs/stdenv/generic/default.nix
+++ b/pkgs/stdenv/generic/default.nix
@@ -57,6 +57,7 @@ argsStdenv@{ name ? "stdenv", preHook ? "", initialPath
 
 let
   defaultNativeBuildInputs = extraNativeBuildInputs ++
+    # Please match this list of .sh files with those in pkgs/stdenv/generic/stdenv.sh for shellcheck.
     [
       ../../build-support/setup-hooks/audit-tmpdir.sh
       ../../build-support/setup-hooks/compress-man-pages.sh
diff --git a/pkgs/stdenv/generic/setup.sh b/pkgs/stdenv/generic/setup.sh
index 72fdbef981da..b247f8b56472 100644
--- a/pkgs/stdenv/generic/setup.sh
+++ b/pkgs/stdenv/generic/setup.sh
@@ -1,4 +1,6 @@
-# shellcheck shell=bash
+# shellcheck source=shellcheck.sh
+. /dev/null
+
 # shellcheck disable=1090,2154,2123,2034,2178,2048,2068,1091
 __nixpkgs_setup_set_original=$-
 set -eu
diff --git a/pkgs/stdenv/generic/stdenv.sh b/pkgs/stdenv/generic/stdenv.sh
new file mode 100644
index 000000000000..6845f14c6940
--- /dev/null
+++ b/pkgs/stdenv/generic/stdenv.sh
@@ -0,0 +1,63 @@
+# This file is only used for shellcheck, not actually sourced via bash.
+# The name of the file makes it, so that it can be included via directive like this:
+#   # shellcheck source=stdenv.sh
+#
+# Shellcheck has rule SC2154 "var is referenced but not assigned":
+#   https://www.shellcheck.net/wiki/SC2154
+# Naturally, this rule is hard to validate for all our setup hooks, because they
+# depend on variables:
+#   - set in stdenv/generic/setup.sh
+#   - set in default setup-hooks defined in stdenv/generic/default.nix (.../build-support/setup-hooks/...)
+#   - passed as derivation arguments
+#
+# We can tell shellcheck about "dependencies" indirectly, with the following construct:
+#   # shellcheck source=setup.sh
+#   . /dev/null
+# This will source /dev/null, so nothing. The shellcheck meta command will replace this
+# with sourcing the generic/setup.sh file. Thus, all variables defined in stdenv will be
+# known to shellcheck.
+
+# All paths are relative to pkgs/stdenv/generic, thanks to .shellcheckrc.
+# shellcheck source=setup.sh
+. /dev/null
+# shellcheck source=../../build-support/setup-hooks/audit-tmpdir.sh
+. /dev/null
+# shellcheck source=../../build-support/setup-hooks/compress-man-pages.sh
+. /dev/null
+# shellcheck source=../../build-support/setup-hooks/make-symlinks-relative.sh
+. /dev/null
+# shellcheck source=../../build-support/setup-hooks/move-docs.sh
+. /dev/null
+# shellcheck source=../../build-support/setup-hooks/move-lib64.sh
+. /dev/null
+# shellcheck source=../../build-support/setup-hooks/move-sbin.sh
+. /dev/null
+# shellcheck source=../../build-support/setup-hooks/move-systemd-user-units.sh
+. /dev/null
+# shellcheck source=../../build-support/setup-hooks/multiple-outputs.sh
+. /dev/null
+# shellcheck source=../../build-support/setup-hooks/patch-shebangs.sh
+. /dev/null
+# shellcheck source=../../build-support/setup-hooks/prune-libtool-files.sh
+. /dev/null
+# shellcheck source=../../build-support/setup-hooks/reproducible-builds.sh
+. /dev/null
+# shellcheck source=../../build-support/setup-hooks/set-source-date-epoch-to-latest.sh
+. /dev/null
+# shellcheck source=../../build-support/setup-hooks/strip.sh
+. /dev/null
+
+# We can't do the same for derivation arguments. We are left with the following choices:
+#   - Putting shellcheck disable comments for that rule on each reference to a derivation argument.
+#   - Disable the rule in a broader scope (per file / globally).
+#   - "declare" the variables somewhere to have them be picked up by shellcheck.
+#
+# The last approach has the advantage that we don't need to miss out on the benefits of the rule, i.e.
+# preventing spelling mistakes. More so, we get that check for those known derivation arguments as well.
+# The best place to put those declaration is right in the file they are invented. Sometimes this might
+# not be possible, in this case they can be redefined below.
+#
+# TLDR: The following code is **not** actually run by bash, only loaded by shellcheck.
+
+# Note: Keeping this list nicely sorted will make it easier to prevent duplicates.
+# ... nothing here, yet ...
diff --git a/shell.nix b/shell.nix
index b8a9fe7df19f..e274c26b3b32 100644
--- a/shell.nix
+++ b/shell.nix
@@ -26,5 +26,7 @@ pkgs.mkShellNoCC {
     # Helper to review Nixpkgs PRs
     # See CONTRIBUTING.md
     nixpkgs-review
+    # Linter for shell scripts
+    shellcheck
   ];
 }
