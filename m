From: "Ivan Trubach" <mr.trubach@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] nodejs: add separate include and dev outputs
Date: Wed, 14 Aug 2024 16:41:01 +0000
Message-ID: <334662.patch.bd6386107523@nixpkgs.nixlore.dev>
In-Reply-To: <334662@nixpkgs.nixlore.dev>
References: <334662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/334662/commits/bd638610752314fbc8c510eed9ac44720e1bba5a
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change moves Node.js headers to a separate output and removes
unnecessary store references from the embedded config.gypi.

Note that we do not set use_prefix_to_find_headers (configure flag
--use-prefix-to-find-headers), so it should be safe to move the headers
to a separate output.
---
 .../javascript.section.md                     |  4 +-
 .../manual/release-notes/rl-2411.section.md   |  4 +
 pkgs/development/web/nodejs/default.nix       | 80 ++++++++++++++-----
 .../patches/pkgconf-remove-references.patch   | 31 +++++++
 4 files changed, 96 insertions(+), 23 deletions(-)
 create mode 100644 pkgs/development/web/nodejs/patches/pkgconf-remove-references.patch

diff --git a/doc/languages-frameworks/javascript.section.md b/doc/languages-frameworks/javascript.section.md
index 8eb3d1ff39a4..5b5e9da7f245 100644
--- a/doc/languages-frameworks/javascript.section.md
+++ b/doc/languages-frameworks/javascript.section.md
@@ -592,8 +592,8 @@ mkYarnPackage rec {
     yarnPreBuild = ''
       mkdir -p $HOME/.node-gyp/${nodejs.version}
       echo 9 > $HOME/.node-gyp/${nodejs.version}/installVersion
-      ln -sfv ${nodejs}/include $HOME/.node-gyp/${nodejs.version}
-      export npm_config_nodedir=${nodejs}
+      ln -sfv ${lib.getInclude nodejs}/include $HOME/.node-gyp/${nodejs.version}
+      export npm_config_nodedir=${lib.getInclude nodejs}
     '';
   }
   ```
diff --git a/nixos/doc/manual/release-notes/rl-2411.section.md b/nixos/doc/manual/release-notes/rl-2411.section.md
index 29e29afd80ac..990565e485be 100644
--- a/nixos/doc/manual/release-notes/rl-2411.section.md
+++ b/nixos/doc/manual/release-notes/rl-2411.section.md
@@ -89,6 +89,10 @@
   - `transmission-gtk`: `~/.config/transmission`
   - `transmission-daemon` using NixOS module: `${config.services.transmission.home}/.config/transmission-daemon` (defaults to `/var/lib/transmission/.config/transmission-daemon`)
 
+- Node.js headers in `nodejs` package are now in a separate `include` output.
+  Existing Nix code that sets `npm_config_nodedir=${nodejs}` and
+  `--nodedir=${nodejs}` should be updated to use `lib.getInclude nodejs`.
+
 - `androidenv.androidPkgs_9_0` has been removed, and replaced with `androidenv.androidPkgs` for a more complete Android SDK including support for Android 9 and later.
 
 - `grafana` has been updated to version 11.1. This version doesn't support setting `http_addr` to a hostname anymore, an IP address is expected.
diff --git a/pkgs/development/web/nodejs/default.nix b/pkgs/development/web/nodejs/default.nix
index 027d2efc16e5..73cf4d4a199b 100644
--- a/pkgs/development/web/nodejs/default.nix
+++ b/pkgs/development/web/nodejs/default.nix
@@ -140,6 +140,38 @@ let
 
       inherit patches;
 
+      outputs = [
+        "out"
+        "include"
+        "dev"
+        "libv8"
+      ];
+
+      # TODO: remove this once build-support/setup-hooks/multiple-outputs.sh
+      # properly sets outputInclude for include output. Currently it defaults to
+      # $outputDev.
+      outputInclude = "include";
+
+      __structuredAttrs = true;
+
+      outputChecks = {
+        out.disallowedReferences = [
+          "include"
+          "dev"
+          "libv8"
+          openssl.dev
+          zlib.dev
+          libuv.dev
+          icu.dev
+        ];
+
+        libv8.disallowedReferences = [
+          "out"
+          "include"
+          "dev"
+        ];
+      };
+
       strictDeps = true;
 
       env =
@@ -157,22 +189,6 @@ let
           NIX_CFLAGS_COMPILE = "-D__ENVIRONMENT_MAC_OS_X_VERSION_MIN_REQUIRED__=101300 -Wno-macro-redefined";
         };
 
-      buildInputs =
-        [
-          zlib
-          libuv
-          openssl
-          icu
-          # NB: technically, we do not need bash in build inputs since all
-          # scripts are wrappers over the corresponding JS scripts. There are
-          # some packages though that use bash wrappers, e.g. polaris-web.
-          bash
-        ]
-        ++ lib.optionals stdenv.hostPlatform.isDarwin [
-          CoreServices
-          ApplicationServices
-        ];
-
       nativeBuildInputs =
         [
           installShellFiles
@@ -189,18 +205,30 @@ let
           darwin-cctools-only-libtool
         ];
 
+      buildInputs =
+        [
+          zlib
+          libuv
+          openssl
+          icu
+          # For patchShebangsAuto. Technically, we do not need bash in build
+          # inputs since all scripts are wrappers over the corresponding JS
+          # scripts. There are some packages though that use bash wrappers, e.g.
+          # polaris-web.
+          bash
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isDarwin [
+          CoreServices
+          ApplicationServices
+        ];
+
       # We currently rely on Makefile and stdenv for build phases, so do not let
       # ninja’s setup hook to override default stdenv phases.
       dontUseNinjaBuild = true;
       dontUseNinjaCheck = true;
       dontUseNinjaInstall = true;
 
-      outputs = [
-        "out"
-        "libv8"
-      ];
       setOutputFlags = false;
-      moveToDev = false;
 
       configureFlags =
         [
@@ -360,6 +388,13 @@ let
         # libv8 output in Nixpkgs.
         + builtins.readFile ./libv8.sh;
 
+      # Do not use _multioutDevs to avoid accidentally merging files from "$out"
+      # and "$libv8" under "$dev" output.
+      moveToDev = false;
+      preFixup = ''
+        moveToOutput include/node "''${!outputInclude}"
+      '';
+
       passthru.tests = {
         version = testers.testVersion {
           package = finalAttrs.finalPackage;
@@ -448,6 +483,7 @@ in
     patches = [
       ./patches/configure-emulator-node18.patch
       ./patches/configure-armv6-vfpv2.patch
+      ./patches/pkgconf-remove-references.patch
       ./patches/cause-segfault-optnone.patch
       ./patches/disable-darwin-v8-system-instrumentation.patch
       ./patches/bypass-darwin-xcrun-node16.patch
@@ -471,6 +507,7 @@ in
     patches = [
       ./patches/configure-emulator.patch
       ./patches/configure-armv6-vfpv2.patch
+      ./patches/pkgconf-remove-references.patch
       ./patches/cause-segfault-optnone.patch
       ./patches/disable-darwin-v8-system-instrumentation-node19.patch
       ./patches/bypass-darwin-xcrun-node16.patch
@@ -492,6 +529,7 @@ in
     patches = [
       ./patches/configure-emulator.patch
       ./patches/configure-armv6-vfpv2.patch
+      ./patches/pkgconf-remove-references.patch
       ./patches/cause-segfault-optnone.patch
       ./patches/disable-darwin-v8-system-instrumentation-node19.patch
       ./patches/bypass-darwin-xcrun-node16.patch
diff --git a/pkgs/development/web/nodejs/patches/pkgconf-remove-references.patch b/pkgs/development/web/nodejs/patches/pkgconf-remove-references.patch
new file mode 100644
index 000000000000..4d787615c257
--- /dev/null
+++ b/pkgs/development/web/nodejs/patches/pkgconf-remove-references.patch
@@ -0,0 +1,31 @@
+Do not return -I and -L flags because these are recorded in config.gypi
+that gets embedded in the resulting bin/node binary. We’d like to keep
+closure size under control, so avoid unnecessary store references. Note
+that C compiler wrapper from stdenv already uses appropriate flags for
+each build input. That is, configure script only needs to know -l flags
+and a version.
+
+Also note that node-gyp do not use target_defaults from config.gypi.
+https://github.com/nodejs/node-gyp/blob/e6f4ede10cca28e9edeaa85d7830914c5d1499c7/lib/create-config-gypi.js#L50-L53
+
+--- a/configure.py
++++ b/configure.py
+@@ -1034,8 +1034,7 @@ def pkg_config(pkg):
+   pkg_config = os.environ.get('PKG_CONFIG', 'pkg-config')
+   args = []  # Print pkg-config warnings on first round.
+   retval = []
+-  for flag in ['--libs-only-l', '--cflags-only-I',
+-               '--libs-only-L', '--modversion']:
++  for flag in ['--libs-only-l', '--modversion']:
+     args += [flag]
+     if isinstance(pkg, list):
+       args += pkg
+@@ -1052,7 +1051,7 @@ def pkg_config(pkg):
+       return (None, None, None, None)  # No pkg-config/pkgconf installed.
+     retval.append(val)
+     args = ['--silence-errors']
+-  return tuple(retval)
++  return (retval[0], "", "", retval[1])
+ 
+ 
+ def try_check_compiler(cc, lang):
