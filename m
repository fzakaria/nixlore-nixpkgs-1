From: "Pratham Patel" <prathampatel@thefossguy.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linux: get `CONFIG_MODULES` from the structured config
Date: Fri, 13 Nov 2026 08:53:57 +0000
Message-ID: <587564.patch.fce24b98c8af@nixpkgs.nixlore.dev>
In-Reply-To: <587564@nixpkgs.nixlore.dev>
References: <587564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587564/commits/fce24b98c8af769f88fff90697d6bf0187e9c01b
X-GitHub-Login: thefossguy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Up until now, `buildLinux` always _forced_ `CONFIG_MODULES` as `=y`.
Which meant that `structuredExtraConfig.MODULES = lib.kernel.no` only
affected the `.configfile` attribute, not the `.config` attribute, on
which `isModular` depends.

I followed the same approach that `withRust` uses.

Tested with:
```
$ nix repl
Nix 2.34.9
Type :? for help.
nix-repl> canonical_nixpkgs = import <nixpkgs> {}

nix-repl> lib = canonical_nixpkgs.lib

nix-repl> (canonical_nixpkgs.linux_latest.override { argsOverride = { defconfig = "tinyconfig"; enableCommonConfig = false; structuredExtraConfig = { MODULES = lib.kernel.no; }; }; }).config.isYes "MODULES"
true

nix-repl> ((import ./. {}).linux_latest.override { argsOverride = { defconfig = "tinyconfig"; enableCommonConfig = false; structuredExtraConfig = { MODULES = lib.kernel.no; }; }; }).config.isYes "MODULES"
false
```
---
 pkgs/os-specific/linux/kernel/build.nix   | 37 +++++++++++++++--------
 pkgs/os-specific/linux/kernel/generic.nix | 13 +++++++-
 2 files changed, 37 insertions(+), 13 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/build.nix b/pkgs/os-specific/linux/kernel/build.nix
index bb0604fe95cb..a653947bb034 100644
--- a/pkgs/os-specific/linux/kernel/build.nix
+++ b/pkgs/os-specific/linux/kernel/build.nix
@@ -210,8 +210,8 @@ lib.makeOverridable (
     outputs = [
       "out"
       "dev"
-    ]
-    ++ lib.optional isModular "modules";
+      "modules"
+    ];
 
     # We remove a bunch of stuff that is symlinked from other places to save space,
     # which trips the broken symlink check. So, just skip it. We'll know if it explodes.
@@ -477,9 +477,11 @@ lib.makeOverridable (
 
       ln -s "$buildRoot/vmlinux" "$dev/"
 
-      if [[ -v modules ]]; then
-        unlink $modules/lib/modules/${modDirVersion}/build
-      fi
+      ${lib.optionalString isModular ''
+        if [[ -v modules ]]; then
+          unlink $modules/lib/modules/${modDirVersion}/build
+        fi
+      ''}
 
       # !!! No documentation on how much of the source tree must be kept
       # If/when kernel builds fail due to missing files, you can add
@@ -540,13 +542,24 @@ lib.makeOverridable (
       # Delete empty directories
       find -empty -type d -delete
 
-      if [[ -v modules ]]; then
-        # Replace the individual kmodigest single‐module certificates (see
-        # `common-flags.nix`) with a concatenated `modules.cer`.
-        cd -- "$modules/lib/modules/${modDirVersion}"
-        sed 's/$/\.cer/' modules.order | xargs -d'\n' cat > modules.cer
-        sed 's/$/\.cer/' modules.order | xargs -d'\n' rm
-      fi
+      ${
+        if isModular then
+          ''
+            if [[ -v modules ]]; then
+              # Replace the individual kmodigest single‐module certificates (see
+              # `common-flags.nix`) with a concatenated `modules.cer`.
+              cd -- "$modules/lib/modules/${modDirVersion}"
+              sed 's/$/\.cer/' modules.order | xargs -d'\n' cat > modules.cer
+              sed 's/$/\.cer/' modules.order | xargs -d'\n' rm
+            fi
+          ''
+        else
+          ''
+            # Nothing is installed here with `CONFIG_MODULES=n` but this
+            # output is always expected.
+            mkdir -p "$modules"
+          ''
+      }
     '';
 
     stripDebugList = [
diff --git a/pkgs/os-specific/linux/kernel/generic.nix b/pkgs/os-specific/linux/kernel/generic.nix
index cb5befcab839..1e3b011b2b6f 100644
--- a/pkgs/os-specific/linux/kernel/generic.nix
+++ b/pkgs/os-specific/linux/kernel/generic.nix
@@ -160,6 +160,17 @@ lib.makeOverridable (
 
     withRust = ((configfile.moduleStructuredConfig.settings.RUST or { }).tristate or null) == "y";
 
+    # `CONFIG_MODULES` is enabled by almost all `*defconfig`s, so unless
+    # explicitly disabled, assume that it is enabled.
+    isModular = let
+      modules = configfile.moduleStructuredConfig.settings.MODULES or { };
+      value =
+        if (modules.freeform or null) != null then
+          modules.freeform
+        else
+          modules.tristate or null;
+    in value != "n";
+
     configfile = stdenv.mkDerivation {
       inherit
         autoModules
@@ -292,7 +303,7 @@ lib.makeOverridable (
         pos = builtins.unsafeGetAttrPos "version" args;
 
         config = {
-          CONFIG_MODULES = "y";
+          CONFIG_MODULES = if isModular then "y" else "n";
           CONFIG_FW_LOADER = "y";
           CONFIG_RUST = if withRust then "y" else "n";
         };
