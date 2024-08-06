From: "Anderson Torres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] installShellFiles: migrate to by-name
Date: Tue, 06 Aug 2024 00:49:16 +0000
Message-ID: <332612.patch.e548b3170836@nixpkgs.nixlore.dev>
In-Reply-To: <332612@nixpkgs.nixlore.dev>
References: <332612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/332612/commits/e548b3170836504cc2be8159c9aadccfbd63c469
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../install-shell-files/default.nix           |  11 -
 .../install-shell-files/setup-hook.sh         | 235 ------------------
 .../install-shell-files/tests/default.nix     | 147 -----------
 pkgs/by-name/in/installShellFiles/package.nix |  11 +
 .../in/installShellFiles/setup-hook.sh        | 235 ++++++++++++++++++
 .../in/installShellFiles/tests/default.nix    | 147 +++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 7 files changed, 393 insertions(+), 395 deletions(-)
 delete mode 100644 pkgs/build-support/install-shell-files/default.nix
 delete mode 100644 pkgs/build-support/install-shell-files/setup-hook.sh
 delete mode 100644 pkgs/build-support/install-shell-files/tests/default.nix
 create mode 100644 pkgs/by-name/in/installShellFiles/package.nix
 create mode 100644 pkgs/by-name/in/installShellFiles/setup-hook.sh
 create mode 100644 pkgs/by-name/in/installShellFiles/tests/default.nix

diff --git a/pkgs/build-support/install-shell-files/default.nix b/pkgs/build-support/install-shell-files/default.nix
deleted file mode 100644
index 12595850c393..000000000000
--- a/pkgs/build-support/install-shell-files/default.nix
+++ /dev/null
@@ -1,11 +0,0 @@
-{ callPackage, makeSetupHook }:
-
-# See the header comment in ./setup-hook.sh for example usage.
-let
-  setupHook = makeSetupHook { name = "install-shell-files"; } ./setup-hook.sh;
-in
-setupHook.overrideAttrs (oldAttrs: {
-  passthru = (oldAttrs.passthru or { }) // {
-    tests = callPackage ./tests { };
-  };
-})
diff --git a/pkgs/build-support/install-shell-files/setup-hook.sh b/pkgs/build-support/install-shell-files/setup-hook.sh
deleted file mode 100644
index 4f4e215da4df..000000000000
--- a/pkgs/build-support/install-shell-files/setup-hook.sh
+++ /dev/null
@@ -1,235 +0,0 @@
-# shellcheck shell=bash
-# Setup hook for the `installShellFiles` package.
-#
-# Example usage in a derivation:
-#
-#   { …, installShellFiles, … }:
-#   stdenv.mkDerivation {
-#     …
-#     nativeBuildInputs = [ installShellFiles ];
-#     postInstall = ''
-#       installManPage share/doc/foobar.1
-#       installShellCompletion share/completions/foobar.{bash,fish,zsh}
-#     '';
-#     …
-#   }
-#
-# See comments on each function for more details.
-
-# installManPage <path> [...<path>]
-#
-# Each argument is checked for its man section suffix and installed into the appropriate
-# share/man/man<n>/ directory. The function returns an error if any paths don't have the man
-# section suffix (with optional .gz compression).
-installManPage() {
-    local path
-    for path in "$@"; do
-        if (( "${NIX_DEBUG:-0}" >= 1 )); then
-            echo "installManPage: installing $path"
-        fi
-        if test -z "$path"; then
-            echo "installManPage: error: path cannot be empty" >&2
-            return 1
-        fi
-        local basename
-        basename=$(stripHash "$path") # use stripHash in case it's a nix store path
-        local trimmed=${basename%.gz} # don't get fooled by compressed manpages
-        local suffix=${trimmed##*.}
-        if test -z "$suffix" -o "$suffix" = "$trimmed"; then
-            echo "installManPage: error: path missing manpage section suffix: $path" >&2
-            return 1
-        fi
-        local outRoot
-        if test "$suffix" = 3; then
-            outRoot=${!outputDevman:?}
-        else
-            outRoot=${!outputMan:?}
-        fi
-        install -Dm644 -T "$path" "${outRoot}/share/man/man$suffix/$basename" || return
-    done
-}
-
-# installShellCompletion [--cmd <name>] ([--bash|--fish|--zsh] [--name <name>] <path>)...
-#
-# Each path is installed into the appropriate directory for shell completions for the given shell.
-# If one of `--bash`, `--fish`, or `--zsh` is given the path is assumed to belong to that shell.
-# Otherwise the file extension will be examined to pick a shell. If the shell is unknown a warning
-# will be logged and the command will return a non-zero status code after processing any remaining
-# paths. Any of the shell flags will affect all subsequent paths (unless another shell flag is
-# given).
-#
-# If the shell completion needs to be renamed before installing the optional `--name <name>` flag
-# may be given. Any name provided with this flag only applies to the next path.
-#
-# If all shell completions need to be renamed before installing the optional `--cmd <name>` flag
-# may be given. This will synthesize a name for each file, unless overridden with an explicit
-# `--name` flag. For example, `--cmd foobar` will synthesize the name `_foobar` for zsh and
-# `foobar.bash` for bash.
-#
-# For zsh completions, if the `--name` flag is not given, the path will be automatically renamed
-# such that `foobar.zsh` becomes `_foobar`.
-#
-# A path may be a named fd, such as produced by the bash construct `<(cmd)`. When using a named fd,
-# the shell type flag must be provided, and either the `--name` or `--cmd` flag must be provided.
-# This might look something like:
-#
-#   installShellCompletion --zsh --name _foobar <($out/bin/foobar --zsh-completion)
-#
-# This command accepts multiple shell flags in conjunction with multiple paths if you wish to
-# install them all in one command:
-#
-#   installShellCompletion share/completions/foobar.{bash,fish} --zsh share/completions/_foobar
-#
-# However it may be easier to read if each shell is split into its own invocation, especially when
-# renaming is involved:
-#
-#   installShellCompletion --bash --name foobar.bash share/completions.bash
-#   installShellCompletion --fish --name foobar.fish share/completions.fish
-#   installShellCompletion --zsh --name _foobar share/completions.zsh
-#
-# Or to use shell newline escaping to split a single invocation across multiple lines:
-#
-#   installShellCompletion --cmd foobar \
-#     --bash <($out/bin/foobar --bash-completion) \
-#     --fish <($out/bin/foobar --fish-completion) \
-#     --zsh <($out/bin/foobar --zsh-completion)
-#
-# If any argument is `--` the remaining arguments will be treated as paths.
-installShellCompletion() {
-    local shell='' name='' cmdname='' retval=0 parseArgs=1 arg
-    while { arg=$1; shift; }; do
-        # Parse arguments
-        if (( parseArgs )); then
-            case "$arg" in
-            --bash|--fish|--zsh)
-                shell=${arg#--}
-                continue;;
-            --name)
-                name=$1
-                shift || {
-                    echo 'installShellCompletion: error: --name flag expected an argument' >&2
-                    return 1
-                }
-                continue;;
-            --name=*)
-                # treat `--name=foo` the same as `--name foo`
-                name=${arg#--name=}
-                continue;;
-            --cmd)
-                cmdname=$1
-                shift || {
-                    echo 'installShellCompletion: error: --cmd flag expected an argument' >&2
-                    return 1
-                }
-                continue;;
-            --cmd=*)
-                # treat `--cmd=foo` the same as `--cmd foo`
-                cmdname=${arg#--cmd=}
-                continue;;
-            --?*)
-                echo "installShellCompletion: warning: unknown flag ${arg%%=*}" >&2
-                retval=2
-                continue;;
-            --)
-                # treat remaining args as paths
-                parseArgs=0
-                continue;;
-            esac
-        fi
-        if (( "${NIX_DEBUG:-0}" >= 1 )); then
-            echo "installShellCompletion: installing $arg${name:+ as $name}"
-        fi
-        # if we get here, this is a path or named pipe
-        # Identify shell and output name
-        local curShell=$shell
-        local outName=''
-        if [[ -z "$arg" ]]; then
-            echo "installShellCompletion: error: empty path is not allowed" >&2
-            return 1
-        elif [[ -p "$arg" ]]; then
-            # this is a named fd or fifo
-            if [[ -z "$curShell" ]]; then
-                echo "installShellCompletion: error: named pipe requires one of --bash, --fish, or --zsh" >&2
-                return 1
-            elif [[ -z "$name" && -z "$cmdname" ]]; then
-                echo "installShellCompletion: error: named pipe requires one of --cmd or --name" >&2
-                return 1
-            fi
-        else
-            # this is a path
-            local argbase
-            argbase=$(stripHash "$arg")
-            if [[ -z "$curShell" ]]; then
-                # auto-detect the shell
-                case "$argbase" in
-                ?*.bash) curShell=bash;;
-                ?*.fish) curShell=fish;;
-                ?*.zsh) curShell=zsh;;
-                *)
-                    if [[ "$argbase" = _* && "$argbase" != *.* ]]; then
-                        # probably zsh
-                        echo "installShellCompletion: warning: assuming path \`$arg' is zsh; please specify with --zsh" >&2
-                        curShell=zsh
-                    else
-                        echo "installShellCompletion: warning: unknown shell for path: $arg" >&2
-                        retval=2
-                        continue
-                    fi;;
-                esac
-            fi
-            outName=$argbase
-        fi
-        # Identify output path
-        if [[ -n "$name" ]]; then
-            outName=$name
-        elif [[ -n "$cmdname" ]]; then
-            case "$curShell" in
-            bash|fish) outName=$cmdname.$curShell;;
-            zsh) outName=_$cmdname;;
-            *)
-                # Our list of shells is out of sync with the flags we accept or extensions we detect.
-                echo 'installShellCompletion: internal error' >&2
-                return 1;;
-            esac
-        fi
-        local sharePath
-        case "$curShell" in
-        bash) sharePath=bash-completion/completions;;
-        fish) sharePath=fish/vendor_completions.d;;
-        zsh)
-            sharePath=zsh/site-functions
-            # only apply automatic renaming if we didn't have a manual rename
-            if [[ -z "$name" && -z "$cmdname" ]]; then
-                # convert a name like `foo.zsh` into `_foo`
-                outName=${outName%.zsh}
-                outName=_${outName#_}
-            fi;;
-        *)
-            # Our list of shells is out of sync with the flags we accept or extensions we detect.
-            echo 'installShellCompletion: internal error' >&2
-            return 1;;
-        esac
-        # Install file
-        local outDir="${!outputBin:?}/share/$sharePath"
-        local outPath="$outDir/$outName"
-        if [[ -p "$arg" ]]; then
-            # install handles named pipes on NixOS but not on macOS
-            mkdir -p "$outDir" \
-            && cat "$arg" > "$outPath"
-        else
-            install -Dm644 -T "$arg" "$outPath"
-        fi || return
-
-        if [ ! -s "$outPath" ]; then
-            echo "installShellCompletion: error: installed shell completion file \`$outPath' does not exist or has zero size" >&2
-            return 1
-        fi
-        # Clear the per-path flags
-        name=
-    done
-    if [[ -n "$name" ]]; then
-        echo 'installShellCompletion: error: --name flag given with no path' >&2
-        return 1
-    fi
-    return $retval
-}
diff --git a/pkgs/build-support/install-shell-files/tests/default.nix b/pkgs/build-support/install-shell-files/tests/default.nix
deleted file mode 100644
index 456edc5c6330..000000000000
--- a/pkgs/build-support/install-shell-files/tests/default.nix
+++ /dev/null
@@ -1,147 +0,0 @@
-{
-  lib,
-  runCommandLocal,
-  recurseIntoAttrs,
-  installShellFiles,
-}:
-
-let
-  runTest =
-    name: env: buildCommand:
-    runCommandLocal "install-shell-files--${name}" (
-      {
-        nativeBuildInputs = [ installShellFiles ];
-        meta.platforms = lib.platforms.all;
-      }
-      // env
-    ) buildCommand;
-in
-
-recurseIntoAttrs {
-  # installManPage
-
-  install-manpage = runTest "install-manpage" { } ''
-    mkdir -p doc
-    echo foo > doc/foo.1
-    echo bar > doc/bar.2.gz
-    echo baz > doc/baz.3
-
-    installManPage doc/*
-
-    cmp doc/foo.1 $out/share/man/man1/foo.1
-    cmp doc/bar.2.gz $out/share/man/man2/bar.2.gz
-    cmp doc/baz.3 $out/share/man/man3/baz.3
-  '';
-  install-manpage-outputs =
-    runTest "install-manpage-outputs"
-      {
-        outputs = [
-          "out"
-          "man"
-          "devman"
-        ];
-      }
-      ''
-        mkdir -p doc
-        echo foo > doc/foo.1
-        echo bar > doc/bar.3
-
-        installManPage doc/*
-
-        # assert they didn't go into $out
-        [[ ! -f $out/share/man/man1/foo.1 && ! -f $out/share/man/man3/bar.3 ]]
-
-        # foo.1 alone went into man
-        cmp doc/foo.1 ''${!outputMan:?}/share/man/man1/foo.1
-        [[ ! -f ''${!outputMan:?}/share/man/man3/bar.3 ]]
-
-        # bar.3 alone went into devman
-        cmp doc/bar.3 ''${!outputDevman:?}/share/man/man3/bar.3
-        [[ ! -f ''${!outputDevman:?}/share/man/man1/foo.1 ]]
-
-        touch $out
-      '';
-
-  # installShellCompletion
-
-  install-completion = runTest "install-completion" { } ''
-    echo foo > foo
-    echo bar > bar
-    echo baz > baz
-    echo qux > qux.zsh
-    echo quux > quux
-
-    installShellCompletion --bash foo bar --zsh baz qux.zsh --fish quux
-
-    cmp foo $out/share/bash-completion/completions/foo
-    cmp bar $out/share/bash-completion/completions/bar
-    cmp baz $out/share/zsh/site-functions/_baz
-    cmp qux.zsh $out/share/zsh/site-functions/_qux
-    cmp quux $out/share/fish/vendor_completions.d/quux
-  '';
-  install-completion-output =
-    runTest "install-completion-output"
-      {
-        outputs = [
-          "out"
-          "bin"
-        ];
-      }
-      ''
-        echo foo > foo
-
-        installShellCompletion --bash foo
-
-        # assert it didn't go into $out
-        [[ ! -f $out/share/bash-completion/completions/foo ]]
-
-        cmp foo ''${!outputBin:?}/share/bash-completion/completions/foo
-
-        touch $out
-      '';
-  install-completion-name = runTest "install-completion-name" { } ''
-    echo foo > foo
-    echo bar > bar
-    echo baz > baz
-
-    installShellCompletion --bash --name foobar.bash foo --zsh --name _foobar bar --fish baz
-
-    cmp foo $out/share/bash-completion/completions/foobar.bash
-    cmp bar $out/share/zsh/site-functions/_foobar
-    cmp baz $out/share/fish/vendor_completions.d/baz
-  '';
-  install-completion-inference = runTest "install-completion-inference" { } ''
-    echo foo > foo.bash
-    echo bar > bar.zsh
-    echo baz > baz.fish
-
-    installShellCompletion foo.bash bar.zsh baz.fish
-
-    cmp foo.bash $out/share/bash-completion/completions/foo.bash
-    cmp bar.zsh $out/share/zsh/site-functions/_bar
-    cmp baz.fish $out/share/fish/vendor_completions.d/baz.fish
-  '';
-  install-completion-cmd = runTest "install-completion-cmd" { } ''
-    echo foo > foo.bash
-    echo bar > bar.zsh
-    echo baz > baz.fish
-    echo qux > qux.fish
-
-    installShellCompletion --cmd foobar --bash foo.bash --zsh bar.zsh --fish baz.fish --name qux qux.fish
-
-    cmp foo.bash $out/share/bash-completion/completions/foobar.bash
-    cmp bar.zsh $out/share/zsh/site-functions/_foobar
-    cmp baz.fish $out/share/fish/vendor_completions.d/foobar.fish
-    cmp qux.fish $out/share/fish/vendor_completions.d/qux
-  '';
-  install-completion-fifo = runTest "install-completion-fifo" { } ''
-    installShellCompletion \
-      --bash --name foo.bash <(echo foo) \
-      --zsh --name _foo <(echo bar) \
-      --fish --name foo.fish <(echo baz)
-
-    [[ $(<$out/share/bash-completion/completions/foo.bash) == foo ]] || { echo "foo.bash comparison failed"; exit 1; }
-    [[ $(<$out/share/zsh/site-functions/_foo) == bar ]] || { echo "_foo comparison failed"; exit 1; }
-    [[ $(<$out/share/fish/vendor_completions.d/foo.fish) == baz ]] || { echo "foo.fish comparison failed"; exit 1; }
-  '';
-}
diff --git a/pkgs/by-name/in/installShellFiles/package.nix b/pkgs/by-name/in/installShellFiles/package.nix
new file mode 100644
index 000000000000..12595850c393
--- /dev/null
+++ b/pkgs/by-name/in/installShellFiles/package.nix
@@ -0,0 +1,11 @@
+{ callPackage, makeSetupHook }:
+
+# See the header comment in ./setup-hook.sh for example usage.
+let
+  setupHook = makeSetupHook { name = "install-shell-files"; } ./setup-hook.sh;
+in
+setupHook.overrideAttrs (oldAttrs: {
+  passthru = (oldAttrs.passthru or { }) // {
+    tests = callPackage ./tests { };
+  };
+})
diff --git a/pkgs/by-name/in/installShellFiles/setup-hook.sh b/pkgs/by-name/in/installShellFiles/setup-hook.sh
new file mode 100644
index 000000000000..4f4e215da4df
--- /dev/null
+++ b/pkgs/by-name/in/installShellFiles/setup-hook.sh
@@ -0,0 +1,235 @@
+# shellcheck shell=bash
+# Setup hook for the `installShellFiles` package.
+#
+# Example usage in a derivation:
+#
+#   { …, installShellFiles, … }:
+#   stdenv.mkDerivation {
+#     …
+#     nativeBuildInputs = [ installShellFiles ];
+#     postInstall = ''
+#       installManPage share/doc/foobar.1
+#       installShellCompletion share/completions/foobar.{bash,fish,zsh}
+#     '';
+#     …
+#   }
+#
+# See comments on each function for more details.
+
+# installManPage <path> [...<path>]
+#
+# Each argument is checked for its man section suffix and installed into the appropriate
+# share/man/man<n>/ directory. The function returns an error if any paths don't have the man
+# section suffix (with optional .gz compression).
+installManPage() {
+    local path
+    for path in "$@"; do
+        if (( "${NIX_DEBUG:-0}" >= 1 )); then
+            echo "installManPage: installing $path"
+        fi
+        if test -z "$path"; then
+            echo "installManPage: error: path cannot be empty" >&2
+            return 1
+        fi
+        local basename
+        basename=$(stripHash "$path") # use stripHash in case it's a nix store path
+        local trimmed=${basename%.gz} # don't get fooled by compressed manpages
+        local suffix=${trimmed##*.}
+        if test -z "$suffix" -o "$suffix" = "$trimmed"; then
+            echo "installManPage: error: path missing manpage section suffix: $path" >&2
+            return 1
+        fi
+        local outRoot
+        if test "$suffix" = 3; then
+            outRoot=${!outputDevman:?}
+        else
+            outRoot=${!outputMan:?}
+        fi
+        install -Dm644 -T "$path" "${outRoot}/share/man/man$suffix/$basename" || return
+    done
+}
+
+# installShellCompletion [--cmd <name>] ([--bash|--fish|--zsh] [--name <name>] <path>)...
+#
+# Each path is installed into the appropriate directory for shell completions for the given shell.
+# If one of `--bash`, `--fish`, or `--zsh` is given the path is assumed to belong to that shell.
+# Otherwise the file extension will be examined to pick a shell. If the shell is unknown a warning
+# will be logged and the command will return a non-zero status code after processing any remaining
+# paths. Any of the shell flags will affect all subsequent paths (unless another shell flag is
+# given).
+#
+# If the shell completion needs to be renamed before installing the optional `--name <name>` flag
+# may be given. Any name provided with this flag only applies to the next path.
+#
+# If all shell completions need to be renamed before installing the optional `--cmd <name>` flag
+# may be given. This will synthesize a name for each file, unless overridden with an explicit
+# `--name` flag. For example, `--cmd foobar` will synthesize the name `_foobar` for zsh and
+# `foobar.bash` for bash.
+#
+# For zsh completions, if the `--name` flag is not given, the path will be automatically renamed
+# such that `foobar.zsh` becomes `_foobar`.
+#
+# A path may be a named fd, such as produced by the bash construct `<(cmd)`. When using a named fd,
+# the shell type flag must be provided, and either the `--name` or `--cmd` flag must be provided.
+# This might look something like:
+#
+#   installShellCompletion --zsh --name _foobar <($out/bin/foobar --zsh-completion)
+#
+# This command accepts multiple shell flags in conjunction with multiple paths if you wish to
+# install them all in one command:
+#
+#   installShellCompletion share/completions/foobar.{bash,fish} --zsh share/completions/_foobar
+#
+# However it may be easier to read if each shell is split into its own invocation, especially when
+# renaming is involved:
+#
+#   installShellCompletion --bash --name foobar.bash share/completions.bash
+#   installShellCompletion --fish --name foobar.fish share/completions.fish
+#   installShellCompletion --zsh --name _foobar share/completions.zsh
+#
+# Or to use shell newline escaping to split a single invocation across multiple lines:
+#
+#   installShellCompletion --cmd foobar \
+#     --bash <($out/bin/foobar --bash-completion) \
+#     --fish <($out/bin/foobar --fish-completion) \
+#     --zsh <($out/bin/foobar --zsh-completion)
+#
+# If any argument is `--` the remaining arguments will be treated as paths.
+installShellCompletion() {
+    local shell='' name='' cmdname='' retval=0 parseArgs=1 arg
+    while { arg=$1; shift; }; do
+        # Parse arguments
+        if (( parseArgs )); then
+            case "$arg" in
+            --bash|--fish|--zsh)
+                shell=${arg#--}
+                continue;;
+            --name)
+                name=$1
+                shift || {
+                    echo 'installShellCompletion: error: --name flag expected an argument' >&2
+                    return 1
+                }
+                continue;;
+            --name=*)
+                # treat `--name=foo` the same as `--name foo`
+                name=${arg#--name=}
+                continue;;
+            --cmd)
+                cmdname=$1
+                shift || {
+                    echo 'installShellCompletion: error: --cmd flag expected an argument' >&2
+                    return 1
+                }
+                continue;;
+            --cmd=*)
+                # treat `--cmd=foo` the same as `--cmd foo`
+                cmdname=${arg#--cmd=}
+                continue;;
+            --?*)
+                echo "installShellCompletion: warning: unknown flag ${arg%%=*}" >&2
+                retval=2
+                continue;;
+            --)
+                # treat remaining args as paths
+                parseArgs=0
+                continue;;
+            esac
+        fi
+        if (( "${NIX_DEBUG:-0}" >= 1 )); then
+            echo "installShellCompletion: installing $arg${name:+ as $name}"
+        fi
+        # if we get here, this is a path or named pipe
+        # Identify shell and output name
+        local curShell=$shell
+        local outName=''
+        if [[ -z "$arg" ]]; then
+            echo "installShellCompletion: error: empty path is not allowed" >&2
+            return 1
+        elif [[ -p "$arg" ]]; then
+            # this is a named fd or fifo
+            if [[ -z "$curShell" ]]; then
+                echo "installShellCompletion: error: named pipe requires one of --bash, --fish, or --zsh" >&2
+                return 1
+            elif [[ -z "$name" && -z "$cmdname" ]]; then
+                echo "installShellCompletion: error: named pipe requires one of --cmd or --name" >&2
+                return 1
+            fi
+        else
+            # this is a path
+            local argbase
+            argbase=$(stripHash "$arg")
+            if [[ -z "$curShell" ]]; then
+                # auto-detect the shell
+                case "$argbase" in
+                ?*.bash) curShell=bash;;
+                ?*.fish) curShell=fish;;
+                ?*.zsh) curShell=zsh;;
+                *)
+                    if [[ "$argbase" = _* && "$argbase" != *.* ]]; then
+                        # probably zsh
+                        echo "installShellCompletion: warning: assuming path \`$arg' is zsh; please specify with --zsh" >&2
+                        curShell=zsh
+                    else
+                        echo "installShellCompletion: warning: unknown shell for path: $arg" >&2
+                        retval=2
+                        continue
+                    fi;;
+                esac
+            fi
+            outName=$argbase
+        fi
+        # Identify output path
+        if [[ -n "$name" ]]; then
+            outName=$name
+        elif [[ -n "$cmdname" ]]; then
+            case "$curShell" in
+            bash|fish) outName=$cmdname.$curShell;;
+            zsh) outName=_$cmdname;;
+            *)
+                # Our list of shells is out of sync with the flags we accept or extensions we detect.
+                echo 'installShellCompletion: internal error' >&2
+                return 1;;
+            esac
+        fi
+        local sharePath
+        case "$curShell" in
+        bash) sharePath=bash-completion/completions;;
+        fish) sharePath=fish/vendor_completions.d;;
+        zsh)
+            sharePath=zsh/site-functions
+            # only apply automatic renaming if we didn't have a manual rename
+            if [[ -z "$name" && -z "$cmdname" ]]; then
+                # convert a name like `foo.zsh` into `_foo`
+                outName=${outName%.zsh}
+                outName=_${outName#_}
+            fi;;
+        *)
+            # Our list of shells is out of sync with the flags we accept or extensions we detect.
+            echo 'installShellCompletion: internal error' >&2
+            return 1;;
+        esac
+        # Install file
+        local outDir="${!outputBin:?}/share/$sharePath"
+        local outPath="$outDir/$outName"
+        if [[ -p "$arg" ]]; then
+            # install handles named pipes on NixOS but not on macOS
+            mkdir -p "$outDir" \
+            && cat "$arg" > "$outPath"
+        else
+            install -Dm644 -T "$arg" "$outPath"
+        fi || return
+
+        if [ ! -s "$outPath" ]; then
+            echo "installShellCompletion: error: installed shell completion file \`$outPath' does not exist or has zero size" >&2
+            return 1
+        fi
+        # Clear the per-path flags
+        name=
+    done
+    if [[ -n "$name" ]]; then
+        echo 'installShellCompletion: error: --name flag given with no path' >&2
+        return 1
+    fi
+    return $retval
+}
diff --git a/pkgs/by-name/in/installShellFiles/tests/default.nix b/pkgs/by-name/in/installShellFiles/tests/default.nix
new file mode 100644
index 000000000000..456edc5c6330
--- /dev/null
+++ b/pkgs/by-name/in/installShellFiles/tests/default.nix
@@ -0,0 +1,147 @@
+{
+  lib,
+  runCommandLocal,
+  recurseIntoAttrs,
+  installShellFiles,
+}:
+
+let
+  runTest =
+    name: env: buildCommand:
+    runCommandLocal "install-shell-files--${name}" (
+      {
+        nativeBuildInputs = [ installShellFiles ];
+        meta.platforms = lib.platforms.all;
+      }
+      // env
+    ) buildCommand;
+in
+
+recurseIntoAttrs {
+  # installManPage
+
+  install-manpage = runTest "install-manpage" { } ''
+    mkdir -p doc
+    echo foo > doc/foo.1
+    echo bar > doc/bar.2.gz
+    echo baz > doc/baz.3
+
+    installManPage doc/*
+
+    cmp doc/foo.1 $out/share/man/man1/foo.1
+    cmp doc/bar.2.gz $out/share/man/man2/bar.2.gz
+    cmp doc/baz.3 $out/share/man/man3/baz.3
+  '';
+  install-manpage-outputs =
+    runTest "install-manpage-outputs"
+      {
+        outputs = [
+          "out"
+          "man"
+          "devman"
+        ];
+      }
+      ''
+        mkdir -p doc
+        echo foo > doc/foo.1
+        echo bar > doc/bar.3
+
+        installManPage doc/*
+
+        # assert they didn't go into $out
+        [[ ! -f $out/share/man/man1/foo.1 && ! -f $out/share/man/man3/bar.3 ]]
+
+        # foo.1 alone went into man
+        cmp doc/foo.1 ''${!outputMan:?}/share/man/man1/foo.1
+        [[ ! -f ''${!outputMan:?}/share/man/man3/bar.3 ]]
+
+        # bar.3 alone went into devman
+        cmp doc/bar.3 ''${!outputDevman:?}/share/man/man3/bar.3
+        [[ ! -f ''${!outputDevman:?}/share/man/man1/foo.1 ]]
+
+        touch $out
+      '';
+
+  # installShellCompletion
+
+  install-completion = runTest "install-completion" { } ''
+    echo foo > foo
+    echo bar > bar
+    echo baz > baz
+    echo qux > qux.zsh
+    echo quux > quux
+
+    installShellCompletion --bash foo bar --zsh baz qux.zsh --fish quux
+
+    cmp foo $out/share/bash-completion/completions/foo
+    cmp bar $out/share/bash-completion/completions/bar
+    cmp baz $out/share/zsh/site-functions/_baz
+    cmp qux.zsh $out/share/zsh/site-functions/_qux
+    cmp quux $out/share/fish/vendor_completions.d/quux
+  '';
+  install-completion-output =
+    runTest "install-completion-output"
+      {
+        outputs = [
+          "out"
+          "bin"
+        ];
+      }
+      ''
+        echo foo > foo
+
+        installShellCompletion --bash foo
+
+        # assert it didn't go into $out
+        [[ ! -f $out/share/bash-completion/completions/foo ]]
+
+        cmp foo ''${!outputBin:?}/share/bash-completion/completions/foo
+
+        touch $out
+      '';
+  install-completion-name = runTest "install-completion-name" { } ''
+    echo foo > foo
+    echo bar > bar
+    echo baz > baz
+
+    installShellCompletion --bash --name foobar.bash foo --zsh --name _foobar bar --fish baz
+
+    cmp foo $out/share/bash-completion/completions/foobar.bash
+    cmp bar $out/share/zsh/site-functions/_foobar
+    cmp baz $out/share/fish/vendor_completions.d/baz
+  '';
+  install-completion-inference = runTest "install-completion-inference" { } ''
+    echo foo > foo.bash
+    echo bar > bar.zsh
+    echo baz > baz.fish
+
+    installShellCompletion foo.bash bar.zsh baz.fish
+
+    cmp foo.bash $out/share/bash-completion/completions/foo.bash
+    cmp bar.zsh $out/share/zsh/site-functions/_bar
+    cmp baz.fish $out/share/fish/vendor_completions.d/baz.fish
+  '';
+  install-completion-cmd = runTest "install-completion-cmd" { } ''
+    echo foo > foo.bash
+    echo bar > bar.zsh
+    echo baz > baz.fish
+    echo qux > qux.fish
+
+    installShellCompletion --cmd foobar --bash foo.bash --zsh bar.zsh --fish baz.fish --name qux qux.fish
+
+    cmp foo.bash $out/share/bash-completion/completions/foobar.bash
+    cmp bar.zsh $out/share/zsh/site-functions/_foobar
+    cmp baz.fish $out/share/fish/vendor_completions.d/foobar.fish
+    cmp qux.fish $out/share/fish/vendor_completions.d/qux
+  '';
+  install-completion-fifo = runTest "install-completion-fifo" { } ''
+    installShellCompletion \
+      --bash --name foo.bash <(echo foo) \
+      --zsh --name _foo <(echo bar) \
+      --fish --name foo.fish <(echo baz)
+
+    [[ $(<$out/share/bash-completion/completions/foo.bash) == foo ]] || { echo "foo.bash comparison failed"; exit 1; }
+    [[ $(<$out/share/zsh/site-functions/_foo) == bar ]] || { echo "_foo comparison failed"; exit 1; }
+    [[ $(<$out/share/fish/vendor_completions.d/foo.fish) == baz ]] || { echo "foo.fish comparison failed"; exit 1; }
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 95a3f8e10570..f6e2250c6bc5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1204,8 +1204,6 @@ with pkgs;
     inherit url;
   };
 
-  installShellFiles = callPackage ../build-support/install-shell-files { };
-
   lazydocker = callPackage ../tools/misc/lazydocker { };
 
   ld-is-cc-hook = makeSetupHook { name = "ld-is-cc-hook"; }
