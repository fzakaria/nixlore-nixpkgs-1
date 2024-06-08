From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: `= "${lib.getExe x}";` -> `= lib.getExe x;`
Date: Sat, 08 Jun 2024 14:31:11 +0000
Message-ID: <318290.patch.dde00caab71b@nixpkgs.nixlore.dev>
In-Reply-To: <318290@nixpkgs.nixlore.dev>
References: <318290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/318290/commits/dde00caab71b187a5145c0cf7a1c8f1473a8e764
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

command used:

    rg ' = "\$\{lib.getExe .*\}";' pkgs/ -l | xe sd ' = "\$\{lib.getExe (.*)\}";' ' = lib.getExe $1;'
---
 .../editors/vim/plugins/utils/vim-utils.nix    |  6 +++---
 .../build-dart-application/hooks/default.nix   |  8 ++++----
 .../node/build-npm-package/hooks/default.nix   |  6 +++---
 .../pkg-config-wrapper/default.nix             |  2 +-
 .../patch-rc-path-hooks/default.nix            |  4 ++--
 pkgs/build-support/writers/scripts.nix         | 12 ++++++------
 pkgs/by-name/aa/aaxtomp3/package.nix           |  2 +-
 pkgs/by-name/ap/appstream-glib/package.nix     |  2 +-
 .../ar/arch-install-scripts/package.nix        |  2 +-
 pkgs/by-name/ba/bashblog/package.nix           |  2 +-
 pkgs/by-name/ba/bats/package.nix               |  6 +++---
 pkgs/by-name/ca/caja-dropbox/package.nix       |  2 +-
 pkgs/by-name/dg/dgoss/package.nix              |  2 +-
 pkgs/by-name/dp/dps8m/package.nix              |  4 ++--
 pkgs/by-name/dr/dropbox-cli/package.nix        |  2 +-
 pkgs/by-name/ea/easyabc/package.nix            |  2 +-
 pkgs/by-name/fi/fig2dev/package.nix            |  2 +-
 .../fl/flatten-references-graph/helpers.nix    |  2 +-
 pkgs/by-name/ga/gammu/package.nix              |  2 +-
 pkgs/by-name/gi/git-ftp/package.nix            |  2 +-
 pkgs/by-name/gn/gnome-desktop/package.nix      |  2 +-
 pkgs/by-name/gn/gnome-shell/package.nix        |  2 +-
 pkgs/by-name/gu/gurk-rs/package.nix            |  2 +-
 pkgs/by-name/gv/gvfs/package.nix               |  2 +-
 .../by-name/kc/kcl-language-server/package.nix |  2 +-
 pkgs/by-name/kc/kclvm/package.nix              |  2 +-
 pkgs/by-name/ke/keepass/package.nix            |  8 ++++----
 pkgs/by-name/ke/keybase/package.nix            |  2 +-
 pkgs/by-name/le/lesspipe/package.nix           |  4 ++--
 pkgs/by-name/li/libglycin/package.nix          |  2 +-
 pkgs/by-name/li/libtool_2/package.nix          |  2 +-
 pkgs/by-name/li/libvirt/package.nix            |  2 +-
 .../lo/locate-dominating-file/package.nix      |  2 +-
 pkgs/by-name/ne/neovide/package.nix            |  2 +-
 .../no/nodejsInstallExecutables/package.nix    |  2 +-
 .../no/nodejsInstallManuals/package.nix        |  2 +-
 pkgs/by-name/op/openvscode-server/package.nix  |  2 +-
 pkgs/by-name/or/orca/package.nix               |  2 +-
 pkgs/by-name/pd/pdfmm/package.nix              |  2 +-
 pkgs/by-name/pi/pict-rs/package.nix            |  2 +-
 pkgs/by-name/po/polkadot/package.nix           |  2 +-
 pkgs/by-name/ps/ps2eps/package.nix             |  2 +-
 pkgs/by-name/qu/quickwit/package.nix           |  2 +-
 pkgs/by-name/ra/racket/minimal.nix             |  2 +-
 .../racket/tests/get-version-and-variant.nix   |  2 +-
 pkgs/by-name/rc/rcs/package.nix                |  2 +-
 pkgs/by-name/st/stumpish/package.nix           |  6 +++---
 pkgs/by-name/st/styx/package.nix               |  4 ++--
 pkgs/by-name/su/surrealdb/package.nix          |  2 +-
 pkgs/by-name/sv/svix-server/package.nix        |  2 +-
 pkgs/by-name/te/terracotta/package.nix         |  2 +-
 pkgs/by-name/ud/udisks/package.nix             |  4 ++--
 pkgs/by-name/un/unix-privesc-check/package.nix |  2 +-
 pkgs/by-name/ve/vector/package.nix             |  2 +-
 pkgs/by-name/vy/vym/package.nix                |  4 ++--
 pkgs/by-name/w3/w3m/package.nix                |  4 ++--
 pkgs/by-name/wo/wox/package.nix                |  4 ++--
 pkgs/by-name/xd/xdg-utils/package.nix          | 18 +++++++++---------
 pkgs/by-name/yo/yoinks/package.nix             |  2 +-
 pkgs/by-name/yo/you-get/package.nix            |  4 ++--
 pkgs/by-name/ze/zeronsd/package.nix            |  2 +-
 pkgs/by-name/zo/zoneminder/package.nix         |  2 +-
 pkgs/by-name/zs/zsh-powerlevel10k/package.nix  |  2 +-
 .../gnome/extensions/gsconnect/default.nix     |  2 +-
 .../applications-menu/default.nix              |  2 +-
 .../wingpanel-indicators/keyboard/default.nix  |  2 +-
 .../compilers/llvm/common/flang/tests.nix      |  2 +-
 pkgs/development/misc/resholve/test.nix        |  8 ++++----
 .../git-annex-adapter/default.nix              |  2 +-
 .../python-modules/netmap/default.nix          |  2 +-
 .../python-modules/nextcord/default.nix        |  2 +-
 .../python-modules/notify-py/default.nix       |  4 ++--
 .../python-modules/pinecone/default.nix        |  2 +-
 .../python-modules/pylama/default.nix          |  2 +-
 .../python-modules/pypandoc/default.nix        |  2 +-
 .../python-modules/pypass/default.nix          |  8 ++++----
 .../python-modules/temporalio/default.nix      |  2 +-
 pkgs/development/python-modules/yq/default.nix |  2 +-
 .../tools/database/indradb/default.nix         |  4 ++--
 .../tools/flatpak-builder/default.nix          |  8 ++++----
 pkgs/development/tools/ocaml/merlin/4.x.nix    |  4 ++--
 .../development/tools/ocaml/merlin/default.nix |  4 ++--
 .../gear/kdegraphics-thumbnailers/default.nix  |  2 +-
 .../linux/minimal-bootstrap/bash/default.nix   |  4 ++--
 pkgs/servers/home-assistant/default.nix        |  2 +-
 pkgs/servers/sql/postgresql/generic.nix        |  2 +-
 pkgs/stdenv/linux/stage0.nix                   |  2 +-
 .../misc/opentelemetry-collector/releases.nix  |  2 +-
 88 files changed, 138 insertions(+), 138 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
index 503d467a42b7..664e9802553b 100644
--- a/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
+++ b/pkgs/applications/editors/vim/plugins/utils/vim-utils.nix
@@ -444,7 +444,7 @@ rec {
       name = "vim-gen-doc-hook";
       propagatedBuildInputs = [ vim ];
       substitutions = {
-        vimBinary = "${lib.getExe vim}";
+        vimBinary = lib.getExe vim;
         inherit rtpPath;
       };
       meta.license = lib.licenses.mit;
@@ -457,7 +457,7 @@ rec {
       name = "vim-command-check-hook";
       propagatedBuildInputs = [ neovim-unwrapped ];
       substitutions = {
-        vimBinary = "${lib.getExe neovim-unwrapped}";
+        vimBinary = lib.getExe neovim-unwrapped;
         inherit rtpPath;
       };
       meta.license = lib.licenses.mit;
@@ -470,7 +470,7 @@ rec {
       name = "neovim-require-check-hook";
       propagatedBuildInputs = [ neovim-unwrapped ];
       substitutions = {
-        nvimBinary = "${lib.getExe neovim-unwrapped}";
+        nvimBinary = lib.getExe neovim-unwrapped;
         inherit rtpPath;
       };
       meta.license = lib.licenses.mit;
diff --git a/pkgs/build-support/dart/build-dart-application/hooks/default.nix b/pkgs/build-support/dart/build-dart-application/hooks/default.nix
index 9d649843e044..433758cbf1f6 100644
--- a/pkgs/build-support/dart/build-dart-application/hooks/default.nix
+++ b/pkgs/build-support/dart/build-dart-application/hooks/default.nix
@@ -10,8 +10,8 @@
 {
   dartConfigHook = makeSetupHook {
     name = "dart-config-hook";
-    substitutions.yq = "${lib.getExe yq}";
-    substitutions.jq = "${lib.getExe jq}";
+    substitutions.yq = lib.getExe yq;
+    substitutions.jq = lib.getExe jq;
     substitutions.python3 = lib.getExe (python3.withPackages (ps: with ps; [ pyyaml ]));
     substitutions.packageGraphScript = ../../pub2nix/package-graph.py;
     substitutions.workspacePackageConfigScript = ../workspace-package-config.py;
@@ -19,8 +19,8 @@
   } ./dart-config-hook.sh;
   dartBuildHook = makeSetupHook {
     name = "dart-build-hook";
-    substitutions.yq = "${lib.getExe yq}";
-    substitutions.jq = "${lib.getExe jq}";
+    substitutions.yq = lib.getExe yq;
+    substitutions.jq = lib.getExe jq;
     meta.license = lib.licenses.mit;
   } ./dart-build-hook.sh;
   dartInstallHook = makeSetupHook {
diff --git a/pkgs/build-support/node/build-npm-package/hooks/default.nix b/pkgs/build-support/node/build-npm-package/hooks/default.nix
index ee7e7c60bcd2..a6fde7753c7e 100644
--- a/pkgs/build-support/node/build-npm-package/hooks/default.nix
+++ b/pkgs/build-support/node/build-npm-package/hooks/default.nix
@@ -25,8 +25,8 @@
       # Specify `diff`, `jq`, and `prefetch-npm-deps` by abspath to ensure that the user's build
       # inputs do not cause us to find the wrong binaries.
       diff = "${diffutils}/bin/diff";
-      jq = "${lib.getExe jq}";
-      prefetchNpmDeps = "${lib.getExe prefetch-npm-deps}";
+      jq = lib.getExe jq;
+      prefetchNpmDeps = lib.getExe prefetch-npm-deps;
 
       nodeVersion = nodejs.version;
       nodeVersionMajor = lib.versions.major nodejs.version;
@@ -50,7 +50,7 @@
       })
     ];
     substitutions = {
-      jq = "${lib.getExe jq}";
+      jq = lib.getExe jq;
     };
     meta.license = lib.licenses.mit;
   } ./npm-install-hook.sh;
diff --git a/pkgs/build-support/pkg-config-wrapper/default.nix b/pkgs/build-support/pkg-config-wrapper/default.nix
index 95409f1637dd..a09005c7e594 100644
--- a/pkgs/build-support/pkg-config-wrapper/default.nix
+++ b/pkgs/build-support/pkg-config-wrapper/default.nix
@@ -134,7 +134,7 @@ stdenv.mkDerivation {
           wrapperName
           ;
         inherit (targetPlatform) darwinMinVersion;
-        expandResponseParams = "${lib.getExe expand-response-params}";
+        expandResponseParams = lib.getExe expand-response-params;
       };
 
     in
diff --git a/pkgs/build-support/setup-hooks/patch-rc-path-hooks/default.nix b/pkgs/build-support/setup-hooks/patch-rc-path-hooks/default.nix
index 406c7d5d9a99..70ff6abda5f8 100644
--- a/pkgs/build-support/setup-hooks/patch-rc-path-hooks/default.nix
+++ b/pkgs/build-support/setup-hooks/patch-rc-path-hooks/default.nix
@@ -22,7 +22,7 @@ in
   patchRcPathCsh = makeSetupHook {
     name = "patch-rc-path-csh";
     substitutions = {
-      sed = "${lib.getExe gnused}";
+      sed = lib.getExe gnused;
     };
     meta = {
       description = "Setup-hook to inject source-time PATH prefix to a Csh script";
@@ -47,7 +47,7 @@ in
   patchRcPathPosix = makeSetupHook {
     name = "patch-rc-path-posix";
     substitutions = {
-      sed = "${lib.getExe gnused}";
+      sed = lib.getExe gnused;
     };
     meta = {
       description = "Setup-hook to inject source-time PATH prefix to a POSIX shell script";
diff --git a/pkgs/build-support/writers/scripts.nix b/pkgs/build-support/writers/scripts.nix
index 79b45e56e15c..d2ccbdc1c6bf 100644
--- a/pkgs/build-support/writers/scripts.nix
+++ b/pkgs/build-support/writers/scripts.nix
@@ -332,9 +332,9 @@ rec {
   writeBash =
     name: argsOrScript:
     if lib.isAttrs argsOrScript && !lib.isDerivation argsOrScript then
-      makeScriptWriter (argsOrScript // { interpreter = "${lib.getExe pkgs.bashNonInteractive}"; }) name
+      makeScriptWriter (argsOrScript // { interpreter = lib.getExe pkgs.bashNonInteractive; }) name
     else
-      makeScriptWriter { interpreter = "${lib.getExe pkgs.bashNonInteractive}"; } name argsOrScript;
+      makeScriptWriter { interpreter = lib.getExe pkgs.bashNonInteractive; } name argsOrScript;
 
   /**
     Like writeScriptBin but the first line is a shebang to bash
@@ -408,13 +408,13 @@ rec {
       makeScriptWriter (
         argsOrScript
         // {
-          interpreter = "${lib.getExe pkgs.dash}";
+          interpreter = lib.getExe pkgs.dash;
           check = argsOrScript.check or "${lib.getExe pkgs.dash} -n";
         }
       ) name
     else
       makeScriptWriter {
-        interpreter = "${lib.getExe pkgs.dash}";
+        interpreter = lib.getExe pkgs.dash;
         check = "${lib.getExe pkgs.dash} -n";
       } name argsOrScript;
 
@@ -614,7 +614,7 @@ rec {
         "babashka"
       ])
       // {
-        interpreter = "${lib.getExe babashka}";
+        interpreter = lib.getExe babashka;
       }
     ) name;
 
@@ -1155,7 +1155,7 @@ rec {
     makeScriptWriter (
       (removeAttrs args [ "libraries" ])
       // {
-        interpreter = "${lib.getExe (pkgs.perl.withPackages (p: libraries))}";
+        interpreter = lib.getExe (pkgs.perl.withPackages (p: libraries));
       }
     ) name;
 
diff --git a/pkgs/by-name/aa/aaxtomp3/package.nix b/pkgs/by-name/aa/aaxtomp3/package.nix
index 9dd83b9d05f2..da9bd3e54574 100644
--- a/pkgs/by-name/aa/aaxtomp3/package.nix
+++ b/pkgs/by-name/aa/aaxtomp3/package.nix
@@ -46,7 +46,7 @@ resholve.mkDerivation (finalAttrs: {
       "bin/aaxtomp3"
       "bin/interactiveaaxtomp3"
     ];
-    interpreter = "${lib.getExe bash}";
+    interpreter = lib.getExe bash;
     inputs = [
       bc
       coreutils
diff --git a/pkgs/by-name/ap/appstream-glib/package.nix b/pkgs/by-name/ap/appstream-glib/package.nix
index 8244001df2d9..aacf057a7b49 100644
--- a/pkgs/by-name/ap/appstream-glib/package.nix
+++ b/pkgs/by-name/ap/appstream-glib/package.nix
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     (replaceVars ./paths.patch {
-      pngquant = "${lib.getExe pngquant}";
+      pngquant = lib.getExe pngquant;
     })
   ];
 
diff --git a/pkgs/by-name/ar/arch-install-scripts/package.nix b/pkgs/by-name/ar/arch-install-scripts/package.nix
index 76d55514a4e5..391f1a7b1b42 100644
--- a/pkgs/by-name/ar/arch-install-scripts/package.nix
+++ b/pkgs/by-name/ar/arch-install-scripts/package.nix
@@ -73,7 +73,7 @@ resholve.mkDerivation (finalAttrs: {
       ];
 
       # "none" for no shebang, "${lib.getExe bash}" for bash, etc.
-      interpreter = "${lib.getExe bash}";
+      interpreter = lib.getExe bash;
 
       # packages resholve should resolve executables from
       inputs = [
diff --git a/pkgs/by-name/ba/bashblog/package.nix b/pkgs/by-name/ba/bashblog/package.nix
index b4f95d419425..a10f338a07d4 100644
--- a/pkgs/by-name/ba/bashblog/package.nix
+++ b/pkgs/by-name/ba/bashblog/package.nix
@@ -16,7 +16,7 @@ let
   # As bashblog supports various markdown processors
   # we can set flags to enable a certain processor
   markdownpl_path = "${perlPackages.TextMarkdown}/bin/Markdown.pl";
-  pandoc_path = "${lib.getExe pandoc}";
+  pandoc_path = lib.getExe pandoc;
 
 in
 stdenv.mkDerivation {
diff --git a/pkgs/by-name/ba/bats/package.nix b/pkgs/by-name/ba/bats/package.nix
index 2f8f69cff7fd..eb9c537c5938 100644
--- a/pkgs/by-name/ba/bats/package.nix
+++ b/pkgs/by-name/ba/bats/package.nix
@@ -53,7 +53,7 @@ resholve.mkDerivation (finalAttrs: {
         "libexec/bats-core/*"
         "lib/bats-core/*"
       ];
-      interpreter = "${lib.getExe bash}";
+      interpreter = lib.getExe bash;
       inputs = [
         bash
         coreutils
@@ -102,8 +102,8 @@ resholve.mkDerivation (finalAttrs: {
         "$BATS_TEST_NAME" = true;
         "${placeholder "out"}/libexec/bats-core/bats-exec-test" = true;
         "$BATS_LINE_REFERENCE_FORMAT" = "comma_line";
-        "$BATS_LOCKING_IMPLEMENTATION" = "${lib.getExe flock}";
-        "$parallel_binary_name" = "${lib.getExe parallel}";
+        "$BATS_LOCKING_IMPLEMENTATION" = lib.getExe flock;
+        "$parallel_binary_name" = lib.getExe parallel;
         "${placeholder "out"}/libexec/bats-core/bats-preprocess" = true;
       };
       execer = [
diff --git a/pkgs/by-name/ca/caja-dropbox/package.nix b/pkgs/by-name/ca/caja-dropbox/package.nix
index a475d82ea3e1..3ac201932913 100644
--- a/pkgs/by-name/ca/caja-dropbox/package.nix
+++ b/pkgs/by-name/ca/caja-dropbox/package.nix
@@ -14,7 +14,7 @@
 }:
 
 let
-  dropboxd = "${lib.getExe dropbox}";
+  dropboxd = lib.getExe dropbox;
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "caja-dropbox";
diff --git a/pkgs/by-name/dg/dgoss/package.nix b/pkgs/by-name/dg/dgoss/package.nix
index e4aee3dbe31e..e46adcc79057 100644
--- a/pkgs/by-name/dg/dgoss/package.nix
+++ b/pkgs/by-name/dg/dgoss/package.nix
@@ -24,7 +24,7 @@ resholve.mkDerivation (finalAttrs: {
   solutions = {
     default = {
       scripts = [ "bin/dgoss" ];
-      interpreter = "${lib.getExe bash}";
+      interpreter = lib.getExe bash;
       inputs = [
         coreutils
         gnused
diff --git a/pkgs/by-name/dp/dps8m/package.nix b/pkgs/by-name/dp/dps8m/package.nix
index fd42ea033261..6bc03c03f4a7 100644
--- a/pkgs/by-name/dp/dps8m/package.nix
+++ b/pkgs/by-name/dp/dps8m/package.nix
@@ -23,8 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   env = {
     ENV = "${coreutils-full}/bin/env";
-    GREP = "${lib.getExe gnugrep}";
-    SED = "${lib.getExe gnused}";
+    GREP = lib.getExe gnugrep;
+    SED = lib.getExe gnused;
     PREFIX = placeholder "out";
   };
 
diff --git a/pkgs/by-name/dr/dropbox-cli/package.nix b/pkgs/by-name/dr/dropbox-cli/package.nix
index 7418a89863a6..2e22ae3fba1d 100644
--- a/pkgs/by-name/dr/dropbox-cli/package.nix
+++ b/pkgs/by-name/dr/dropbox-cli/package.nix
@@ -15,7 +15,7 @@
 
 let
   version = "2024.04.17";
-  dropboxd = "${lib.getExe dropbox}";
+  dropboxd = lib.getExe dropbox;
 in
 stdenv.mkDerivation {
   pname = "dropbox-cli";
diff --git a/pkgs/by-name/ea/easyabc/package.nix b/pkgs/by-name/ea/easyabc/package.nix
index d6b7b97ae748..0a3d6f0e0cea 100644
--- a/pkgs/by-name/ea/easyabc/package.nix
+++ b/pkgs/by-name/ea/easyabc/package.nix
@@ -27,7 +27,7 @@ python3.pkgs.buildPythonApplication {
     (replaceVars ./hardcoded-paths.patch {
       fluidsynth = "${fluidsynth}/lib/libfluidsynth.so";
       soundfont = "${soundfont-fluid}/share/soundfonts/FluidR3_GM2-2.sf2";
-      ghostscript = "${lib.getExe ghostscript}";
+      ghostscript = lib.getExe ghostscript;
     })
   ];
 
diff --git a/pkgs/by-name/fi/fig2dev/package.nix b/pkgs/by-name/fi/fig2dev/package.nix
index d09a5ca6788d..27cc8be5515b 100644
--- a/pkgs/by-name/fi/fig2dev/package.nix
+++ b/pkgs/by-name/fi/fig2dev/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ makeWrapper ];
   buildInputs = [ libpng ];
 
-  env.GSEXE = "${lib.getExe ghostscript}";
+  env.GSEXE = lib.getExe ghostscript;
 
   configureFlags = [ "--enable-transfig" ];
 
diff --git a/pkgs/by-name/fl/flatten-references-graph/helpers.nix b/pkgs/by-name/fl/flatten-references-graph/helpers.nix
index 14dcc229d29f..2a78e84446f5 100644
--- a/pkgs/by-name/fl/flatten-references-graph/helpers.nix
+++ b/pkgs/by-name/fl/flatten-references-graph/helpers.nix
@@ -8,7 +8,7 @@ let
   writeCheckedBashBin =
     name:
     let
-      interpreter = "${lib.getExe bash}";
+      interpreter = lib.getExe bash;
     in
     writers.makeScriptWriter {
       inherit interpreter;
diff --git a/pkgs/by-name/ga/gammu/package.nix b/pkgs/by-name/ga/gammu/package.nix
index 25975124e06d..30e5277e356e 100644
--- a/pkgs/by-name/ga/gammu/package.nix
+++ b/pkgs/by-name/ga/gammu/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     ./bashcomp-dir.patch
     ./systemd.patch
     (replaceVars ./gammu-config-dialog.patch {
-      dialog = "${lib.getExe dialog}";
+      dialog = lib.getExe dialog;
     })
   ];
 
diff --git a/pkgs/by-name/gi/git-ftp/package.nix b/pkgs/by-name/gi/git-ftp/package.nix
index 057b8823f2ed..f46c75c1015b 100644
--- a/pkgs/by-name/gi/git-ftp/package.nix
+++ b/pkgs/by-name/gi/git-ftp/package.nix
@@ -51,7 +51,7 @@ resholve.mkDerivation (finalAttrs: {
   solutions = {
     git-ftp = {
       scripts = [ "bin/git-ftp" ];
-      interpreter = "${lib.getExe bash}";
+      interpreter = lib.getExe bash;
       inputs = [
         coreutils
         git
diff --git a/pkgs/by-name/gn/gnome-desktop/package.nix b/pkgs/by-name/gn/gnome-desktop/package.nix
index 8a971d1f4b94..76e13aa1a7e4 100644
--- a/pkgs/by-name/gn/gnome-desktop/package.nix
+++ b/pkgs/by-name/gn/gnome-desktop/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = lib.optionals stdenv.hostPlatform.isLinux [
     (replaceVars ./bubblewrap-paths.patch {
-      bubblewrap_bin = "${lib.getExe bubblewrap}";
+      bubblewrap_bin = lib.getExe bubblewrap;
       inherit (builtins) storeDir;
     })
   ];
diff --git a/pkgs/by-name/gn/gnome-shell/package.nix b/pkgs/by-name/gn/gnome-shell/package.nix
index a760dc4e0ad3..de114c49ebb1 100644
--- a/pkgs/by-name/gn/gnome-shell/package.nix
+++ b/pkgs/by-name/gn/gnome-shell/package.nix
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     (replaceVars ./fix-paths.patch {
       glib_compile_schemas = "${glib.dev}/bin/glib-compile-schemas";
       gsettings = "${glib.bin}/bin/gsettings";
-      unzip = "${lib.getExe unzip}";
+      unzip = lib.getExe unzip;
     })
 
     # Use absolute path for libshew installation to make our patched gobject-introspection
diff --git a/pkgs/by-name/gu/gurk-rs/package.nix b/pkgs/by-name/gu/gurk-rs/package.nix
index ca85b78132cc..80364f30f2c9 100644
--- a/pkgs/by-name/gu/gurk-rs/package.nix
+++ b/pkgs/by-name/gu/gurk-rs/package.nix
@@ -43,7 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       with stdenvNoCC.hostPlatform; (isDarwin && isx86_64)
     ) "-framework AppKit";
     OPENSSL_NO_VENDOR = true;
-    PROTOC = "${lib.getExe pkgsBuildHost.protobuf}";
+    PROTOC = lib.getExe pkgsBuildHost.protobuf;
   };
 
   useNextest = true;
diff --git a/pkgs/by-name/gv/gvfs/package.nix b/pkgs/by-name/gv/gvfs/package.nix
index 47dabc4388c7..8f2aac672e02 100644
--- a/pkgs/by-name/gv/gvfs/package.nix
+++ b/pkgs/by-name/gv/gvfs/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     (replaceVars ./hardcode-ssh-path.patch {
-      ssh_program = "${lib.getExe openssh}";
+      ssh_program = lib.getExe openssh;
     })
   ];
 
diff --git a/pkgs/by-name/kc/kcl-language-server/package.nix b/pkgs/by-name/kc/kcl-language-server/package.nix
index b88bbd88604f..3cfa1aca3304 100644
--- a/pkgs/by-name/kc/kcl-language-server/package.nix
+++ b/pkgs/by-name/kc/kcl-language-server/package.nix
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cargoHash = "sha256-FulW9qNVVZtOoRfm+NPwQENJU9Ib1GBzcjHxk5QS70g=";
 
   env = {
-    PROTOC = "${lib.getExe protobuf}";
+    PROTOC = lib.getExe protobuf;
     PROTOC_INCLUDE = "${protobuf}/include";
   };
 
diff --git a/pkgs/by-name/kc/kclvm/package.nix b/pkgs/by-name/kc/kclvm/package.nix
index 6b3475e712da..4a5980d64b38 100644
--- a/pkgs/by-name/kc/kclvm/package.nix
+++ b/pkgs/by-name/kc/kclvm/package.nix
@@ -19,7 +19,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   };
 
   env = {
-    PROTOC = "${lib.getExe protobuf}";
+    PROTOC = lib.getExe protobuf;
     PROTOC_INCLUDE = "${protobuf}/include";
   };
 
diff --git a/pkgs/by-name/ke/keepass/package.nix b/pkgs/by-name/ke/keepass/package.nix
index ed423dea0490..b9092654e02a 100644
--- a/pkgs/by-name/ke/keepass/package.nix
+++ b/pkgs/by-name/ke/keepass/package.nix
@@ -71,11 +71,11 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     (replaceVars ./fix-paths.patch {
-      xsel = "${lib.getExe xsel}";
-      xprop = "${lib.getExe xprop}";
-      xdotool = "${lib.getExe xdotool}";
+      xsel = lib.getExe xsel;
+      xprop = lib.getExe xprop;
+      xdotool = lib.getExe xdotool;
       uname = "${coreutils}/bin/uname";
-      whereis = "${lib.getExe unixtools.whereis}";
+      whereis = lib.getExe unixtools.whereis;
       gsettings = "${glib}/bin/gsettings";
     })
   ];
diff --git a/pkgs/by-name/ke/keybase/package.nix b/pkgs/by-name/ke/keybase/package.nix
index 4f5e80447736..323eb13b4553 100644
--- a/pkgs/by-name/ke/keybase/package.nix
+++ b/pkgs/by-name/ke/keybase/package.nix
@@ -30,7 +30,7 @@ buildGoModule (finalAttrs: {
 
   patches = [
     (replaceVars ./fix-paths-keybase.patch {
-      gpg = "${lib.getExe gnupg}";
+      gpg = lib.getExe gnupg;
       gpg2 = "${gnupg}/bin/gpg2";
     })
   ];
diff --git a/pkgs/by-name/le/lesspipe/package.nix b/pkgs/by-name/le/lesspipe/package.nix
index a741f40f9cf3..cf883e3e7c14 100644
--- a/pkgs/by-name/le/lesspipe/package.nix
+++ b/pkgs/by-name/le/lesspipe/package.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     ${resholve.phraseSolution "lesspipe.sh" {
       scripts = [ "bin/lesspipe.sh" ];
-      interpreter = "${lib.getExe bash}";
+      interpreter = lib.getExe bash;
       inputs = [
         coreutils
         file
@@ -172,7 +172,7 @@ stdenv.mkDerivation (finalAttrs: {
     }}
     ${resholve.phraseSolution "lesscomplete" {
       scripts = [ "bin/lesscomplete" ];
-      interpreter = "${lib.getExe bash}";
+      interpreter = lib.getExe bash;
       inputs = [
         coreutils
         file
diff --git a/pkgs/by-name/li/libglycin/package.nix b/pkgs/by-name/li/libglycin/package.nix
index 5cf95fae263c..4e1e21fcb108 100644
--- a/pkgs/by-name/li/libglycin/package.nix
+++ b/pkgs/by-name/li/libglycin/package.nix
@@ -145,7 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
         }
         (
           replaceVars ./patch-vendor-hook.sh {
-            bwrap = "${lib.getExe bubblewrap}";
+            bwrap = lib.getExe bubblewrap;
             jq = "${buildPackages.jq}/bin/jq";
             sponge = "${buildPackages.moreutils}/bin/sponge";
           }
diff --git a/pkgs/by-name/li/libtool_2/package.nix b/pkgs/by-name/li/libtool_2/package.nix
index 042f75278559..de7b01d00c65 100644
--- a/pkgs/by-name/li/libtool_2/package.nix
+++ b/pkgs/by-name/li/libtool_2/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # FILECMD was added in libtool 2.4.7; previous versions hardwired `/usr/bin/file`
   #   https://lists.gnu.org/archive/html/autotools-announce/2022-03/msg00000.html
-  env.FILECMD = "${lib.getExe file}";
+  env.FILECMD = lib.getExe file;
 
   postPatch =
     # libtool commit da2e352735722917bf0786284411262195a6a3f6 changed
diff --git a/pkgs/by-name/li/libvirt/package.nix b/pkgs/by-name/li/libvirt/package.nix
index b0330cb761f1..be67363870a9 100644
--- a/pkgs/by-name/li/libvirt/package.nix
+++ b/pkgs/by-name/li/libvirt/package.nix
@@ -134,7 +134,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals enableZfs [
     (replaceVars ./0002-substitute-zfs-and-zpool-commands.patch {
-      zfs = "${lib.getExe zfs}";
+      zfs = lib.getExe zfs;
       zpool = "${zfs}/bin/zpool";
     })
   ];
diff --git a/pkgs/by-name/lo/locate-dominating-file/package.nix b/pkgs/by-name/lo/locate-dominating-file/package.nix
index 3e711e1bd7f1..c25eeedc79ac 100644
--- a/pkgs/by-name/lo/locate-dominating-file/package.nix
+++ b/pkgs/by-name/lo/locate-dominating-file/package.nix
@@ -59,7 +59,7 @@ resholve.mkDerivation {
 
   solutions.default = {
     scripts = [ "bin/locate-dominating-file" ];
-    interpreter = "${lib.getExe bash}";
+    interpreter = lib.getExe bash;
     inputs = [
       coreutils
       getopt
diff --git a/pkgs/by-name/ne/neovide/package.nix b/pkgs/by-name/ne/neovide/package.nix
index 954dda5790a1..bf0673ff17f3 100644
--- a/pkgs/by-name/ne/neovide/package.nix
+++ b/pkgs/by-name/ne/neovide/package.nix
@@ -65,7 +65,7 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } (finalAttrs: {
         ln -s ${externals} $out/third_party/externals
       '';
 
-    SKIA_GN_COMMAND = "${lib.getExe gn}";
+    SKIA_GN_COMMAND = lib.getExe gn;
     SKIA_NINJA_COMMAND = "${ninja}/bin/ninja";
   };
 
diff --git a/pkgs/by-name/no/nodejsInstallExecutables/package.nix b/pkgs/by-name/no/nodejsInstallExecutables/package.nix
index a63be4d96c95..1adc2f56b062 100644
--- a/pkgs/by-name/no/nodejsInstallExecutables/package.nix
+++ b/pkgs/by-name/no/nodejsInstallExecutables/package.nix
@@ -15,7 +15,7 @@ makeSetupHook {
   ];
   substitutions = {
     hostNode = "${nodejs}/bin/node";
-    jq = "${lib.getExe jq}";
+    jq = lib.getExe jq;
   };
   meta.license = lib.licenses.mit;
 } ./hook.sh
diff --git a/pkgs/by-name/no/nodejsInstallManuals/package.nix b/pkgs/by-name/no/nodejsInstallManuals/package.nix
index 01c692cb1be7..095dc939b36b 100644
--- a/pkgs/by-name/no/nodejsInstallManuals/package.nix
+++ b/pkgs/by-name/no/nodejsInstallManuals/package.nix
@@ -9,7 +9,7 @@ makeSetupHook {
   name = "nodejs-install-manuals";
   propagatedBuildInputs = [ installShellFiles ];
   substitutions = {
-    jq = "${lib.getExe jq}";
+    jq = lib.getExe jq;
   };
   meta.license = lib.licenses.mit;
 } ./hook.sh
diff --git a/pkgs/by-name/op/openvscode-server/package.nix b/pkgs/by-name/op/openvscode-server/package.nix
index b29cb8cca5d3..0dcab5d6aa4d 100644
--- a/pkgs/by-name/op/openvscode-server/package.nix
+++ b/pkgs/by-name/op/openvscode-server/package.nix
@@ -97,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
     npm_config_progress = false;
 
     # for --fixup-lockfile
-    prefetchNpmDeps = "${lib.getExe prefetch-npm-deps}";
+    prefetchNpmDeps = lib.getExe prefetch-npm-deps;
     forceGitDeps = true;
 
   };
diff --git a/pkgs/by-name/or/orca/package.nix b/pkgs/by-name/or/orca/package.nix
index bc3f0b414cf6..10ff2cf8f9ab 100644
--- a/pkgs/by-name/or/orca/package.nix
+++ b/pkgs/by-name/or/orca/package.nix
@@ -81,7 +81,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
     (replaceVars ./fix-paths.patch {
       pgrep = "${procps}/bin/pgrep";
-      xkbcomp = "${lib.getExe xkbcomp}";
+      xkbcomp = lib.getExe xkbcomp;
     })
   ];
 
diff --git a/pkgs/by-name/pd/pdfmm/package.nix b/pkgs/by-name/pd/pdfmm/package.nix
index a1ecf1b11727..51db00fd1533 100644
--- a/pkgs/by-name/pd/pdfmm/package.nix
+++ b/pkgs/by-name/pd/pdfmm/package.nix
@@ -31,7 +31,7 @@ resholve.mkDerivation (finalAttrs: {
     scripts = [
       "bin/pdfmm"
     ];
-    interpreter = "${lib.getExe bash}";
+    interpreter = lib.getExe bash;
     inputs = [
       coreutils
       ghostscript
diff --git a/pkgs/by-name/pi/pict-rs/package.nix b/pkgs/by-name/pi/pict-rs/package.nix
index 33b16fe4efe8..252c0987f99c 100644
--- a/pkgs/by-name/pi/pict-rs/package.nix
+++ b/pkgs/by-name/pi/pict-rs/package.nix
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env = {
     # needed for internal protobuf c wrapper library
-    PROTOC = "${lib.getExe protobuf}";
+    PROTOC = lib.getExe protobuf;
     PROTOC_INCLUDE = "${protobuf}/include";
   };
 
diff --git a/pkgs/by-name/po/polkadot/package.nix b/pkgs/by-name/po/polkadot/package.nix
index 04aceb450666..34af8d603cf4 100644
--- a/pkgs/by-name/po/polkadot/package.nix
+++ b/pkgs/by-name/po/polkadot/package.nix
@@ -73,7 +73,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env = {
     OPENSSL_NO_VENDOR = 1;
-    PROTOC = "${lib.getExe protobuf}";
+    PROTOC = lib.getExe protobuf;
     ROCKSDB_LIB_DIR = "${rocksdb}/lib";
   };
 
diff --git a/pkgs/by-name/ps/ps2eps/package.nix b/pkgs/by-name/ps/ps2eps/package.nix
index 4baddce21407..c72bbd334273 100644
--- a/pkgs/by-name/ps/ps2eps/package.nix
+++ b/pkgs/by-name/ps/ps2eps/package.nix
@@ -19,7 +19,7 @@ perlPackages.buildPerlPackage rec {
   };
   patches = [
     (replaceVars ./hardcode-deps.patch {
-      gs = "${lib.getExe ghostscript}";
+      gs = lib.getExe ghostscript;
       # bbox cannot be substituted here because replaceVars doesn't know what
       # will be the $out path of the main derivation
       bbox = null;
diff --git a/pkgs/by-name/qu/quickwit/package.nix b/pkgs/by-name/qu/quickwit/package.nix
index d7e85640f128..9f46d80ced17 100644
--- a/pkgs/by-name/qu/quickwit/package.nix
+++ b/pkgs/by-name/qu/quickwit/package.nix
@@ -86,7 +86,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     CARGO_PROFILE_RELEASE_CODEGEN_UNITS = "1";
 
     # needed for internal protobuf c wrapper library
-    PROTOC = "${lib.getExe protobuf}";
+    PROTOC = lib.getExe protobuf;
     PROTOC_INCLUDE = "${protobuf}/include";
   };
 
diff --git a/pkgs/by-name/ra/racket/minimal.nix b/pkgs/by-name/ra/racket/minimal.nix
index 6b047e3e8f06..73825c5b082c 100644
--- a/pkgs/by-name/ra/racket/minimal.nix
+++ b/pkgs/by-name/ra/racket/minimal.nix
@@ -109,7 +109,7 @@ stdenv.mkDerivation (finalAttrs: {
       writers.makeScriptWriter (
         removeAttrs config [ "libraries" ]
         // {
-          interpreter = "${lib.getExe finalAttrs.finalPackage}";
+          interpreter = lib.getExe finalAttrs.finalPackage;
         }
       ) nameOrPath;
     writeScriptBin = name: finalAttrs.passthru.writeScript "/bin/${name}";
diff --git a/pkgs/by-name/ra/racket/tests/get-version-and-variant.nix b/pkgs/by-name/ra/racket/tests/get-version-and-variant.nix
index f49d2e15b2e1..971ffdd18824 100644
--- a/pkgs/by-name/ra/racket/tests/get-version-and-variant.nix
+++ b/pkgs/by-name/ra/racket/tests/get-version-and-variant.nix
@@ -34,7 +34,7 @@ runCommandLocal "racket-test-get-version-and-variant"
             output = "$(racket -e '(require launcher/launcher) (display (current-launcher-variant))')";
           }
           {
-            expectation = "${lib.getExe racket}";
+            expectation = lib.getExe racket;
             output = "$(racket -e '(require compiler/find-exe) (display (find-exe))')";
           }
         ]
diff --git a/pkgs/by-name/rc/rcs/package.nix b/pkgs/by-name/rc/rcs/package.nix
index 2cec872d286e..9d6713540f54 100644
--- a/pkgs/by-name/rc/rcs/package.nix
+++ b/pkgs/by-name/rc/rcs/package.nix
@@ -24,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   env = {
     NIX_CFLAGS_COMPILE = "-std=c99";
-    ac_cv_path_ED = "${lib.getExe ed}";
+    ac_cv_path_ED = lib.getExe ed;
     DIFF = "${diffutils}/bin/diff";
     DIFF3 = "${diffutils}/bin/diff3";
   };
diff --git a/pkgs/by-name/st/stumpish/package.nix b/pkgs/by-name/st/stumpish/package.nix
index 21b96290b845..edd23ce8aeb0 100644
--- a/pkgs/by-name/st/stumpish/package.nix
+++ b/pkgs/by-name/st/stumpish/package.nix
@@ -29,9 +29,9 @@ stdenv.mkDerivation {
 
   patches = [
     (replaceVars ./paths.patch {
-      sed = "${lib.getExe gnused}";
-      xprop = "${lib.getExe xprop}";
-      rlwrap = "${lib.getExe rlwrap}";
+      sed = lib.getExe gnused;
+      xprop = lib.getExe xprop;
+      rlwrap = lib.getExe rlwrap;
       tput = "${ncurses}/bin/tput";
     })
   ];
diff --git a/pkgs/by-name/st/styx/package.nix b/pkgs/by-name/st/styx/package.nix
index 82bb0fe964dd..009afda0b9be 100644
--- a/pkgs/by-name/st/styx/package.nix
+++ b/pkgs/by-name/st/styx/package.nix
@@ -24,8 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-f6iA/nHpKnm3BALoQq8SzdcSzJLCFSferEf69SpgD2Y=";
   };
 
-  server = "${lib.getExe caddy}";
-  linkcheck = "${lib.getExe linkchecker}";
+  server = lib.getExe caddy;
+  linkcheck = lib.getExe linkchecker;
 
   nativeBuildInputs = [ asciidoctor ];
 
diff --git a/pkgs/by-name/su/surrealdb/package.nix b/pkgs/by-name/su/surrealdb/package.nix
index 45cdb5ebb9fd..42e40c2dbf75 100644
--- a/pkgs/by-name/su/surrealdb/package.nix
+++ b/pkgs/by-name/su/surrealdb/package.nix
@@ -50,7 +50,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ++ lib.optional hasRocksDB "storage-rocksdb";
 
   env = {
-    PROTOC = "${lib.getExe protobuf}";
+    PROTOC = lib.getExe protobuf;
     PROTOC_INCLUDE = "${protobuf}/include";
   }
   // lib.optionalAttrs hasRocksDB {
diff --git a/pkgs/by-name/sv/svix-server/package.nix b/pkgs/by-name/sv/svix-server/package.nix
index eeb0b5770d8a..4581d401878f 100644
--- a/pkgs/by-name/sv/svix-server/package.nix
+++ b/pkgs/by-name/sv/svix-server/package.nix
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env = {
     # needed for internal protobuf c wrapper library
-    PROTOC = "${lib.getExe protobuf}";
+    PROTOC = lib.getExe protobuf;
     PROTOC_INCLUDE = "${protobuf}/include";
 
     OPENSSL_NO_VENDOR = 1;
diff --git a/pkgs/by-name/te/terracotta/package.nix b/pkgs/by-name/te/terracotta/package.nix
index fbf666f0a4ca..b25ceea57ea6 100644
--- a/pkgs/by-name/te/terracotta/package.nix
+++ b/pkgs/by-name/te/terracotta/package.nix
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # Use easytier from inputs instead
     (replaceVars ./0002-nix-use-easytier-from-nix-input.patch {
       TERRACOTTA_ET_PATH = easytier;
-      TERRACOTTA_ET_EXE = "${lib.getExe easytier}";
+      TERRACOTTA_ET_EXE = lib.getExe easytier;
       TERRACOTTA_ET_CLI = "${easytier}/bin/easytier-cli";
     })
   ];
diff --git a/pkgs/by-name/ud/udisks/package.nix b/pkgs/by-name/ud/udisks/package.nix
index 40e911858577..9a105d273ce6 100644
--- a/pkgs/by-name/ud/udisks/package.nix
+++ b/pkgs/by-name/ud/udisks/package.nix
@@ -61,8 +61,8 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     (replaceVars ./fix-paths.patch {
       false = "${coreutils}/bin/false";
-      mdadm = "${lib.getExe mdadm}";
-      sed = "${lib.getExe gnused}";
+      mdadm = lib.getExe mdadm;
+      sed = lib.getExe gnused;
       sh = "${bash}/bin/sh";
       sleep = "${coreutils}/bin/sleep";
       true = "${coreutils}/bin/true";
diff --git a/pkgs/by-name/un/unix-privesc-check/package.nix b/pkgs/by-name/un/unix-privesc-check/package.nix
index 67666147510c..d3a29316bb32 100644
--- a/pkgs/by-name/un/unix-privesc-check/package.nix
+++ b/pkgs/by-name/un/unix-privesc-check/package.nix
@@ -35,7 +35,7 @@ resholve.mkDerivation (finalAttrs: {
   solutions = {
     unix-privesc-check = {
       scripts = [ "bin/unix-privesc-check" ];
-      interpreter = "${lib.getExe bash}";
+      interpreter = lib.getExe bash;
       inputs = [
         gawk
         bash
diff --git a/pkgs/by-name/ve/vector/package.nix b/pkgs/by-name/ve/vector/package.nix
index b4db0e0cd44e..1e50541df1c0 100644
--- a/pkgs/by-name/ve/vector/package.nix
+++ b/pkgs/by-name/ve/vector/package.nix
@@ -88,7 +88,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     RUST_MIN_STACK = 33554432;
 
     # needed for internal protobuf c wrapper library
-    PROTOC = "${lib.getExe protobuf}";
+    PROTOC = lib.getExe protobuf;
     RUSTONIG_SYSTEM_LIBONIG = true;
 
     # upstream forces openssl/vendored
diff --git a/pkgs/by-name/vy/vym/package.nix b/pkgs/by-name/vy/vym/package.nix
index 4d442e8d56be..00ad8413bb2c 100644
--- a/pkgs/by-name/vy/vym/package.nix
+++ b/pkgs/by-name/vy/vym/package.nix
@@ -36,8 +36,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     (replaceVars ./patches/0000-fix-zip-paths.diff {
-      zipPath = "${lib.getExe zip}";
-      unzipPath = "${lib.getExe unzip}";
+      zipPath = lib.getExe zip;
+      unzipPath = lib.getExe unzip;
     })
   ];
 
diff --git a/pkgs/by-name/w3/w3m/package.nix b/pkgs/by-name/w3/w3m/package.nix
index b21fe0ad55ba..8a4a3497621c 100644
--- a/pkgs/by-name/w3/w3m/package.nix
+++ b/pkgs/by-name/w3/w3m/package.nix
@@ -53,8 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
 
     # we must set these so that the generated files (e.g. w3mhelp.cgi) contain
     # the correct paths.
-    PERL = "${lib.getExe perl}";
-    MAN = "${lib.getExe man}";
+    PERL = lib.getExe perl;
+    MAN = lib.getExe man;
 
     # for w3mimgdisplay
     # see: https://bbs.archlinux.org/viewtopic.php?id=196093
diff --git a/pkgs/by-name/wo/wox/package.nix b/pkgs/by-name/wo/wox/package.nix
index f16afd9039f2..1562dc107116 100644
--- a/pkgs/by-name/wo/wox/package.nix
+++ b/pkgs/by-name/wo/wox/package.nix
@@ -42,11 +42,11 @@ buildGoModule (finalAttrs: {
 
   patches = [
     (replaceVars ./plugin-host-python.patch {
-      python3-path = "${lib.getExe python3}";
+      python3-path = lib.getExe python3;
       plugin-host-python = "${finalAttrs.passthru.plugin-host-python}/bin/.run-wrapped";
     })
     (replaceVars ./plugin-host-nodejs.patch {
-      nodejs-path = "${lib.getExe nodejs}";
+      nodejs-path = lib.getExe nodejs;
       plugin-host-nodejs = "${finalAttrs.passthru.plugin-host-nodejs}/node-host.js";
     })
   ];
diff --git a/pkgs/by-name/xd/xdg-utils/package.nix b/pkgs/by-name/xd/xdg-utils/package.nix
index 695dfde00615..6eecff91c3b6 100644
--- a/pkgs/by-name/xd/xdg-utils/package.nix
+++ b/pkgs/by-name/xd/xdg-utils/package.nix
@@ -60,7 +60,7 @@ let
   solutions = [
     {
       scripts = [ "bin/xdg-desktop-icon" ];
-      interpreter = "${lib.getExe bash}";
+      interpreter = lib.getExe bash;
       inputs = commonDeps ++ [ xdg-user-dirs ];
       execer = [
         "cannot:${xdg-user-dirs}/bin/xdg-user-dir"
@@ -76,7 +76,7 @@ let
 
     {
       scripts = [ "bin/xdg-desktop-menu" ];
-      interpreter = "${lib.getExe bash}";
+      interpreter = lib.getExe bash;
       inputs = commonDeps ++ [ gawk ];
       fake.external = commonFakes;
       keep."$KDE_SESSION_VERSION" = true;
@@ -85,7 +85,7 @@ let
 
     {
       scripts = [ "bin/xdg-email" ];
-      interpreter = "${lib.getExe bash}";
+      interpreter = lib.getExe bash;
       inputs = commonDeps ++ [
         gawk
         glib.bin
@@ -117,7 +117,7 @@ let
 
     {
       scripts = [ "bin/xdg-icon-resource" ];
-      interpreter = "${lib.getExe bash}";
+      interpreter = lib.getExe bash;
       inputs = commonDeps;
       fake.external = commonFakes;
       keep."$KDE_SESSION_VERSION" = true;
@@ -126,7 +126,7 @@ let
 
     {
       scripts = [ "bin/xdg-mime" ];
-      interpreter = "${lib.getExe bash}";
+      interpreter = lib.getExe bash;
       inputs = commonDeps ++ [
         file
         gawk
@@ -165,7 +165,7 @@ let
 
     {
       scripts = [ "bin/xdg-open" ];
-      interpreter = "${lib.getExe bash}";
+      interpreter = lib.getExe bash;
       inputs = commonDeps ++ [
         hostname
         glib.bin
@@ -205,7 +205,7 @@ let
 
     {
       scripts = [ "bin/xdg-screensaver" ];
-      interpreter = "${lib.getExe bash}";
+      interpreter = lib.getExe bash;
       inputs = commonDeps ++ [
         hostname
         perl
@@ -245,7 +245,7 @@ let
 
     {
       scripts = [ "bin/xdg-settings" ];
-      interpreter = "${lib.getExe bash}";
+      interpreter = lib.getExe bash;
       inputs = commonDeps ++ [
         jq
         "${placeholder "out"}/bin"
@@ -275,7 +275,7 @@ let
 
     {
       scripts = [ "bin/xdg-terminal" ];
-      interpreter = "${lib.getExe bash}";
+      interpreter = lib.getExe bash;
       inputs = commonDeps ++ [
         bash
         glib.bin
diff --git a/pkgs/by-name/yo/yoinks/package.nix b/pkgs/by-name/yo/yoinks/package.nix
index 2bd3fe441067..281c77b0ea80 100644
--- a/pkgs/by-name/yo/yoinks/package.nix
+++ b/pkgs/by-name/yo/yoinks/package.nix
@@ -30,7 +30,7 @@ buildNpmPackage (finalAttrs: {
       --prefix PATH : ${lib.makeBinPath [ yt-dlp ]}
   '';
 
-  env.FFMPEG_BIN = "${lib.getExe ffmpeg-headless}";
+  env.FFMPEG_BIN = lib.getExe ffmpeg-headless;
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
diff --git a/pkgs/by-name/yo/you-get/package.nix b/pkgs/by-name/yo/you-get/package.nix
index 432e635a7744..eebb62620fa0 100644
--- a/pkgs/by-name/yo/you-get/package.nix
+++ b/pkgs/by-name/yo/you-get/package.nix
@@ -23,8 +23,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   patches = [
     (replaceVars ./ffmpeg-path.patch {
-      ffmpeg = "${lib.getExe ffmpeg}";
-      ffprobe = "${lib.getExe ffmpeg}";
+      ffmpeg = lib.getExe ffmpeg;
+      ffprobe = lib.getExe ffmpeg;
       version = lib.getVersion ffmpeg;
     })
   ];
diff --git a/pkgs/by-name/ze/zeronsd/package.nix b/pkgs/by-name/ze/zeronsd/package.nix
index 020c1216ba7f..5aa5339efe4a 100644
--- a/pkgs/by-name/ze/zeronsd/package.nix
+++ b/pkgs/by-name/ze/zeronsd/package.nix
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [ openssl ];
   nativeBuildInputs = [ pkg-config ];
 
-  env.RUSTFMT = "${lib.getExe rustfmt}";
+  env.RUSTFMT = lib.getExe rustfmt;
 
   # Integration tests try to access the ZeroTier API which requires an API token.
   # https://github.com/zerotier/zeronsd/blob/v0.5.2/tests/service/network.rs#L10
diff --git a/pkgs/by-name/zo/zoneminder/package.nix b/pkgs/by-name/zo/zoneminder/package.nix
index fdd78849dc70..1cc33cbef30d 100644
--- a/pkgs/by-name/zo/zoneminder/package.nix
+++ b/pkgs/by-name/zo/zoneminder/package.nix
@@ -85,7 +85,7 @@ let
 
   user = "zoneminder";
   dirName = "zoneminder";
-  perlBin = "${lib.getExe perl}";
+  perlBin = lib.getExe perl;
 
 in
 stdenv.mkDerivation rec {
diff --git a/pkgs/by-name/zs/zsh-powerlevel10k/package.nix b/pkgs/by-name/zs/zsh-powerlevel10k/package.nix
index 49fd1a3e53e1..88a08d44d3d5 100644
--- a/pkgs/by-name/zs/zsh-powerlevel10k/package.nix
+++ b/pkgs/by-name/zs/zsh-powerlevel10k/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   patches = [
     (replaceVars ./gitstatusd.patch {
-      gitstatusdPath = "${lib.getExe gitstatus}";
+      gitstatusdPath = lib.getExe gitstatus;
     })
   ];
 
diff --git a/pkgs/desktops/gnome/extensions/gsconnect/default.nix b/pkgs/desktops/gnome/extensions/gsconnect/default.nix
index b1b02d21bc26..54577d929664 100644
--- a/pkgs/desktops/gnome/extensions/gsconnect/default.nix
+++ b/pkgs/desktops/gnome/extensions/gsconnect/default.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Make typelibs available in the extension
     (replaceVars ./fix-paths.patch {
       gapplication = "${glib.bin}/bin/gapplication";
-      gjs = "${lib.getExe gjs}";
+      gjs = lib.getExe gjs;
       # Replaced in postPatch
       typelibPath = null;
     })
diff --git a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/applications-menu/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/applications-menu/default.nix
index abbb4025e10f..6c223018d854 100644
--- a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/applications-menu/default.nix
+++ b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/applications-menu/default.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
 
   patches = [
     (replaceVars ./fix-paths.patch {
-      bc = "${lib.getExe bc}";
+      bc = lib.getExe bc;
     })
   ];
 
diff --git a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/keyboard/default.nix b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/keyboard/default.nix
index 30424a01f764..eb911dc86987 100644
--- a/pkgs/desktops/pantheon/desktop/wingpanel-indicators/keyboard/default.nix
+++ b/pkgs/desktops/pantheon/desktop/wingpanel-indicators/keyboard/default.nix
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
   patches = [
     (replaceVars ./fix-paths.patch {
-      gkbd_keyboard_display = "${lib.getExe libgnomekbd}";
+      gkbd_keyboard_display = lib.getExe libgnomekbd;
     })
   ];
 
diff --git a/pkgs/development/compilers/llvm/common/flang/tests.nix b/pkgs/development/compilers/llvm/common/flang/tests.nix
index 621d96bd219a..adf679e85066 100644
--- a/pkgs/development/compilers/llvm/common/flang/tests.nix
+++ b/pkgs/development/compilers/llvm/common/flang/tests.nix
@@ -4,7 +4,7 @@
   flang,
 }:
 let
-  flangExe = "${lib.getExe flang}";
+  flangExe = lib.getExe flang;
   writeHello = ''
     cat > hello.f90 <<'EOF'
     program hello
diff --git a/pkgs/development/misc/resholve/test.nix b/pkgs/development/misc/resholve/test.nix
index 99bec063ede7..71c092c1c967 100644
--- a/pkgs/development/misc/resholve/test.nix
+++ b/pkgs/development/misc/resholve/test.nix
@@ -177,7 +177,7 @@ rec {
       install conjure.sh $out/bin/conjure.sh
       ${resholve.phraseSolution "conjure" {
         scripts = [ "bin/conjure.sh" ];
-        interpreter = "${lib.getExe bash}";
+        interpreter = lib.getExe bash;
         inputs = [ module1 ];
         fake = {
           external = [
@@ -221,7 +221,7 @@ rec {
     PKG_PARSED = "${lib.makeBinPath parsed_packages}";
 
     # explicit interpreter for demo suite; maybe some better way...
-    INTERP = "${lib.getExe bash}";
+    INTERP = lib.getExe bash;
 
     checkPhase = ''
       echo removing parse tests matching no${stdenv.buildPlatform.uname.system}
@@ -252,7 +252,7 @@ rec {
     resholve.writeScript "resholved-script"
       {
         inputs = [ file ];
-        interpreter = "${lib.getExe bash}";
+        interpreter = lib.getExe bash;
       }
       ''
         echo "Hello"
@@ -262,7 +262,7 @@ rec {
     resholve.writeScriptBin "resholved-script-bin"
       {
         inputs = [ file ];
-        interpreter = "${lib.getExe bash}";
+        interpreter = lib.getExe bash;
       }
       ''
         echo "Hello"
diff --git a/pkgs/development/python-modules/git-annex-adapter/default.nix b/pkgs/development/python-modules/git-annex-adapter/default.nix
index 131f1bbbfeb8..aa1087436360 100644
--- a/pkgs/development/python-modules/git-annex-adapter/default.nix
+++ b/pkgs/development/python-modules/git-annex-adapter/default.nix
@@ -40,7 +40,7 @@ buildPythonPackage rec {
       hash = "sha256-UcRTKzD3sbXGIuxj4JzZDnvjTYyWVkfeWgKiZ1rAlus=";
     })
     (replaceVars ./git-annex-path.patch {
-      gitAnnex = "${lib.getExe git-annex}";
+      gitAnnex = lib.getExe git-annex;
     })
   ];
 
diff --git a/pkgs/development/python-modules/netmap/default.nix b/pkgs/development/python-modules/netmap/default.nix
index d671efdf797e..74137e0ce2e5 100644
--- a/pkgs/development/python-modules/netmap/default.nix
+++ b/pkgs/development/python-modules/netmap/default.nix
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
 
   patches = [
     (replaceVars ./nmap-path.patch {
-      nmap = "${lib.getExe nmap}";
+      nmap = lib.getExe nmap;
     })
   ];
 
diff --git a/pkgs/development/python-modules/nextcord/default.nix b/pkgs/development/python-modules/nextcord/default.nix
index c8081657bc03..4d254d6d92fd 100644
--- a/pkgs/development/python-modules/nextcord/default.nix
+++ b/pkgs/development/python-modules/nextcord/default.nix
@@ -35,7 +35,7 @@ buildPythonPackage rec {
 
   patches = [
     (replaceVars ./paths.patch {
-      ffmpeg = "${lib.getExe ffmpeg}";
+      ffmpeg = lib.getExe ffmpeg;
       libopus = "${libopus}/lib/libopus${stdenv.hostPlatform.extensions.sharedLibrary}";
     })
   ];
diff --git a/pkgs/development/python-modules/notify-py/default.nix b/pkgs/development/python-modules/notify-py/default.nix
index 96fc7be7157e..a598ef6b4907 100644
--- a/pkgs/development/python-modules/notify-py/default.nix
+++ b/pkgs/development/python-modules/notify-py/default.nix
@@ -33,13 +33,13 @@ buildPythonPackage rec {
       # hardcode paths to aplay and notify-send
       (replaceVars ./linux-paths.patch {
         aplay = "${alsa-utils}/bin/aplay";
-        notifysend = "${lib.getExe libnotify}";
+        notifysend = lib.getExe libnotify;
       })
     ]
     ++ lib.optionals stdenv.hostPlatform.isDarwin [
       # hardcode path to which
       (replaceVars ./darwin-paths.patch {
-        which = "${lib.getExe which}";
+        which = lib.getExe which;
       })
     ];
 
diff --git a/pkgs/development/python-modules/pinecone/default.nix b/pkgs/development/python-modules/pinecone/default.nix
index 21842b3f26b9..8a9e206095af 100644
--- a/pkgs/development/python-modules/pinecone/default.nix
+++ b/pkgs/development/python-modules/pinecone/default.nix
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     maturinBuildHook
   ];
 
-  env.PROTOC = "${lib.getExe buildPackages.protobuf}";
+  env.PROTOC = lib.getExe buildPackages.protobuf;
 
   dependencies = [
     httpx
diff --git a/pkgs/development/python-modules/pylama/default.nix b/pkgs/development/python-modules/pylama/default.nix
index f1f37daf354e..80345f9d3244 100644
--- a/pkgs/development/python-modules/pylama/default.nix
+++ b/pkgs/development/python-modules/pylama/default.nix
@@ -31,7 +31,7 @@ let
 
     patches = [
       (replaceVars ./paths.patch {
-        git = "${lib.getExe git}";
+        git = lib.getExe git;
       })
       ./pytest-9.1-compat.patch
       ./setuptools-82-compat.patch
diff --git a/pkgs/development/python-modules/pypandoc/default.nix b/pkgs/development/python-modules/pypandoc/default.nix
index 09cbbff11803..e085e9c2bd8a 100644
--- a/pkgs/development/python-modules/pypandoc/default.nix
+++ b/pkgs/development/python-modules/pypandoc/default.nix
@@ -23,7 +23,7 @@ buildPythonPackage rec {
 
   patches = [
     (replaceVars ./static-pandoc-path.patch {
-      pandoc = "${lib.getExe pandoc}";
+      pandoc = lib.getExe pandoc;
       pandocVersion = pandoc.version;
     })
     ./skip-tests.patch
diff --git a/pkgs/development/python-modules/pypass/default.nix b/pkgs/development/python-modules/pypass/default.nix
index 56e68c0b4f1f..b746899b61c9 100644
--- a/pkgs/development/python-modules/pypass/default.nix
+++ b/pkgs/development/python-modules/pypass/default.nix
@@ -32,11 +32,11 @@ buildPythonPackage (finalAttrs: {
   # Set absolute nix store paths to the executables that pypass uses
   patches = [
     (replaceVars ./mark-executables.patch {
-      git_exec = "${lib.getExe gitMinimal}";
-      grep_exec = "${lib.getExe gnugrep}";
+      git_exec = lib.getExe gitMinimal;
+      grep_exec = lib.getExe gnugrep;
       gpg_exec = "${gnupg}/bin/gpg2";
-      tree_exec = "${lib.getExe tree}";
-      xclip_exec = "${lib.getExe xclip}";
+      tree_exec = lib.getExe tree;
+      xclip_exec = lib.getExe xclip;
     })
   ];
 
diff --git a/pkgs/development/python-modules/temporalio/default.nix b/pkgs/development/python-modules/temporalio/default.nix
index 8fa06750a0d0..d1f012b13a9a 100644
--- a/pkgs/development/python-modules/temporalio/default.nix
+++ b/pkgs/development/python-modules/temporalio/default.nix
@@ -52,7 +52,7 @@ buildPythonPackage rec {
     maturin
   ];
 
-  env.PROTOC = "${lib.getExe buildPackages.protobuf}";
+  env.PROTOC = lib.getExe buildPackages.protobuf;
 
   dependencies = [
     nexusrpc
diff --git a/pkgs/development/python-modules/yq/default.nix b/pkgs/development/python-modules/yq/default.nix
index ec1e95917b7f..3028c2ebbbc7 100644
--- a/pkgs/development/python-modules/yq/default.nix
+++ b/pkgs/development/python-modules/yq/default.nix
@@ -25,7 +25,7 @@ buildPythonPackage rec {
 
   patches = [
     (replaceVars ./jq-path.patch {
-      jq = "${lib.getExe jq}";
+      jq = lib.getExe jq;
     })
   ];
 
diff --git a/pkgs/development/tools/database/indradb/default.nix b/pkgs/development/tools/database/indradb/default.nix
index c54e88f3446d..4a32adb175f8 100644
--- a/pkgs/development/tools/database/indradb/default.nix
+++ b/pkgs/development/tools/database/indradb/default.nix
@@ -35,7 +35,7 @@ in
 
     buildAndTestSubdir = "server";
 
-    env.PROTOC = "${lib.getExe protobuf}";
+    env.PROTOC = lib.getExe protobuf;
 
     nativeBuildInputs = [
       rustfmt
@@ -54,7 +54,7 @@ in
 
     cargoHash = "sha256-wehQU0EOSkxQatoViqBJwgu4LG7NsbKjVZvKE6SoOFs=";
 
-    env.PROTOC = "${lib.getExe protobuf}";
+    env.PROTOC = lib.getExe protobuf;
 
     nativeBuildInputs = [
       rustfmt
diff --git a/pkgs/development/tools/flatpak-builder/default.nix b/pkgs/development/tools/flatpak-builder/default.nix
index cd214df14c82..c97791549b2a 100644
--- a/pkgs/development/tools/flatpak-builder/default.nix
+++ b/pkgs/development/tools/flatpak-builder/default.nix
@@ -73,14 +73,14 @@ stdenv.mkDerivation (finalAttrs: {
 
     # Hardcode paths
     (replaceVars ./fix-paths.patch {
-      brz = "${lib.getExe breezy}";
+      brz = lib.getExe breezy;
       cp = "${coreutils}/bin/cp";
       patch = "${patch}/bin/patch";
-      tar = "${lib.getExe gnutar}";
+      tar = lib.getExe gnutar;
       bsdunzip = "${libarchive}/bin/bsdunzip";
       rpm2cpio = "${rpm}/bin/rpm2cpio";
-      cpio = "${lib.getExe cpio}";
-      git = "${lib.getExe gitMinimal}";
+      cpio = lib.getExe cpio;
+      git = lib.getExe gitMinimal;
       rofilesfuse = "${ostree}/bin/rofiles-fuse";
       strip = "${binutils}/bin/strip";
       eustrip = "${elfutils}/bin/eu-strip";
diff --git a/pkgs/development/tools/ocaml/merlin/4.x.nix b/pkgs/development/tools/ocaml/merlin/4.x.nix
index 233ab8a8d07b..e90a5f095354 100644
--- a/pkgs/development/tools/ocaml/merlin/4.x.nix
+++ b/pkgs/development/tools/ocaml/merlin/4.x.nix
@@ -76,8 +76,8 @@ buildDunePackage {
     in
     [
       (replaceVars (if old-patch then ./fix-paths.patch else ./fix-paths2.patch) {
-        dot-merlin-reader = "${lib.getExe dot-merlin-reader}";
-        dune = "${lib.getExe dune}";
+        dot-merlin-reader = lib.getExe dot-merlin-reader;
+        dune = lib.getExe dune;
       })
     ];
 
diff --git a/pkgs/development/tools/ocaml/merlin/default.nix b/pkgs/development/tools/ocaml/merlin/default.nix
index a50935904500..22db80795311 100644
--- a/pkgs/development/tools/ocaml/merlin/default.nix
+++ b/pkgs/development/tools/ocaml/merlin/default.nix
@@ -26,8 +26,8 @@ buildDunePackage rec {
 
   patches = [
     (replaceVars ./fix-paths.patch {
-      dot-merlin-reader = "${lib.getExe dot-merlin-reader}";
-      dune = "${lib.getExe dune_2}";
+      dot-merlin-reader = lib.getExe dot-merlin-reader;
+      dune = lib.getExe dune_2;
     })
     # https://github.com/ocaml/merlin/pull/1798
     (fetchpatch {
diff --git a/pkgs/kde/gear/kdegraphics-thumbnailers/default.nix b/pkgs/kde/gear/kdegraphics-thumbnailers/default.nix
index f66fc0741c42..fc9e6e3d30f1 100644
--- a/pkgs/kde/gear/kdegraphics-thumbnailers/default.nix
+++ b/pkgs/kde/gear/kdegraphics-thumbnailers/default.nix
@@ -11,7 +11,7 @@ mkKdeDerivation {
     # Hardcode patches to Ghostscript so PDF thumbnails work OOTB.
     # Intentionally not doing the same for dvips because TeX is big.
     (replaceVars ./gs-paths.patch {
-      gs = "${lib.getExe ghostscript}";
+      gs = lib.getExe ghostscript;
     })
   ];
 }
diff --git a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
index 7f96da7d5871..82055d44a2d9 100644
--- a/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
+++ b/pkgs/os-specific/linux/minimal-bootstrap/bash/default.nix
@@ -65,7 +65,7 @@ bootBash.runCommand "${pname}-${version}"
       derivationWithMeta (
         {
           inherit name buildCommand;
-          builder = "${lib.getExe bash}";
+          builder = lib.getExe bash;
           args = [
             "-e"
             (builtins.toFile "bash-builder.sh" ''
@@ -86,7 +86,7 @@ bootBash.runCommand "${pname}-${version}"
           ];
           passAsFile = [ "buildCommand" ];
 
-          SHELL = "${lib.getExe bash}";
+          SHELL = lib.getExe bash;
           PATH =
             if !env ? nativeBuildInputs then
               defaultBinPath
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 77afb3539a51..b85d12d05c20 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -209,7 +209,7 @@ python3Packages.buildPythonApplication rec {
 
     # Patch path to ffmpeg binary
     (replaceVars ./patches/ffmpeg-path.patch {
-      ffmpeg = "${lib.getExe ffmpeg-headless}";
+      ffmpeg = lib.getExe ffmpeg-headless;
     })
 
     (replaceVars ./patches/coreutils-path.patch {
diff --git a/pkgs/servers/sql/postgresql/generic.nix b/pkgs/servers/sql/postgresql/generic.nix
index be292d7d7af3..369b06ea7434 100644
--- a/pkgs/servers/sql/postgresql/generic.nix
+++ b/pkgs/servers/sql/postgresql/generic.nix
@@ -302,7 +302,7 @@ stdenv'.mkDerivation (finalAttrs: {
   }
   // lib.optionalAttrs perlSupport { PERL = lib.getExe perl; }
   // lib.optionalAttrs pythonSupport { PYTHON = lib.getExe python3; }
-  // lib.optionalAttrs tclSupport { TCLSH = "${lib.getExe tcl}"; };
+  // lib.optionalAttrs tclSupport { TCLSH = lib.getExe tcl; };
 
   configureFlags =
     let
diff --git a/pkgs/stdenv/linux/stage0.nix b/pkgs/stdenv/linux/stage0.nix
index eec78b570d5c..a1d1bbd7e2e9 100644
--- a/pkgs/stdenv/linux/stage0.nix
+++ b/pkgs/stdenv/linux/stage0.nix
@@ -95,7 +95,7 @@ if minbootSupported then
             libc
             ;
           bintools = minimal-bootstrap.binutils-static;
-          runtimeShell = "${lib.getExe minimal-bootstrap.bash}";
+          runtimeShell = lib.getExe minimal-bootstrap.bash;
         };
         coreutils = minimal-bootstrap.coreutils-static;
         gnugrep = minimal-bootstrap.gnugrep-static;
diff --git a/pkgs/tools/misc/opentelemetry-collector/releases.nix b/pkgs/tools/misc/opentelemetry-collector/releases.nix
index 9184e3be9178..7efd29d23739 100644
--- a/pkgs/tools/misc/opentelemetry-collector/releases.nix
+++ b/pkgs/tools/misc/opentelemetry-collector/releases.nix
@@ -12,7 +12,7 @@
 }:
 let
   # This is the tool OTEL uses to build their distributions.
-  builder = "${lib.getExe opentelemetry-collector-builder}";
+  builder = lib.getExe opentelemetry-collector-builder;
 
   # Keep the version in sync with the builder.
   version = "0.155.0";
