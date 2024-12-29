From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] nixos-option: move to pkgs/by-name
Date: Sun, 29 Dec 2024 15:15:02 +0000
Message-ID: <369151.patch.9875c5795a3f@nixpkgs.nixlore.dev>
In-Reply-To: <369151@nixpkgs.nixlore.dev>
References: <369151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/369151/commits/9875c5795a3f6ef6428acc756f0a7a9fe80d8d84
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-option/nixos-option.8   | 133 ++++++++++++++
 pkgs/by-name/ni/nixos-option/nixos-option.nix | 167 ++++++++++++++++++
 pkgs/by-name/ni/nixos-option/nixos-option.sh  | 104 +++++++++++
 pkgs/by-name/ni/nixos-option/package.nix      |  73 ++++++++
 pkgs/tools/nix/nixos-option/default.nix       |  73 --------
 pkgs/tools/nix/nixos-option/nixos-option.8    | 133 --------------
 pkgs/tools/nix/nixos-option/nixos-option.nix  | 167 ------------------
 pkgs/tools/nix/nixos-option/nixos-option.sh   | 104 -----------
 pkgs/top-level/all-packages.nix               |   2 -
 9 files changed, 477 insertions(+), 479 deletions(-)
 create mode 100644 pkgs/by-name/ni/nixos-option/nixos-option.8
 create mode 100644 pkgs/by-name/ni/nixos-option/nixos-option.nix
 create mode 100644 pkgs/by-name/ni/nixos-option/nixos-option.sh
 create mode 100644 pkgs/by-name/ni/nixos-option/package.nix
 delete mode 100644 pkgs/tools/nix/nixos-option/default.nix
 delete mode 100644 pkgs/tools/nix/nixos-option/nixos-option.8
 delete mode 100644 pkgs/tools/nix/nixos-option/nixos-option.nix
 delete mode 100644 pkgs/tools/nix/nixos-option/nixos-option.sh

diff --git a/pkgs/by-name/ni/nixos-option/nixos-option.8 b/pkgs/by-name/ni/nixos-option/nixos-option.8
new file mode 100644
index 000000000000..58d51c6a4c75
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-option/nixos-option.8
@@ -0,0 +1,133 @@
+.Dd January 1, 1980
+.Dt nixos-option 8
+.Os
+.Sh NAME
+.Nm nixos-option
+.Nd inspect a NixOS configuration
+.
+.
+.
+.Sh SYNOPSIS
+.Nm
+.Op Fl r | -recursive
+.Op Fl I Ar path
+.Op Fl F | -flake Ar flake-uri
+.br
+.Op Fl -no-flake
+.Op Fl -show-trace
+.Ar option.name
+.
+.
+.
+.Sh DESCRIPTION
+This command evaluates the configuration specified in
+.Ev NIXOS_CONFIG Ns
+,
+.Pa nixos-config
+in
+.Ev NIX_PATH
+(which by default is
+.Pa /etc/nixos/configuration.nix Ns
+),
+.Pa /etc/nixos/flake.nix
+or the file and attribute specified by the
+.Fl I
+or
+.Fl -flake
+parameter, and returns the properties of the option name given as argument.
+.
+.Pp
+When the option name is not an option but an attribute set, the command prints
+the list of attributes contained in it. When no option name is given, the
+command prints all top-level attributes in given NixOS configuration.
+.
+.
+.
+.Sh OPTIONS
+.Bl -tag -width indent
+.It Fl r , -recursive
+Print all the values at or below the specified path recursively.
+.
+.It Fl I Ar path
+Add an entry to the Nix expression search path. This option is passed to the
+underlying
+.Xr nix-instantiate 1
+invocation.
+.
+.It Fl -show-trace
+Print eval trace. This option is passed to the underlying
+.Xr nix-instantiate 1
+invocation.
+.
+.It Fl F , -flake Ar flake-uri
+Specify the flake containing NixOS configuration. It defaults to
+.Pa /etc/nixos/flake.nix Ns
+, if the flake exists, it must contain an output named
+.Ql nixosConfigurations. Ns Va name Ns
+\&. If
+.Va name
+is omitted, it defaults to the current host name.
+.
+.It Fl -no-flake
+Do not imply
+.Fl -flake
+if
+.Pa /etc/nixos/flake.nix
+exists. With this option, it is possible to show options in non-flake NixOS
+configurations even if the current NixOS systems uses flakes.
+.
+.El
+.
+.
+.
+.Sh Ev ENVIRONMENT
+.Bl -tag -width indent
+.It Ev NIXOS_CONFIG
+Path to the main NixOS configuration module. Defaults to
+.Pa /etc/nixos/configuration.nix Ns
+\&.
+.El
+.
+.
+.
+.Sh EXAMPLES
+Investigate option values:
+.Bd -literal -offset indent
+$ nixos-option boot.loader
+This attribute set contains:
+generationsDir
+grub
+initScript
+
+$ nixos-option boot.loader.grub.enable
+Value:
+  true
+
+Default:
+  true
+
+Type:
+  boolean
+
+Description:
+  Whether to enable the GNU GRUB boot loader.
+
+Declared by:
+  /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/boot/loader/grub/grub.nix
+
+Defined by:
+  /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/boot/loader/grub/grub.nix
+.Ed
+.
+.
+.
+.Sh SEE ALSO
+.Xr configuration.nix 5
+.
+.
+.
+.Sh AUTHORS
+.An -nosplit
+.An Nicolas Pierron
+and
+.An the Nixpkgs/NixOS contributors
diff --git a/pkgs/by-name/ni/nixos-option/nixos-option.nix b/pkgs/by-name/ni/nixos-option/nixos-option.nix
new file mode 100644
index 000000000000..3d26fea6ec1b
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-option/nixos-option.nix
@@ -0,0 +1,167 @@
+{
+  nixos ? import <nixpkgs/nixos> { },
+  # list representing a nixos option path (e.g. ['console' 'enable']), or a
+  # prefix of such a path (e.g. ['console']), or a string representing the same
+  # (e.g. 'console.enable')
+  path,
+  # whether to recurse down the config attrset and show each set value instead
+  recursive ? false,
+}:
+
+let
+  inherit (nixos.pkgs) lib;
+
+  path' = if lib.isString path then (if path == "" then [ ] else readOption path) else path;
+
+  # helper that maps `f` on subslices starting when `predStart x` and
+  # ending when `predEnd x` (no support for nested occurrences)
+  flatMapSlices =
+    predStart: predEnd: f: list:
+    let
+      empty = {
+        result = [ ];
+        active = [ ];
+      };
+      op =
+        { result, active }:
+        x:
+        if predStart x && predEnd x then
+          {
+            result = result ++ active ++ f [ x ];
+            active = [ ];
+          }
+        else if predStart x then
+          {
+            result = result ++ active;
+            active = [ x ];
+          }
+        else if predEnd x then
+          {
+            result = result ++ f (active ++ [ x ]);
+            active = [ ];
+          }
+        else
+          {
+            inherit result;
+            active = active ++ [ x ];
+          };
+    in
+    (x: x.result ++ x.active) (lib.foldl op empty list);
+
+  # tries to invert showOption, taking a written-out option name and splitting
+  # it into its parts
+  readOption =
+    str:
+    let
+      unescape = list: lib.replaceStrings (map (c: "\\${c}") list) list;
+      unescapeNixString = lib.flip lib.pipe [
+        (lib.concatStringsSep ".")
+        (unescape [ "$" ])
+        builtins.fromJSON
+      ];
+    in
+    flatMapSlices (lib.hasPrefix "\"") (lib.hasSuffix "\"") (x: [ (unescapeNixString x) ]) (
+      lib.splitString "." str
+    );
+
+  # like 'mapAttrsRecursiveCond' but handling errors in the attrset tree as leaf
+  # nodes (which means `f` is expected to handle shallow errors)
+  safeMapAttrsRecursiveCond =
+    cond: f: set:
+    let
+      recurse =
+        path:
+        lib.mapAttrs (
+          name: value:
+          let
+            e = builtins.tryEval value;
+            path' = path ++ [ name ];
+          in
+          if e.success && lib.isAttrs value && cond value then recurse path' value else f path' value
+        );
+    in
+    recurse [ ] set;
+
+  # traverse the option tree along `path` from `root`, returning the option or
+  # attrset at the given location
+  optionByPath =
+    path: root:
+    let
+      into =
+        opt: part:
+        if lib.isOption opt && opt.type.descriptionClass == "composite" then
+          opt.type.getSubOptions [ ]
+        else if lib.isOption opt then
+          throw "Trying to access '${part}' inside ${opt.type.name} option while traversing option path '${lib.showOption path}'"
+        else if lib.isAttrs opt && lib.hasAttr part opt then
+          opt.${part}
+        else
+          throw "Found neither an attrset nor supported option type near '${part}' while traversing option path '${lib.showOption path}'";
+    in
+    lib.foldl into root path;
+
+  toPretty = lib.generators.toPretty { multiline = true; };
+  safeToPretty =
+    x:
+    let
+      e = builtins.tryEval (toPretty x);
+    in
+    if e.success then e.value else "[1;31m«error»[m";
+
+  indent = str: lib.concatStringsSep "\n" (map (x: "  " + x) (lib.splitString "\n" str));
+
+  optionAttrNames = attrs: lib.filter (x: x != "_module") (lib.attrNames attrs);
+
+  ## full, non-recursive mode: print an option from `options`
+  renderAttrs =
+    attrs: "This attribute set contains:\n${lib.concatStringsSep "\n" (optionAttrNames attrs)}";
+
+  renderOption =
+    option: value:
+    let
+      entry =
+        cond: heading: value:
+        lib.optional cond "${heading}:\n${indent value}";
+    in
+    lib.concatStringsSep "\n\n" (
+      lib.concatLists [
+        (entry true "Value" (toPretty value))
+        (entry (option ? default) "Default" (toPretty option.default))
+        (entry (option ? type) "Type" (option.type.description))
+        (entry (option ? description) "Description" (lib.removeSuffix "\n" option.description))
+        (entry (option ? example) "Example" (toPretty option.example))
+        (entry (option ? declarations) "Declared by" (lib.concatStringsSep "\n" option.declarations))
+        (entry (option ? files) "Defined by" (lib.concatStringsSep "\n" option.files))
+      ]
+    );
+
+  renderFull =
+    entry: configEntry:
+    if lib.isOption entry then
+      renderOption entry configEntry
+    else if lib.isAttrs entry then
+      renderAttrs entry
+    else
+      throw "Found neither an attrset nor option at option path '${lib.showOption path'}'";
+
+  ## recursive mode: print paths and values from `config`
+  renderRecursive =
+    config:
+    let
+      renderShort = n: v: "${lib.showOption (path' ++ n)} = ${safeToPretty v};";
+      mapAttrsRecursive' = safeMapAttrsRecursiveCond (x: !lib.isDerivation x);
+    in
+    if lib.isAttrs config then
+      lib.concatStringsSep "\n" (lib.collect lib.isString (mapAttrsRecursive' renderShort config))
+    else
+      renderShort [ ] config;
+
+in
+if !lib.hasAttrByPath path' nixos.config then
+  throw "Couldn't resolve config path '${lib.showOption path'}'"
+else
+  let
+    optionEntry = optionByPath path' nixos.options;
+    configEntry = lib.attrByPath path' null nixos.config;
+  in
+  if recursive then renderRecursive configEntry else renderFull optionEntry configEntry
diff --git a/pkgs/by-name/ni/nixos-option/nixos-option.sh b/pkgs/by-name/ni/nixos-option/nixos-option.sh
new file mode 100644
index 000000000000..c5a977d49456
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-option/nixos-option.sh
@@ -0,0 +1,104 @@
+#!/bin/bash
+# shellcheck shell=bash
+set -eou pipefail
+
+recursive=false
+no_flake=false
+positional_args=()
+nix_args=()
+flake=""
+
+while [[ $# -gt 0 ]]; do
+  case "$1" in
+    --help)
+      exec man -M @nixosOptionManpage@ 8 nixos-option
+      ;;
+
+    -r|--recursive)
+      recursive=true
+      shift
+      ;;
+
+    -I)
+      nix_args+=("$1" "$2")
+      # Not breaking existing usages of it
+      no_flake=true
+      shift 2
+      ;;
+
+    -F|--flake)
+      flake=$2
+      shift 2
+      ;;
+
+    --no-flake)
+      no_flake=true
+      shift
+      ;;
+
+    --show-trace)
+      nix_args+=("$1")
+      shift
+      ;;
+
+    -*)
+      echo >&2 "Unsupported option $1"
+      exit 1
+      ;;
+
+    *)
+      positional_args+=("$1")
+      shift
+      ;;
+  esac
+done
+
+# Detection order, from high to low:
+# `--flake`
+# $NIXOS_CONFIG
+# nixos-config=<path> in NIX_PATH (normally /etc/nixos/configuration.nix)
+# `-I` (implies `--no-flake`)
+# `--no-flake`
+# /etc/nixos/flake.nix (if exists)
+
+if [[ -z "$flake" ]] && [[ -e /etc/nixos/flake.nix ]] && [[ "$no_flake" == "false" ]]; then
+  flake="$(dirname "$(realpath /etc/nixos/flake.nix)")"
+fi
+
+if [[ -n "$flake" ]]; then
+  echo >&2 "[WARN] Flake support in nixos-option is experimental and has known issues."
+
+  if [[ $flake =~ ^(.*)\#([^\#\"]*)$ ]]; then
+    flake="${BASH_REMATCH[1]}"
+    flakeAttr="${BASH_REMATCH[2]}"
+  fi
+  # Unlike nix cli, builtins.getFlake infer path:// when a path is given
+  # See https://github.com/NixOS/nix/issues/5836
+  if [[ -d "$flake" ]] && [[ -e "$flake/.git" ]] ; then
+    flake="git+file://$(realpath "$flake")"
+  fi
+  if [[ -z "${flakeAttr:-}" ]]; then
+    hostname=$(< /proc/sys/kernel/hostname)
+    if [[ -z "${hostname:-}" ]]; then
+      hostname=default
+    fi
+    flakeAttr="nixosConfigurations.\"$hostname\""
+  else
+    flakeAttr="nixosConfigurations.\"$flakeAttr\""
+  fi
+  nix_args+=(--arg nixos "(builtins.getFlake \"$flake\").$flakeAttr")
+fi
+
+case ${#positional_args[@]} in
+  0) path= ;;
+  # Remove trailing dot if exists, match the behavior of
+  # old nixos-option and make shell completions happy
+  1) path="${positional_args[0]%.}" ;;
+  *) echo >&2 "Only one option path can be provided"; exit 1 ;;
+esac
+
+nix-instantiate "${nix_args[@]}" --eval --json \
+    --argstr path "$path" \
+    --arg recursive "$recursive" \
+    @nixosOptionNix@ \
+| jq -r
diff --git a/pkgs/by-name/ni/nixos-option/package.nix b/pkgs/by-name/ni/nixos-option/package.nix
new file mode 100644
index 000000000000..6170004a7aa1
--- /dev/null
+++ b/pkgs/by-name/ni/nixos-option/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  makeWrapper,
+  stdenvNoCC,
+  installShellFiles,
+  shellcheck,
+  nix,
+  jq,
+  man-db,
+  coreutils,
+}:
+
+stdenvNoCC.mkDerivation {
+  name = "nixos-option";
+
+  src = ./nixos-option.sh;
+
+  nativeBuildInputs = [
+    installShellFiles
+    makeWrapper
+    shellcheck
+  ];
+
+  env = {
+    nixosOptionNix = "${./nixos-option.nix}";
+    nixosOptionManpage = "${placeholder "out"}/share/man";
+  };
+
+  dontUnpack = true;
+  dontConfigure = true;
+  dontPatch = true;
+  dontBuild = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm555 $src $out/bin/nixos-option
+    substituteAllInPlace $out/bin/nixos-option
+    installManPage ${./nixos-option.8}
+
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+    shellcheck $out/bin/nixos-option
+    runHook postInstallCheck
+  '';
+
+  postFixup = ''
+    wrapProgram $out/bin/nixos-option \
+      --prefix PATH : ${
+        lib.makeBinPath [
+          nix
+          jq
+          man-db
+          coreutils
+        ]
+      }
+  '';
+
+  meta = {
+    description = "Evaluate NixOS configuration and return the properties of given option";
+    license = lib.licenses.mit;
+    mainProgram = "nixos-option";
+    maintainers = with lib.maintainers; [
+      FireyFly
+      azuwis
+      aleksana
+    ];
+  };
+}
diff --git a/pkgs/tools/nix/nixos-option/default.nix b/pkgs/tools/nix/nixos-option/default.nix
deleted file mode 100644
index 6170004a7aa1..000000000000
--- a/pkgs/tools/nix/nixos-option/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  makeWrapper,
-  stdenvNoCC,
-  installShellFiles,
-  shellcheck,
-  nix,
-  jq,
-  man-db,
-  coreutils,
-}:
-
-stdenvNoCC.mkDerivation {
-  name = "nixos-option";
-
-  src = ./nixos-option.sh;
-
-  nativeBuildInputs = [
-    installShellFiles
-    makeWrapper
-    shellcheck
-  ];
-
-  env = {
-    nixosOptionNix = "${./nixos-option.nix}";
-    nixosOptionManpage = "${placeholder "out"}/share/man";
-  };
-
-  dontUnpack = true;
-  dontConfigure = true;
-  dontPatch = true;
-  dontBuild = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm555 $src $out/bin/nixos-option
-    substituteAllInPlace $out/bin/nixos-option
-    installManPage ${./nixos-option.8}
-
-    runHook postInstall
-  '';
-
-  doInstallCheck = true;
-  installCheckPhase = ''
-    runHook preInstallCheck
-    shellcheck $out/bin/nixos-option
-    runHook postInstallCheck
-  '';
-
-  postFixup = ''
-    wrapProgram $out/bin/nixos-option \
-      --prefix PATH : ${
-        lib.makeBinPath [
-          nix
-          jq
-          man-db
-          coreutils
-        ]
-      }
-  '';
-
-  meta = {
-    description = "Evaluate NixOS configuration and return the properties of given option";
-    license = lib.licenses.mit;
-    mainProgram = "nixos-option";
-    maintainers = with lib.maintainers; [
-      FireyFly
-      azuwis
-      aleksana
-    ];
-  };
-}
diff --git a/pkgs/tools/nix/nixos-option/nixos-option.8 b/pkgs/tools/nix/nixos-option/nixos-option.8
deleted file mode 100644
index 58d51c6a4c75..000000000000
--- a/pkgs/tools/nix/nixos-option/nixos-option.8
+++ /dev/null
@@ -1,133 +0,0 @@
-.Dd January 1, 1980
-.Dt nixos-option 8
-.Os
-.Sh NAME
-.Nm nixos-option
-.Nd inspect a NixOS configuration
-.
-.
-.
-.Sh SYNOPSIS
-.Nm
-.Op Fl r | -recursive
-.Op Fl I Ar path
-.Op Fl F | -flake Ar flake-uri
-.br
-.Op Fl -no-flake
-.Op Fl -show-trace
-.Ar option.name
-.
-.
-.
-.Sh DESCRIPTION
-This command evaluates the configuration specified in
-.Ev NIXOS_CONFIG Ns
-,
-.Pa nixos-config
-in
-.Ev NIX_PATH
-(which by default is
-.Pa /etc/nixos/configuration.nix Ns
-),
-.Pa /etc/nixos/flake.nix
-or the file and attribute specified by the
-.Fl I
-or
-.Fl -flake
-parameter, and returns the properties of the option name given as argument.
-.
-.Pp
-When the option name is not an option but an attribute set, the command prints
-the list of attributes contained in it. When no option name is given, the
-command prints all top-level attributes in given NixOS configuration.
-.
-.
-.
-.Sh OPTIONS
-.Bl -tag -width indent
-.It Fl r , -recursive
-Print all the values at or below the specified path recursively.
-.
-.It Fl I Ar path
-Add an entry to the Nix expression search path. This option is passed to the
-underlying
-.Xr nix-instantiate 1
-invocation.
-.
-.It Fl -show-trace
-Print eval trace. This option is passed to the underlying
-.Xr nix-instantiate 1
-invocation.
-.
-.It Fl F , -flake Ar flake-uri
-Specify the flake containing NixOS configuration. It defaults to
-.Pa /etc/nixos/flake.nix Ns
-, if the flake exists, it must contain an output named
-.Ql nixosConfigurations. Ns Va name Ns
-\&. If
-.Va name
-is omitted, it defaults to the current host name.
-.
-.It Fl -no-flake
-Do not imply
-.Fl -flake
-if
-.Pa /etc/nixos/flake.nix
-exists. With this option, it is possible to show options in non-flake NixOS
-configurations even if the current NixOS systems uses flakes.
-.
-.El
-.
-.
-.
-.Sh Ev ENVIRONMENT
-.Bl -tag -width indent
-.It Ev NIXOS_CONFIG
-Path to the main NixOS configuration module. Defaults to
-.Pa /etc/nixos/configuration.nix Ns
-\&.
-.El
-.
-.
-.
-.Sh EXAMPLES
-Investigate option values:
-.Bd -literal -offset indent
-$ nixos-option boot.loader
-This attribute set contains:
-generationsDir
-grub
-initScript
-
-$ nixos-option boot.loader.grub.enable
-Value:
-  true
-
-Default:
-  true
-
-Type:
-  boolean
-
-Description:
-  Whether to enable the GNU GRUB boot loader.
-
-Declared by:
-  /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/boot/loader/grub/grub.nix
-
-Defined by:
-  /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/system/boot/loader/grub/grub.nix
-.Ed
-.
-.
-.
-.Sh SEE ALSO
-.Xr configuration.nix 5
-.
-.
-.
-.Sh AUTHORS
-.An -nosplit
-.An Nicolas Pierron
-and
-.An the Nixpkgs/NixOS contributors
diff --git a/pkgs/tools/nix/nixos-option/nixos-option.nix b/pkgs/tools/nix/nixos-option/nixos-option.nix
deleted file mode 100644
index 3d26fea6ec1b..000000000000
--- a/pkgs/tools/nix/nixos-option/nixos-option.nix
+++ /dev/null
@@ -1,167 +0,0 @@
-{
-  nixos ? import <nixpkgs/nixos> { },
-  # list representing a nixos option path (e.g. ['console' 'enable']), or a
-  # prefix of such a path (e.g. ['console']), or a string representing the same
-  # (e.g. 'console.enable')
-  path,
-  # whether to recurse down the config attrset and show each set value instead
-  recursive ? false,
-}:
-
-let
-  inherit (nixos.pkgs) lib;
-
-  path' = if lib.isString path then (if path == "" then [ ] else readOption path) else path;
-
-  # helper that maps `f` on subslices starting when `predStart x` and
-  # ending when `predEnd x` (no support for nested occurrences)
-  flatMapSlices =
-    predStart: predEnd: f: list:
-    let
-      empty = {
-        result = [ ];
-        active = [ ];
-      };
-      op =
-        { result, active }:
-        x:
-        if predStart x && predEnd x then
-          {
-            result = result ++ active ++ f [ x ];
-            active = [ ];
-          }
-        else if predStart x then
-          {
-            result = result ++ active;
-            active = [ x ];
-          }
-        else if predEnd x then
-          {
-            result = result ++ f (active ++ [ x ]);
-            active = [ ];
-          }
-        else
-          {
-            inherit result;
-            active = active ++ [ x ];
-          };
-    in
-    (x: x.result ++ x.active) (lib.foldl op empty list);
-
-  # tries to invert showOption, taking a written-out option name and splitting
-  # it into its parts
-  readOption =
-    str:
-    let
-      unescape = list: lib.replaceStrings (map (c: "\\${c}") list) list;
-      unescapeNixString = lib.flip lib.pipe [
-        (lib.concatStringsSep ".")
-        (unescape [ "$" ])
-        builtins.fromJSON
-      ];
-    in
-    flatMapSlices (lib.hasPrefix "\"") (lib.hasSuffix "\"") (x: [ (unescapeNixString x) ]) (
-      lib.splitString "." str
-    );
-
-  # like 'mapAttrsRecursiveCond' but handling errors in the attrset tree as leaf
-  # nodes (which means `f` is expected to handle shallow errors)
-  safeMapAttrsRecursiveCond =
-    cond: f: set:
-    let
-      recurse =
-        path:
-        lib.mapAttrs (
-          name: value:
-          let
-            e = builtins.tryEval value;
-            path' = path ++ [ name ];
-          in
-          if e.success && lib.isAttrs value && cond value then recurse path' value else f path' value
-        );
-    in
-    recurse [ ] set;
-
-  # traverse the option tree along `path` from `root`, returning the option or
-  # attrset at the given location
-  optionByPath =
-    path: root:
-    let
-      into =
-        opt: part:
-        if lib.isOption opt && opt.type.descriptionClass == "composite" then
-          opt.type.getSubOptions [ ]
-        else if lib.isOption opt then
-          throw "Trying to access '${part}' inside ${opt.type.name} option while traversing option path '${lib.showOption path}'"
-        else if lib.isAttrs opt && lib.hasAttr part opt then
-          opt.${part}
-        else
-          throw "Found neither an attrset nor supported option type near '${part}' while traversing option path '${lib.showOption path}'";
-    in
-    lib.foldl into root path;
-
-  toPretty = lib.generators.toPretty { multiline = true; };
-  safeToPretty =
-    x:
-    let
-      e = builtins.tryEval (toPretty x);
-    in
-    if e.success then e.value else "[1;31m«error»[m";
-
-  indent = str: lib.concatStringsSep "\n" (map (x: "  " + x) (lib.splitString "\n" str));
-
-  optionAttrNames = attrs: lib.filter (x: x != "_module") (lib.attrNames attrs);
-
-  ## full, non-recursive mode: print an option from `options`
-  renderAttrs =
-    attrs: "This attribute set contains:\n${lib.concatStringsSep "\n" (optionAttrNames attrs)}";
-
-  renderOption =
-    option: value:
-    let
-      entry =
-        cond: heading: value:
-        lib.optional cond "${heading}:\n${indent value}";
-    in
-    lib.concatStringsSep "\n\n" (
-      lib.concatLists [
-        (entry true "Value" (toPretty value))
-        (entry (option ? default) "Default" (toPretty option.default))
-        (entry (option ? type) "Type" (option.type.description))
-        (entry (option ? description) "Description" (lib.removeSuffix "\n" option.description))
-        (entry (option ? example) "Example" (toPretty option.example))
-        (entry (option ? declarations) "Declared by" (lib.concatStringsSep "\n" option.declarations))
-        (entry (option ? files) "Defined by" (lib.concatStringsSep "\n" option.files))
-      ]
-    );
-
-  renderFull =
-    entry: configEntry:
-    if lib.isOption entry then
-      renderOption entry configEntry
-    else if lib.isAttrs entry then
-      renderAttrs entry
-    else
-      throw "Found neither an attrset nor option at option path '${lib.showOption path'}'";
-
-  ## recursive mode: print paths and values from `config`
-  renderRecursive =
-    config:
-    let
-      renderShort = n: v: "${lib.showOption (path' ++ n)} = ${safeToPretty v};";
-      mapAttrsRecursive' = safeMapAttrsRecursiveCond (x: !lib.isDerivation x);
-    in
-    if lib.isAttrs config then
-      lib.concatStringsSep "\n" (lib.collect lib.isString (mapAttrsRecursive' renderShort config))
-    else
-      renderShort [ ] config;
-
-in
-if !lib.hasAttrByPath path' nixos.config then
-  throw "Couldn't resolve config path '${lib.showOption path'}'"
-else
-  let
-    optionEntry = optionByPath path' nixos.options;
-    configEntry = lib.attrByPath path' null nixos.config;
-  in
-  if recursive then renderRecursive configEntry else renderFull optionEntry configEntry
diff --git a/pkgs/tools/nix/nixos-option/nixos-option.sh b/pkgs/tools/nix/nixos-option/nixos-option.sh
deleted file mode 100644
index c5a977d49456..000000000000
--- a/pkgs/tools/nix/nixos-option/nixos-option.sh
+++ /dev/null
@@ -1,104 +0,0 @@
-#!/bin/bash
-# shellcheck shell=bash
-set -eou pipefail
-
-recursive=false
-no_flake=false
-positional_args=()
-nix_args=()
-flake=""
-
-while [[ $# -gt 0 ]]; do
-  case "$1" in
-    --help)
-      exec man -M @nixosOptionManpage@ 8 nixos-option
-      ;;
-
-    -r|--recursive)
-      recursive=true
-      shift
-      ;;
-
-    -I)
-      nix_args+=("$1" "$2")
-      # Not breaking existing usages of it
-      no_flake=true
-      shift 2
-      ;;
-
-    -F|--flake)
-      flake=$2
-      shift 2
-      ;;
-
-    --no-flake)
-      no_flake=true
-      shift
-      ;;
-
-    --show-trace)
-      nix_args+=("$1")
-      shift
-      ;;
-
-    -*)
-      echo >&2 "Unsupported option $1"
-      exit 1
-      ;;
-
-    *)
-      positional_args+=("$1")
-      shift
-      ;;
-  esac
-done
-
-# Detection order, from high to low:
-# `--flake`
-# $NIXOS_CONFIG
-# nixos-config=<path> in NIX_PATH (normally /etc/nixos/configuration.nix)
-# `-I` (implies `--no-flake`)
-# `--no-flake`
-# /etc/nixos/flake.nix (if exists)
-
-if [[ -z "$flake" ]] && [[ -e /etc/nixos/flake.nix ]] && [[ "$no_flake" == "false" ]]; then
-  flake="$(dirname "$(realpath /etc/nixos/flake.nix)")"
-fi
-
-if [[ -n "$flake" ]]; then
-  echo >&2 "[WARN] Flake support in nixos-option is experimental and has known issues."
-
-  if [[ $flake =~ ^(.*)\#([^\#\"]*)$ ]]; then
-    flake="${BASH_REMATCH[1]}"
-    flakeAttr="${BASH_REMATCH[2]}"
-  fi
-  # Unlike nix cli, builtins.getFlake infer path:// when a path is given
-  # See https://github.com/NixOS/nix/issues/5836
-  if [[ -d "$flake" ]] && [[ -e "$flake/.git" ]] ; then
-    flake="git+file://$(realpath "$flake")"
-  fi
-  if [[ -z "${flakeAttr:-}" ]]; then
-    hostname=$(< /proc/sys/kernel/hostname)
-    if [[ -z "${hostname:-}" ]]; then
-      hostname=default
-    fi
-    flakeAttr="nixosConfigurations.\"$hostname\""
-  else
-    flakeAttr="nixosConfigurations.\"$flakeAttr\""
-  fi
-  nix_args+=(--arg nixos "(builtins.getFlake \"$flake\").$flakeAttr")
-fi
-
-case ${#positional_args[@]} in
-  0) path= ;;
-  # Remove trailing dot if exists, match the behavior of
-  # old nixos-option and make shell completions happy
-  1) path="${positional_args[0]%.}" ;;
-  *) echo >&2 "Only one option path can be provided"; exit 1 ;;
-esac
-
-nix-instantiate "${nix_args[@]}" --eval --json \
-    --argstr path "$path" \
-    --arg recursive "$recursive" \
-    @nixosOptionNix@ \
-| jq -r
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9508dce9689e..1b8b22b46b23 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18075,8 +18075,6 @@ with pkgs;
 
   nix-linter = haskell.lib.compose.justStaticExecutables (haskellPackages.nix-linter);
 
-  nixos-option = callPackage ../tools/nix/nixos-option { };
-
   nix-pin = callPackage ../tools/package-management/nix-pin { };
 
   nix-prefetch-github = with python3Packages;
