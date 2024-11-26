From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vim, neovim: format with nixfmt-rfc-style
Date: Tue, 26 Nov 2024 20:33:42 +0000
Message-ID: <359401.patch.a3c0f947f91b@nixpkgs.nixlore.dev>
In-Reply-To: <359401@nixpkgs.nixlore.dev>
References: <359401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359401/commits/a3c0f947f91bbd1b6d1705440ad1b96426f17b55
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/neovim.nix             | 121 +--
 .../editors/neovim/build-neovim-plugin.nix    |  74 +-
 .../editors/neovim/gnvim/default.nix          |  14 +-
 .../editors/neovim/gnvim/wrapper.nix          |  37 +-
 .../editors/neovim/ruby_provider/gemset.nix   |  29 +-
 .../editors/neovim/tests/default.nix          | 200 ++---
 pkgs/applications/editors/neovim/utils.nix    | 338 +++++----
 pkgs/applications/editors/neovim/wrapper.nix  | 644 +++++++++-------
 pkgs/applications/editors/vim/common.nix      |  22 +-
 pkgs/applications/editors/vim/default.nix     |  97 ++-
 pkgs/applications/editors/vim/full.nix        | 272 ++++---
 .../editors/vim/macvim-configurable.nix       | 134 ++--
 pkgs/applications/editors/vim/macvim.nix      |  52 +-
 .../editors/vim/plugins/aliases.nix           | 262 +++----
 .../editors/vim/plugins/build-vim-plugin.nix  |  84 ++-
 .../editors/vim/plugins/default.nix           |  31 +-
 .../vim/plugins/nvim-treesitter/generated.nix |  17 +-
 .../vim/plugins/nvim-treesitter/overrides.nix |  84 ++-
 .../plugins/nvim-treesitter/update-shell.nix  |  10 +-
 .../editors/vim/plugins/updater.nix           |  34 +-
 .../editors/vim/plugins/vim-clap/default.nix  |  39 +-
 .../editors/vim/plugins/vim-utils.nix         | 704 ++++++++++--------
 pkgs/applications/editors/vim/vimacs.nix      |  18 +-
 pkgs/test/vim/default.nix                     |  14 +-
 24 files changed, 1904 insertions(+), 1427 deletions(-)

diff --git a/nixos/modules/programs/neovim.nix b/nixos/modules/programs/neovim.nix
index 142cca9f322a..9a3e47fb11d6 100644
--- a/nixos/modules/programs/neovim.nix
+++ b/nixos/modules/programs/neovim.nix
@@ -1,4 +1,9 @@
-{ config, lib, pkgs, ... }:
+{
+  config,
+  lib,
+  pkgs,
+  ...
+}:
 
 let
   cfg = config.programs.neovim;
@@ -102,45 +107,49 @@ in
         Set of files that have to be linked in {file}`runtime`.
       '';
 
-      type = with lib.types; attrsOf (submodule (
-        { name, config, ... }:
-        {
-          options = {
-
-            enable = lib.mkOption {
-              type = lib.types.bool;
-              default = true;
-              description = ''
-                Whether this runtime directory should be generated.  This
-                option allows specific runtime files to be disabled.
-              '';
-            };
-
-            target = lib.mkOption {
-              type = lib.types.str;
-              description = ''
-                Name of symlink.  Defaults to the attribute
-                name.
-              '';
-            };
-
-            text = lib.mkOption {
-              default = null;
-              type = lib.types.nullOr lib.types.lines;
-              description = "Text of the file.";
-            };
-
-            source = lib.mkOption {
-              default = null;
-              type = lib.types.nullOr lib.types.path;
-              description = "Path of the source file.";
-            };
-
-          };
-
-          config.target = lib.mkDefault name;
-        }
-      ));
+      type =
+        with lib.types;
+        attrsOf (
+          submodule (
+            { name, config, ... }:
+            {
+              options = {
+
+                enable = lib.mkOption {
+                  type = lib.types.bool;
+                  default = true;
+                  description = ''
+                    Whether this runtime directory should be generated.  This
+                    option allows specific runtime files to be disabled.
+                  '';
+                };
+
+                target = lib.mkOption {
+                  type = lib.types.str;
+                  description = ''
+                    Name of symlink.  Defaults to the attribute
+                    name.
+                  '';
+                };
+
+                text = lib.mkOption {
+                  default = null;
+                  type = lib.types.nullOr lib.types.lines;
+                  description = "Text of the file.";
+                };
+
+                source = lib.mkOption {
+                  default = null;
+                  type = lib.types.nullOr lib.types.path;
+                  description = "Path of the source file.";
+                };
+
+              };
+
+              config.target = lib.mkDefault name;
+            }
+          )
+        );
 
     };
   };
@@ -155,19 +164,29 @@ in
     # from other packages will be used by neovim.
     environment.pathsToLink = [ "/share/nvim" ];
 
-    environment.etc = builtins.listToAttrs (builtins.attrValues (builtins.mapAttrs
-      (name: value: {
-        name = "xdg/nvim/${name}";
-        value = builtins.removeAttrs
-          (value // {
-            target = "xdg/nvim/${value.target}";
-          })
-          (lib.optionals (builtins.isNull value.source) [ "source" ]);
-      })
-      cfg.runtime));
+    environment.etc = builtins.listToAttrs (
+      builtins.attrValues (
+        builtins.mapAttrs (name: value: {
+          name = "xdg/nvim/${name}";
+          value = builtins.removeAttrs (
+            value
+            // {
+              target = "xdg/nvim/${value.target}";
+            }
+          ) (lib.optionals (builtins.isNull value.source) [ "source" ]);
+        }) cfg.runtime
+      )
+    );
 
     programs.neovim.finalPackage = pkgs.wrapNeovim cfg.package {
-      inherit (cfg) viAlias vimAlias withPython3 withNodeJs withRuby configure;
+      inherit (cfg)
+        viAlias
+        vimAlias
+        withPython3
+        withNodeJs
+        withRuby
+        configure
+        ;
     };
   };
 }
diff --git a/pkgs/applications/editors/neovim/build-neovim-plugin.nix b/pkgs/applications/editors/neovim/build-neovim-plugin.nix
index 6f9bda5b108b..4e2e6f9f1af1 100644
--- a/pkgs/applications/editors/neovim/build-neovim-plugin.nix
+++ b/pkgs/applications/editors/neovim/build-neovim-plugin.nix
@@ -1,41 +1,51 @@
-{ lib
-, stdenv
-, lua
-, toVimPlugin
+{
+  lib,
+  stdenv,
+  lua,
+  toVimPlugin,
 }:
 let
   # sanitizeDerivationName
   normalizeName = lib.replaceStrings [ "." ] [ "-" ];
 in
 
-  # function to create vim plugin from lua packages that are already packaged in
-  # luaPackages
-  {
-    # the lua derivation to convert into a neovim plugin
-     luaAttr ? (lua.pkgs.${normalizeName attrs.pname})
-    , ...
-  }@attrs:
-    let
-      originalLuaDrv = if (lib.typeOf luaAttr == "string") then
-        lib.warn "luaAttr as string is deprecated since September 2024. Pass a lua derivation directly ( e.g., `buildNeovimPlugin { luaAttr = lua.pkgs.plenary-nvim; }`)" lua.pkgs.${normalizeName luaAttr}
-        else luaAttr;
-
+# function to create vim plugin from lua packages that are already packaged in
+# luaPackages
+{
+  # the lua derivation to convert into a neovim plugin
+  luaAttr ? (lua.pkgs.${normalizeName attrs.pname}),
+  ...
+}@attrs:
+let
+  originalLuaDrv =
+    if (lib.typeOf luaAttr == "string") then
+      lib.warn
+        "luaAttr as string is deprecated since September 2024. Pass a lua derivation directly ( e.g., `buildNeovimPlugin { luaAttr = lua.pkgs.plenary-nvim; }`)"
+        lua.pkgs.${normalizeName luaAttr}
+    else
+      luaAttr;
 
-      luaDrv = originalLuaDrv.overrideAttrs (oa: {
-        version = attrs.version or oa.version;
-        rockspecVersion = oa.rockspecVersion;
+  luaDrv = originalLuaDrv.overrideAttrs (oa: {
+    version = attrs.version or oa.version;
+    rockspecVersion = oa.rockspecVersion;
 
-        extraConfig = ''
-          -- to create a flat hierarchy
-          lua_modules_path = "lua"
-        '';
-      });
+    extraConfig = ''
+      -- to create a flat hierarchy
+      lua_modules_path = "lua"
+    '';
+  });
 
-      finalDrv = toVimPlugin (luaDrv.overrideAttrs(oa: attrs // {
-          nativeBuildInputs = oa.nativeBuildInputs or [] ++ [
-            lua.pkgs.luarocksMoveDataFolder
-          ];
-          version = "${originalLuaDrv.version}-unstable-${oa.version}";
-        }));
-    in
-      finalDrv
+  finalDrv = toVimPlugin (
+    luaDrv.overrideAttrs (
+      oa:
+      attrs
+      // {
+        nativeBuildInputs = oa.nativeBuildInputs or [ ] ++ [
+          lua.pkgs.luarocksMoveDataFolder
+        ];
+        version = "${originalLuaDrv.version}-unstable-${oa.version}";
+      }
+    )
+  );
+in
+finalDrv
diff --git a/pkgs/applications/editors/neovim/gnvim/default.nix b/pkgs/applications/editors/neovim/gnvim/default.nix
index e39a43a85863..ea2f543b5ef1 100644
--- a/pkgs/applications/editors/neovim/gnvim/default.nix
+++ b/pkgs/applications/editors/neovim/gnvim/default.nix
@@ -1,4 +1,11 @@
-{ lib, rustPlatform, fetchFromGitHub, pkg-config, glib, gtk4 }:
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  glib,
+  gtk4,
+}:
 
 rustPlatform.buildRustPackage rec {
   pname = "gnvim-unwrapped";
@@ -18,7 +25,10 @@ rustPlatform.buildRustPackage rec {
     # for the `glib-compile-resources` command
     glib
   ];
-  buildInputs = [ glib gtk4 ];
+  buildInputs = [
+    glib
+    gtk4
+  ];
 
   # The default build script tries to get the version through Git, so we
   # replace it
diff --git a/pkgs/applications/editors/neovim/gnvim/wrapper.nix b/pkgs/applications/editors/neovim/gnvim/wrapper.nix
index 7869885d1b74..dd651f56ff15 100644
--- a/pkgs/applications/editors/neovim/gnvim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/gnvim/wrapper.nix
@@ -1,22 +1,30 @@
-{ lib, stdenv, gnvim-unwrapped, neovim, makeWrapper }:
+{
+  lib,
+  stdenv,
+  gnvim-unwrapped,
+  neovim,
+  makeWrapper,
+}:
 
 stdenv.mkDerivation {
   pname = "gnvim";
   version = gnvim-unwrapped.version;
-  buildCommand = ''
-    makeWrapper '${gnvim-unwrapped}/bin/gnvim' "$out/bin/gnvim" \
-      --prefix PATH : "${neovim}/bin" \
-      --set GNVIM_RUNTIME_PATH "${gnvim-unwrapped}/share/gnvim/runtime"
-  '' + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-    mkdir -p "$out/share"
-    ln -s '${gnvim-unwrapped}/share/icons' "$out/share/icons"
+  buildCommand =
+    ''
+      makeWrapper '${gnvim-unwrapped}/bin/gnvim' "$out/bin/gnvim" \
+        --prefix PATH : "${neovim}/bin" \
+        --set GNVIM_RUNTIME_PATH "${gnvim-unwrapped}/share/gnvim/runtime"
+    ''
+    + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+      mkdir -p "$out/share"
+      ln -s '${gnvim-unwrapped}/share/icons' "$out/share/icons"
 
-    # copy and fix .desktop file
-    cp -r '${gnvim-unwrapped}/share/applications' "$out/share/applications"
-    # Sed needs a writable directory to do inplace modifications
-    chmod u+rw "$out/share/applications"
-    sed -e "s|Exec=.\\+gnvim\\>|Exec=gnvim|" -i $out/share/applications/*.desktop
-  '';
+      # copy and fix .desktop file
+      cp -r '${gnvim-unwrapped}/share/applications' "$out/share/applications"
+      # Sed needs a writable directory to do inplace modifications
+      chmod u+rw "$out/share/applications"
+      sed -e "s|Exec=.\\+gnvim\\>|Exec=gnvim|" -i $out/share/applications/*.desktop
+    '';
 
   preferLocalBuild = true;
 
@@ -28,4 +36,3 @@ stdenv.mkDerivation {
 
   inherit (gnvim-unwrapped) meta;
 }
-
diff --git a/pkgs/applications/editors/neovim/ruby_provider/gemset.nix b/pkgs/applications/editors/neovim/ruby_provider/gemset.nix
index 75b461a908a3..f19ac51e9d55 100644
--- a/pkgs/applications/editors/neovim/ruby_provider/gemset.nix
+++ b/pkgs/applications/editors/neovim/ruby_provider/gemset.nix
@@ -1,40 +1,43 @@
 {
   logger = {
-    groups = ["default"];
-    platforms = [];
+    groups = [ "default" ];
+    platforms = [ ];
     source = {
-      remotes = ["https://rubygems.org"];
+      remotes = [ "https://rubygems.org" ];
       sha256 = "0lwncq2rf8gm79g2rcnnyzs26ma1f4wnfjm6gs4zf2wlsdz5in9s";
       type = "gem";
     };
     version = "1.6.1";
   };
   msgpack = {
-    groups = ["default"];
-    platforms = [];
+    groups = [ "default" ];
+    platforms = [ ];
     source = {
-      remotes = ["https://rubygems.org"];
+      remotes = [ "https://rubygems.org" ];
       sha256 = "1a5fsgchkpcca4wf3pipbb2jbj523l7fbaq37j10cr0yymwlkc7z";
       type = "gem";
     };
     version = "1.7.5";
   };
   multi_json = {
-    groups = ["default"];
-    platforms = [];
+    groups = [ "default" ];
+    platforms = [ ];
     source = {
-      remotes = ["https://rubygems.org"];
+      remotes = [ "https://rubygems.org" ];
       sha256 = "sha256-H9BBOLbkqQAX6NG4BMA5AxOZhm/z+6u3girqNnx4YV0=";
       type = "gem";
     };
     version = "1.15.0";
   };
   neovim = {
-    dependencies = ["msgpack" "multi_json"];
-    groups = ["default"];
-    platforms = [];
+    dependencies = [
+      "msgpack"
+      "multi_json"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
     source = {
-      remotes = ["https://rubygems.org"];
+      remotes = [ "https://rubygems.org" ];
       sha256 = "0gl34rriwwmj6p1s6ms0b311wmqaqiyc510svq31283jk0kp0qcd";
       type = "gem";
     };
diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
index fb89d47aceb0..788509589d86 100644
--- a/pkgs/applications/editors/neovim/tests/default.nix
+++ b/pkgs/applications/editors/neovim/tests/default.nix
@@ -1,19 +1,23 @@
 /*
-run tests with `nix-build -A neovim.tests`
+  run tests with `nix-build -A neovim.tests`
 
-The attrset exposes both the wrapped neovim and the associated test for easier debugging
-
-Here are some common neovim flags used in the tests:
--e runs neovim in `:h Ex-mode` which returns an exit code != 0 when hitting an error
--i NONE  gets rid of shada warnings
+  The attrset exposes both the wrapped neovim and the associated test for easier debugging
 
+  Here are some common neovim flags used in the tests:
+  -e runs neovim in `:h Ex-mode` which returns an exit code != 0 when hitting an error
+  -i NONE  gets rid of shada warnings
 */
-{ vimUtils, writeText, neovim, vimPlugins
-, neovimUtils, wrapNeovimUnstable
-, neovim-unwrapped
-, fetchFromGitLab
-, runCommandLocal
-, pkgs
+{
+  vimUtils,
+  writeText,
+  neovim,
+  vimPlugins,
+  neovimUtils,
+  wrapNeovimUnstable,
+  neovim-unwrapped,
+  fetchFromGitLab,
+  runCommandLocal,
+  pkgs,
 }:
 let
   inherit (neovimUtils) makeNeovimConfig;
@@ -53,25 +57,32 @@ let
   };
 
   nvim-with-luasnip = wrapNeovim2 "-with-luasnip" (makeNeovimConfig {
-    plugins = [ {
+    plugins = [
+      {
         plugin = vimPlugins.luasnip;
       }
     ];
   });
 
   # build should fail with a wrong
-  nvim-run-failing-check = (wrapNeovimUnstable neovim-unwrapped {
-    luaRcContent = "this is an invalid lua statement to break the build";
-  }).overrideAttrs({
-    doCheck = true;
-  });
+  nvim-run-failing-check =
+    (wrapNeovimUnstable neovim-unwrapped {
+      luaRcContent = "this is an invalid lua statement to break the build";
+    }).overrideAttrs
+      ({
+        doCheck = true;
+      });
 
   nvimAutoDisableWrap = makeNeovimConfig { };
 
-  wrapNeovim2 = suffix: config:
-    wrapNeovimUnstable neovim-unwrapped (config // {
-      extraName = suffix;
-    });
+  wrapNeovim2 =
+    suffix: config:
+    wrapNeovimUnstable neovim-unwrapped (
+      config
+      // {
+        extraName = suffix;
+      }
+    );
 
   nmt = fetchFromGitLab {
     owner = "rycee";
@@ -80,37 +91,46 @@ let
     sha256 = "1ykcvyx82nhdq167kbnpgwkgjib8ii7c92y3427v986n2s5lsskc";
   };
 
-  /* neovim-drv must be a wrapped neovim
+  /*
+    neovim-drv must be a wrapped neovim
     - exposes lua config in $luarcGeneric
     - exposes vim config in $vimrcGeneric
-
   */
 
-  runTest = neovim-drv: buildCommand:
-    runCommandLocal "test-${neovim-drv.name}" ({
-      nativeBuildInputs = [ ];
-      meta.platforms = neovim-drv.meta.platforms;
-    }) (''
-      source ${nmt}/bash-lib/assertions.sh
-      vimrc="${writeText "test-${neovim-drv.name}-init.vim" neovim-drv.initRc}"
-      luarc="${writeText "test-${neovim-drv.name}-init.lua" neovim-drv.luaRcContent}"
-      luarcGeneric="$out/patched.lua"
-      vimrcGeneric="$out/patched.vim"
-      mkdir $out
-      export HOME=$TMPDIR
-      ${pkgs.perl}/bin/perl -pe "s|\Q$NIX_STORE\E/[a-z0-9]{32}-|$NIX_STORE/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-|g" < "$vimrc" > "$vimrcGeneric"
-      ${pkgs.perl}/bin/perl -pe "s|\Q$NIX_STORE\E/[a-z0-9]{32}-|$NIX_STORE/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-|g" < "$luarc" > "$luarcGeneric"
-    '' + buildCommand);
+  runTest =
+    neovim-drv: buildCommand:
+    runCommandLocal "test-${neovim-drv.name}"
+      ({
+        nativeBuildInputs = [ ];
+        meta.platforms = neovim-drv.meta.platforms;
+      })
+      (
+        ''
+          source ${nmt}/bash-lib/assertions.sh
+          vimrc="${writeText "test-${neovim-drv.name}-init.vim" neovim-drv.initRc}"
+          luarc="${writeText "test-${neovim-drv.name}-init.lua" neovim-drv.luaRcContent}"
+          luarcGeneric="$out/patched.lua"
+          vimrcGeneric="$out/patched.vim"
+          mkdir $out
+          export HOME=$TMPDIR
+          ${pkgs.perl}/bin/perl -pe "s|\Q$NIX_STORE\E/[a-z0-9]{32}-|$NIX_STORE/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-|g" < "$vimrc" > "$vimrcGeneric"
+          ${pkgs.perl}/bin/perl -pe "s|\Q$NIX_STORE\E/[a-z0-9]{32}-|$NIX_STORE/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-|g" < "$luarc" > "$luarcGeneric"
+        ''
+        + buildCommand
+      );
 
 in
-  pkgs.recurseIntoAttrs (rec {
+pkgs.recurseIntoAttrs (rec {
 
   inherit nmt;
 
   # Disabled because of https://github.com/NixOS/nixpkgs/pull/352727
   # failed_check = pkgs.testers.testBuildFailure nvim-run-failing-check;
 
-  vim_empty_config = vimUtils.vimrcFile { beforePlugins = ""; customRC = ""; };
+  vim_empty_config = vimUtils.vimrcFile {
+    beforePlugins = "";
+    customRC = "";
+  };
 
   ### neovim tests
   ##################
@@ -119,7 +139,12 @@ in
 
   # test that passthru.initRc hasn't changed
   passthruInitRc = runTest nvim_singlelines ''
-    INITRC=${pkgs.writeTextFile { name = "initrc"; text = nvim_singlelines.passthru.initRc; }}
+    INITRC=${
+      pkgs.writeTextFile {
+        name = "initrc";
+        text = nvim_singlelines.passthru.initRc;
+      }
+    }
     assertFileContent \
       $INITRC \
       "${./init-single-lines.vim}"
@@ -127,12 +152,12 @@ in
 
   # test single line concatenation
   singlelinesconfig = runTest nvim_singlelines ''
-      assertFileContains \
-        "$luarcGeneric" \
-        "vim.cmd.source \"/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-init.vim"
-      assertFileContent \
-        "$vimrcGeneric" \
-        "${./init-single-lines.vim}"
+    assertFileContains \
+      "$luarcGeneric" \
+      "vim.cmd.source \"/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-init.vim"
+    assertFileContent \
+      "$vimrcGeneric" \
+      "${./init-single-lines.vim}"
   '';
 
   nvim_via_override = neovim.override {
@@ -156,7 +181,9 @@ in
     extraName = "-with-plug";
     configure.packages.plugins = with pkgs.vimPlugins; {
       start = [
-        (base16-vim.overrideAttrs(old: { pname = old.pname + "-unique-for-tests-please-dont-use"; }))
+        (base16-vim.overrideAttrs (old: {
+          pname = old.pname + "-unique-for-tests-please-dont-use";
+        }))
       ];
     };
     configure.customRC = ''
@@ -169,32 +196,37 @@ in
     ${nvim_with_plug}/bin/nvim -V3log.txt -i NONE -c 'color base16-tomorrow-night'  +quit! -e
   '';
 
-  nvim_with_autoconfigure = pkgs.neovim.overrideAttrs(oa: {
+  nvim_with_autoconfigure = pkgs.neovim.overrideAttrs (oa: {
     plugins = [ vimPlugins.unicode-vim ];
     autoconfigure = true;
     # legacy wrapper sets it to false
     wrapRc = true;
   });
 
-  nvim_with_ftplugin = let
-    # this plugin checks that it's ftplugin/vim.tex is loaded before $VIMRUNTIME/ftplugin/vim.tex
-    # $VIMRUNTIME/ftplugin/vim.tex sources $VIMRUNTIME/ftplugin/initex.vim which sets b:did_ftplugin
-    # we save b:did_ftplugin's value in a `plugin_was_loaded_too_late` file
-    texFtplugin = (pkgs.runCommandLocal "tex-ftplugin" {} ''
-      mkdir -p $out/ftplugin
-      echo 'call system("echo ". exists("b:did_ftplugin") . " > plugin_was_loaded_too_late")' >> $out/ftplugin/tex.vim
-      echo ':q!' >> $out/ftplugin/tex.vim
-    '') // { pname = "test-ftplugin"; };
+  nvim_with_ftplugin =
+    let
+      # this plugin checks that it's ftplugin/vim.tex is loaded before $VIMRUNTIME/ftplugin/vim.tex
+      # $VIMRUNTIME/ftplugin/vim.tex sources $VIMRUNTIME/ftplugin/initex.vim which sets b:did_ftplugin
+      # we save b:did_ftplugin's value in a `plugin_was_loaded_too_late` file
+      texFtplugin =
+        (pkgs.runCommandLocal "tex-ftplugin" { } ''
+          mkdir -p $out/ftplugin
+          echo 'call system("echo ". exists("b:did_ftplugin") . " > plugin_was_loaded_too_late")' >> $out/ftplugin/tex.vim
+          echo ':q!' >> $out/ftplugin/tex.vim
+        '')
+        // {
+          pname = "test-ftplugin";
+        };
     in
 
     neovim.override {
-    extraName = "-with-ftplugin";
-    configure.packages.plugins = {
-      start = [
-        texFtplugin
-      ];
+      extraName = "-with-ftplugin";
+      configure.packages.plugins = {
+        start = [
+          texFtplugin
+        ];
+      };
     };
-  };
 
   # regression test that ftplugin files from plugins are loaded before the ftplugin
   # files from $VIMRUNTIME
@@ -209,10 +241,9 @@ in
     [ "$result" = 0 ]
   '';
 
-
   # check that the vim-doc hook correctly generates the tag
   # we know for a fact packer has a doc folder
-  checkForTags = vimPlugins.packer-nvim.overrideAttrs(oldAttrs: {
+  checkForTags = vimPlugins.packer-nvim.overrideAttrs (oldAttrs: {
     doInstallCheck = true;
     installCheckPhase = ''
       [ -f $out/doc/tags ]
@@ -222,7 +253,7 @@ in
   # check that the vim-doc hook correctly generates the tag
   # for neovim packages from luaPackages
   # we know for a fact gitsigns-nvim has a doc folder and comes from luaPackages
-  checkForTagsLuaPackages = vimPlugins.gitsigns-nvim.overrideAttrs(oldAttrs: {
+  checkForTagsLuaPackages = vimPlugins.gitsigns-nvim.overrideAttrs (oldAttrs: {
     doInstallCheck = true;
     installCheckPhase = ''
       [ -f $out/doc/tags ]
@@ -254,28 +285,26 @@ in
   });
 
   force-nowrap = runTest nvimDontWrap ''
-      ! grep -F -- ' -u' ${nvimDontWrap}/bin/nvim
+    ! grep -F -- ' -u' ${nvimDontWrap}/bin/nvim
   '';
 
   nvim_via_override-test = runTest nvim_via_override ''
-      assertFileContent \
-        "$vimrcGeneric" \
-        "${./init-override.vim}"
+    assertFileContent \
+      "$vimrcGeneric" \
+      "${./init-override.vim}"
   '';
 
-
   checkAliases = runTest nvim_with_aliases ''
-      folder=${nvim_with_aliases}/bin
-      assertFileIsExecutable "$folder/vi"
-      assertFileIsExecutable "$folder/vim"
+    folder=${nvim_with_aliases}/bin
+    assertFileIsExecutable "$folder/vi"
+    assertFileIsExecutable "$folder/vim"
   '';
 
   # having no RC generated should autodisable init.vim wrapping
   nvim_autowrap = runTest nvim_via_override ''
-      ! grep ${nvimShouldntWrap}/bin/nvim
+    ! grep ${nvimShouldntWrap}/bin/nvim
   '';
 
-
   # system remote plugin manifest should be generated, deoplete should be usable
   # without the user having to do `UpdateRemotePlugins`. To test, launch neovim
   # and do `:call deoplete#enable()`. It will print an error if the remote
@@ -286,7 +315,7 @@ in
   };
 
   nvimWithLuaPackages = wrapNeovim2 "-with-lua-packages" (makeNeovimConfig {
-    extraLuaPackages = ps: [ps.mpack];
+    extraLuaPackages = ps: [ ps.mpack ];
     customRC = ''
       lua require("mpack")
     '';
@@ -301,7 +330,9 @@ in
     extraName = "-with-opt-plugin";
     configure.packages.opt-plugins = with pkgs.vimPlugins; {
       opt = [
-        (dashboard-nvim.overrideAttrs(old: { pname = old.pname + "-unique-for-tests-please-dont-use-opt"; }))
+        (dashboard-nvim.overrideAttrs (old: {
+          pname = old.pname + "-unique-for-tests-please-dont-use-opt";
+        }))
       ];
     };
     configure.customRC = ''
@@ -337,15 +368,14 @@ in
   inherit nvim-with-luasnip;
 
   autoconfigure = runTest nvim_with_autoconfigure ''
-      assertFileContains \
-        "$luarc" \
-        '${vimPlugins.unicode-vim.passthru.initLua}'
+    assertFileContains \
+      "$luarc" \
+      '${vimPlugins.unicode-vim.passthru.initLua}'
   '';
 
   # check that bringing in one plugin with lua deps makes those deps visible from wrapper
   # for instance luasnip has a dependency on jsregexp
-  can_require_transitive_deps =
-    runTest nvim-with-luasnip ''
+  can_require_transitive_deps = runTest nvim-with-luasnip ''
     cat ${nvim-with-luasnip}/bin/nvim
     ${nvim-with-luasnip}/bin/nvim -i NONE --cmd "lua require'jsregexp'" -e +quitall!
   '';
diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
index 74a313c4196d..111f451237cd 100644
--- a/pkgs/applications/editors/neovim/utils.nix
+++ b/pkgs/applications/editors/neovim/utils.nix
@@ -1,33 +1,35 @@
-{ lib
-, stdenv
-, makeSetupHook
-, callPackage
-, vimUtils
-, vimPlugins
-, nodejs
-, neovim-unwrapped
-, bundlerEnv
-, ruby
-, lua
-, python3Packages
-, wrapNeovimUnstable
+{
+  lib,
+  stdenv,
+  makeSetupHook,
+  callPackage,
+  vimUtils,
+  vimPlugins,
+  nodejs,
+  neovim-unwrapped,
+  bundlerEnv,
+  ruby,
+  lua,
+  python3Packages,
+  wrapNeovimUnstable,
 }:
 let
   inherit (vimUtils) toVimPlugin;
 
-  /* transform all plugins into an attrset
-   { optional = bool; plugin = package; }
+  /*
+    transform all plugins into an attrset
+    { optional = bool; plugin = package; }
   */
-  normalizePlugins = plugins:
-      let
-        defaultPlugin = {
-          plugin = null;
-          config = null;
-          optional = false;
-        };
-      in
-        map (x: defaultPlugin // (if (x ? plugin) then x else { plugin = x; })) plugins;
-
+  normalizePlugins =
+    plugins:
+    let
+      defaultPlugin = {
+        plugin = null;
+        config = null;
+        optional = false;
+      };
+    in
+    map (x: defaultPlugin // (if (x ? plugin) then x else { plugin = x; })) plugins;
 
   /**
     accepts a list of normalized plugins and convert them into a vim package
@@ -46,97 +48,135 @@ let
     => { start = [ vim-fugitive ]; opt = []; }
     :::
   */
-  normalizedPluginsToVimPackage = normalizedPlugins:
+  normalizedPluginsToVimPackage =
+    normalizedPlugins:
     let
       pluginsPartitioned = lib.partition (x: x.optional == true) normalizedPlugins;
-    in {
-        start = map (x: x.plugin) pluginsPartitioned.wrong;
-        opt = map (x: x.plugin) pluginsPartitioned.right;
-      };
+    in
+    {
+      start = map (x: x.plugin) pluginsPartitioned.wrong;
+      opt = map (x: x.plugin) pluginsPartitioned.right;
+    };
 
-   /* returns everything needed for the caller to wrap its own neovim:
-   - the generated content of the future init.vim
-   - the arguments to wrap neovim with
-   The caller is responsible for writing the init.vim and adding it to the wrapped
-   arguments (["-u" writeText "init.vim" GENERATEDRC)]).
-   This makes it possible to write the config anywhere: on a per-project basis
-   .nvimrc or in $XDG_CONFIG_HOME/nvim/init.vim to avoid sideeffects.
-   Indeed, note that wrapping with `-u init.vim` has sideeffects like .nvimrc wont be loaded
-   anymore, $MYVIMRC wont be set etc
-   */
-   makeNeovimConfig = {
-      customRC ? ""
-      /* the function you would have passed to lua.withPackages */
-      , extraLuaPackages ? (_: [ ])
-      , ...}@attrs: let
-        luaEnv = neovim-unwrapped.lua.withPackages extraLuaPackages;
-     in attrs // {
-     neovimRcContent = customRC;
-     wrapperArgs = lib.optionals (luaEnv != null) [
-          "--prefix" "LUA_PATH" ";" (neovim-unwrapped.lua.pkgs.luaLib.genLuaPathAbsStr luaEnv)
-          "--prefix" "LUA_CPATH" ";" (neovim-unwrapped.lua.pkgs.luaLib.genLuaCPathAbsStr luaEnv)
+  /*
+    returns everything needed for the caller to wrap its own neovim:
+    - the generated content of the future init.vim
+    - the arguments to wrap neovim with
+    The caller is responsible for writing the init.vim and adding it to the wrapped
+    arguments (["-u" writeText "init.vim" GENERATEDRC)]).
+    This makes it possible to write the config anywhere: on a per-project basis
+    .nvimrc or in $XDG_CONFIG_HOME/nvim/init.vim to avoid sideeffects.
+    Indeed, note that wrapping with `-u init.vim` has sideeffects like .nvimrc wont be loaded
+    anymore, $MYVIMRC wont be set etc
+  */
+  makeNeovimConfig =
+    {
+      customRC ? "",
+      # the function you would have passed to lua.withPackages
+      extraLuaPackages ? (_: [ ]),
+      ...
+    }@attrs:
+    let
+      luaEnv = neovim-unwrapped.lua.withPackages extraLuaPackages;
+    in
+    attrs
+    // {
+      neovimRcContent = customRC;
+      wrapperArgs = lib.optionals (luaEnv != null) [
+        "--prefix"
+        "LUA_PATH"
+        ";"
+        (neovim-unwrapped.lua.pkgs.luaLib.genLuaPathAbsStr luaEnv)
+        "--prefix"
+        "LUA_CPATH"
+        ";"
+        (neovim-unwrapped.lua.pkgs.luaLib.genLuaCPathAbsStr luaEnv)
       ];
-   };
-
+    };
 
   # to keep backwards compatibility for people using neovim.override
-  legacyWrapper = neovim: {
-    extraMakeWrapperArgs ? ""
-    /* the function you would have passed to python.withPackages */
-    , extraPythonPackages ? (_: [])
-    /* the function you would have passed to python.withPackages */
-    , withPython3 ? true,  extraPython3Packages ? (_: [])
-    /* the function you would have passed to lua.withPackages */
-    , extraLuaPackages ? (_: [])
-    , withNodeJs ? false
-    , withRuby ? true
-    , vimAlias ? false
-    , viAlias ? false
-    , configure ? {}
-    , extraName ? ""
-  }:
+  legacyWrapper =
+    neovim:
+    {
+      extraMakeWrapperArgs ? "",
+      # the function you would have passed to python.withPackages
+      extraPythonPackages ? (_: [ ]),
+      # the function you would have passed to python.withPackages
+      withPython3 ? true,
+      extraPython3Packages ? (_: [ ]),
+      # the function you would have passed to lua.withPackages
+      extraLuaPackages ? (_: [ ]),
+      withNodeJs ? false,
+      withRuby ? true,
+      vimAlias ? false,
+      viAlias ? false,
+      configure ? { },
+      extraName ? "",
+    }:
     let
 
       # we convert from the old configure.format to
-      plugins = if builtins.hasAttr "plug" configure then
+      plugins =
+        if builtins.hasAttr "plug" configure then
           throw "The neovim legacy wrapper doesn't support configure.plug anymore, please setup your plugins via 'configure.packages' instead"
         else
-          lib.flatten (lib.mapAttrsToList genPlugin (configure.packages or {}));
-      genPlugin = packageName: {start ? [], opt ? []}:
-        start ++ (map (p: { plugin = p; optional = true; }) opt);
+          lib.flatten (lib.mapAttrsToList genPlugin (configure.packages or { }));
+      genPlugin =
+        packageName:
+        {
+          start ? [ ],
+          opt ? [ ],
+        }:
+        start
+        ++ (map (p: {
+          plugin = p;
+          optional = true;
+        }) opt);
 
       res = makeNeovimConfig {
         inherit withPython3;
         inherit extraPython3Packages;
         inherit extraLuaPackages;
-        inherit withNodeJs withRuby viAlias vimAlias;
+        inherit
+          withNodeJs
+          withRuby
+          viAlias
+          vimAlias
+          ;
         customRC = configure.customRC or "";
         inherit plugins;
         inherit extraName;
       };
     in
-    wrapNeovimUnstable neovim (res // {
-      wrapperArgs = lib.escapeShellArgs res.wrapperArgs + " " + extraMakeWrapperArgs;
-      wrapRc = (configure != {});
-  });
-
-  /* Generate vim.g.<LANG>_host_prog lua rc to setup host providers
-
-  Mapping a boolean argument to a key that tells us whether to add
-      vim.g.<LANG>_host_prog=$out/bin/nvim-<LANG>
-  Or this:
-      let g:loaded_${prog}_provider=0
-  While the latter tells nvim that this provider is not available */
-  generateProviderRc = {
-      withPython3 ? true
-    , withNodeJs ? false
-    , withRuby ? true
-    # perl is problematic https://github.com/NixOS/nixpkgs/issues/132368
-    , withPerl ? false
-
-    # so that we can pass the full neovim config while ignoring it
-    , ...
-    }: let
+    wrapNeovimUnstable neovim (
+      res
+      // {
+        wrapperArgs = lib.escapeShellArgs res.wrapperArgs + " " + extraMakeWrapperArgs;
+        wrapRc = (configure != { });
+      }
+    );
+
+  /*
+    Generate vim.g.<LANG>_host_prog lua rc to setup host providers
+
+    Mapping a boolean argument to a key that tells us whether to add
+        vim.g.<LANG>_host_prog=$out/bin/nvim-<LANG>
+    Or this:
+        let g:loaded_${prog}_provider=0
+    While the latter tells nvim that this provider is not available
+  */
+  generateProviderRc =
+    {
+      withPython3 ? true,
+      withNodeJs ? false,
+      withRuby ? true,
+      # perl is problematic https://github.com/NixOS/nixpkgs/issues/132368
+      withPerl ? false,
+
+      # so that we can pass the full neovim config while ignoring it
+      ...
+    }:
+    let
       hostprog_check_table = {
         node = withNodeJs;
         python = false;
@@ -145,7 +185,8 @@ let
         perl = withPerl;
       };
 
-      genProviderCommand = prog: withProg:
+      genProviderCommand =
+        prog: withProg:
         if withProg then
           "vim.g.${prog}_host_prog='${placeholder "out"}/bin/nvim-${prog}'"
         else
@@ -153,9 +194,10 @@ let
 
       hostProviderLua = lib.mapAttrsToList genProviderCommand hostprog_check_table;
     in
-        lib.concatStringsSep ";" hostProviderLua;
+    lib.concatStringsSep ";" hostProviderLua;
 
-  /* Converts a lua package into a neovim plugin.
+  /*
+    Converts a lua package into a neovim plugin.
     Does so by installing the lua package with a flat hierarchy of folders
   */
   buildNeovimPlugin = callPackage ./build-neovim-plugin.nix {
@@ -163,7 +205,8 @@ let
     inherit lua;
   };
 
-  grammarToPlugin = grammar:
+  grammarToPlugin =
+    grammar:
     let
       name = lib.pipe grammar [
         lib.getName
@@ -183,45 +226,49 @@ let
       ) vimPlugins.nvim-treesitter.grammarPlugins;
       isNvimGrammar = x: builtins.elem x nvimGrammars;
 
-      toNvimTreesitterGrammar = callPackage ({ }:
+      toNvimTreesitterGrammar = callPackage (
+        { }:
         makeSetupHook {
           name = "to-nvim-treesitter-grammar";
-        } ./to-nvim-treesitter-grammar.sh) {};
+        } ./to-nvim-treesitter-grammar.sh
+      ) { };
     in
 
-    (toVimPlugin (stdenv.mkDerivation {
-      name = "treesitter-grammar-${name}";
-
-      origGrammar = grammar;
-      grammarName = name;
-
-      # Queries for nvim-treesitter's (not just tree-sitter's) officially
-      # supported languages are bundled with nvim-treesitter
-      # Queries from repositories for such languages are incompatible
-      # with nvim's implementation of treesitter.
-      #
-      # We try our best effort to only include queries for niche languages
-      # (there are grammars for them in nixpkgs, but they're in
-      # `tree-sitter-grammars.tree-sitter-*`; `vimPlugins.nvim-treesitter-parsers.*`
-      # only includes officially supported languages)
-      #
-      # To use grammar for a niche language, users usually do:
-      #   packages.all.start = with final.vimPlugins; [
-      #     (pkgs.neovimUtils.grammarToPlugin pkgs.tree-sitter-grammars.tree-sitter-LANG)
-      #   ]
-      #
-      # See also https://github.com/NixOS/nixpkgs/pull/344849#issuecomment-2381447839
-      installQueries = !isNvimGrammar grammar;
-
-      dontUnpack = true;
-      __structuredAttrs = true;
-
-      nativeBuildInputs = [ toNvimTreesitterGrammar ];
-
-      meta = {
-        platforms = lib.platforms.all;
-      } // grammar.meta;
-    }));
+    (toVimPlugin (
+      stdenv.mkDerivation {
+        name = "treesitter-grammar-${name}";
+
+        origGrammar = grammar;
+        grammarName = name;
+
+        # Queries for nvim-treesitter's (not just tree-sitter's) officially
+        # supported languages are bundled with nvim-treesitter
+        # Queries from repositories for such languages are incompatible
+        # with nvim's implementation of treesitter.
+        #
+        # We try our best effort to only include queries for niche languages
+        # (there are grammars for them in nixpkgs, but they're in
+        # `tree-sitter-grammars.tree-sitter-*`; `vimPlugins.nvim-treesitter-parsers.*`
+        # only includes officially supported languages)
+        #
+        # To use grammar for a niche language, users usually do:
+        #   packages.all.start = with final.vimPlugins; [
+        #     (pkgs.neovimUtils.grammarToPlugin pkgs.tree-sitter-grammars.tree-sitter-LANG)
+        #   ]
+        #
+        # See also https://github.com/NixOS/nixpkgs/pull/344849#issuecomment-2381447839
+        installQueries = !isNvimGrammar grammar;
+
+        dontUnpack = true;
+        __structuredAttrs = true;
+
+        nativeBuildInputs = [ toNvimTreesitterGrammar ];
+
+        meta = {
+          platforms = lib.platforms.all;
+        } // grammar.meta;
+      }
+    ));
 
   /*
     Fork of vimUtils.packDir that additionnally generates a propagated-build-inputs-file that
@@ -232,19 +279,20 @@ let
        packDir ( {myVimPackage = { start = [ vimPlugins.vim-fugitive ]; opt = []; }; })
        => "/nix/store/xxxxx-pack-dir"
   */
-  packDir = packages:
-  let
-    rawPackDir = vimUtils.packDir packages;
+  packDir =
+    packages:
+    let
+      rawPackDir = vimUtils.packDir packages;
 
-  in
+    in
     rawPackDir.override ({
-    postBuild = ''
-      mkdir $out/nix-support
-      for i in $(find -L $out -name propagated-build-inputs ); do
-        cat "$i" >> $out/nix-support/propagated-build-inputs
-      done
-      '';});
-
+      postBuild = ''
+        mkdir $out/nix-support
+        for i in $(find -L $out -name propagated-build-inputs ); do
+          cat "$i" >> $out/nix-support/propagated-build-inputs
+        done
+      '';
+    });
 
 in
 {
diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
index d7b3c322b562..a0c8f2144c52 100644
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ b/pkgs/applications/editors/neovim/wrapper.nix
@@ -1,15 +1,19 @@
-{ stdenv, symlinkJoin, lib, makeWrapper
-, bundlerEnv
-, ruby
-, nodejs
-, writeText
-, neovim-node-client
-, python3
-, callPackage
-, neovimUtils
-, perl
-, lndir
-, vimUtils
+{
+  stdenv,
+  symlinkJoin,
+  lib,
+  makeWrapper,
+  bundlerEnv,
+  ruby,
+  nodejs,
+  writeText,
+  neovim-node-client,
+  python3,
+  callPackage,
+  neovimUtils,
+  perl,
+  lndir,
+  vimUtils,
 }:
 
 neovim-unwrapped:
@@ -18,281 +22,353 @@ let
   # inherit interpreter from neovim
   lua = neovim-unwrapped.lua;
 
-  wrapper = {
-      extraName ? ""
-    # certain plugins need a custom configuration (available in passthru.initLua)
-    # to work with nix.
-    # if true, the wrapper automatically appends those snippets when necessary
-    , autoconfigure ? false
-    # should contain all args but the binary. Can be either a string or list
-    , wrapperArgs ? []
-    , withPython2 ? false
-    , withPython3 ? true
-    /* the function you would have passed to python3.withPackages */
-    , extraPython3Packages ? (_: [ ])
-
-    , withNodeJs ? false
-    , withPerl ? false
-    , withRuby ? true
-
-    # wether to create symlinks in $out/bin/vi(m) -> $out/bin/nvim
-    , vimAlias ? false
-    , viAlias ? false
-
-    # additional argument not generated by makeNeovimConfig
-    # it will append "-u <customRc>" to the wrapped arguments
-    # set to false if you want to control where to save the generated config
-    # (e.g., in ~/.config/init.vim or project/.nvimrc)
-    , wrapRc ? true
-    # vimL code that should be sourced as part of the generated init.lua file
-    , neovimRcContent ? null
-    # lua code to put into the generated init.lua file
-    , luaRcContent ? ""
-    # DEPRECATED: entry to load in packpath
-    # use 'plugins' instead
-    , packpathDirs ? null # not used anymore
-
-    # a list of neovim plugin derivations, for instance
-    #  plugins = [
-    # { plugin=far-vim; config = "let g:far#source='rg'"; optional = false; }
-    # ]
-    , plugins ? []
-    , ...
-  }@attrs:
-  assert withPython2 -> throw "Python2 support has been removed from the neovim wrapper, please remove withPython2 and python2Env.";
-
-  assert packpathDirs != null -> throw "packpathdirs is not used anymore: pass a list of neovim plugin derivations in 'plugins' instead.";
-
-  stdenv.mkDerivation (finalAttrs:
-  let
-    pluginsNormalized = neovimUtils.normalizePlugins finalAttrs.plugins;
-
-    myVimPackage = neovimUtils.normalizedPluginsToVimPackage pluginsNormalized;
-
-    rubyEnv = bundlerEnv {
-      name = "neovim-ruby-env";
-      gemdir = ./ruby_provider;
-      postBuild = ''
-        ln -sf ${ruby}/bin/* $out/bin
-      '';
-    };
-
-    pluginRC = lib.foldl (acc: p: if p.config != null then acc ++ [p.config] else acc) []  pluginsNormalized;
-
-    # a limited RC script used only to generate the manifest for remote plugins
-    manifestRc = vimUtils.vimrcContent { customRC = ""; };
-    # we call vimrcContent without 'packages' to avoid the init.vim generation
-    neovimRcContent' = vimUtils.vimrcContent {
-      beforePlugins = "";
-      customRC = lib.concatStringsSep "\n" (pluginRC ++ lib.optional (neovimRcContent != null) neovimRcContent);
-      packages = null;
-    };
-
-    packpathDirs.myNeovimPackages = myVimPackage;
-    finalPackdir = neovimUtils.packDir packpathDirs;
-
-    luaPluginRC = let
-      op = acc: normalizedPlugin:
-           acc ++ lib.optional (finalAttrs.autoconfigure && normalizedPlugin.plugin.passthru ? initLua) normalizedPlugin.plugin.passthru.initLua;
-      in
-        lib.foldl' op [] pluginsNormalized;
-
-    rcContent = ''
-      ${luaRcContent}
-    '' + lib.optionalString (neovimRcContent' != null) ''
-      vim.cmd.source "${writeText "init.vim" neovimRcContent'}"
-    '' +
-      lib.concatStringsSep "\n" luaPluginRC
-    ;
-
-    getDeps = attrname: map (plugin: plugin.${attrname} or (_: [ ]));
-
-    requiredPlugins = vimUtils.requiredPluginsForPackage myVimPackage;
-    pluginPython3Packages = getDeps "python3Dependencies" requiredPlugins;
-
-    python3Env = lib.warnIf (attrs ? python3Env) "Pass your python packages via the `extraPython3Packages`, e.g., `extraPython3Packages = ps: [ ps.pandas ]`"
-      python3.pkgs.python.withPackages (ps:
-      [ ps.pynvim ]
-      ++ (extraPython3Packages ps)
-      ++ (lib.concatMap (f: f ps) pluginPython3Packages));
-
-
-    wrapperArgsStr = if lib.isString wrapperArgs then wrapperArgs else lib.escapeShellArgs wrapperArgs;
-
-    generatedWrapperArgs = let
-      binPath = lib.makeBinPath (lib.optional finalAttrs.withRuby rubyEnv ++ lib.optional finalAttrs.withNodeJs nodejs);
-    in
-
-      # vim accepts a limited number of commands so we join them all
+  wrapper =
+    {
+      extraName ? "",
+      # certain plugins need a custom configuration (available in passthru.initLua)
+      # to work with nix.
+      # if true, the wrapper automatically appends those snippets when necessary
+      autoconfigure ? false,
+      # should contain all args but the binary. Can be either a string or list
+      wrapperArgs ? [ ],
+      withPython2 ? false,
+      withPython3 ? true,
+      # the function you would have passed to python3.withPackages
+      extraPython3Packages ? (_: [ ]),
+
+      withNodeJs ? false,
+      withPerl ? false,
+      withRuby ? true,
+
+      # wether to create symlinks in $out/bin/vi(m) -> $out/bin/nvim
+      vimAlias ? false,
+      viAlias ? false,
+
+      # additional argument not generated by makeNeovimConfig
+      # it will append "-u <customRc>" to the wrapped arguments
+      # set to false if you want to control where to save the generated config
+      # (e.g., in ~/.config/init.vim or project/.nvimrc)
+      wrapRc ? true,
+      # vimL code that should be sourced as part of the generated init.lua file
+      neovimRcContent ? null,
+      # lua code to put into the generated init.lua file
+      luaRcContent ? "",
+      # DEPRECATED: entry to load in packpath
+      # use 'plugins' instead
+      packpathDirs ? null, # not used anymore
+
+      # a list of neovim plugin derivations, for instance
+      #  plugins = [
+      # { plugin=far-vim; config = "let g:far#source='rg'"; optional = false; }
+      # ]
+      plugins ? [ ],
+      ...
+    }@attrs:
+    assert
+      withPython2
+      -> throw "Python2 support has been removed from the neovim wrapper, please remove withPython2 and python2Env.";
+
+    assert
+      packpathDirs != null
+      -> throw "packpathdirs is not used anymore: pass a list of neovim plugin derivations in 'plugins' instead.";
+
+    stdenv.mkDerivation (
+      finalAttrs:
+      let
+        pluginsNormalized = neovimUtils.normalizePlugins finalAttrs.plugins;
+
+        myVimPackage = neovimUtils.normalizedPluginsToVimPackage pluginsNormalized;
+
+        rubyEnv = bundlerEnv {
+          name = "neovim-ruby-env";
+          gemdir = ./ruby_provider;
+          postBuild = ''
+            ln -sf ${ruby}/bin/* $out/bin
+          '';
+        };
+
+        pluginRC = lib.foldl (
+          acc: p: if p.config != null then acc ++ [ p.config ] else acc
+        ) [ ] pluginsNormalized;
+
+        # a limited RC script used only to generate the manifest for remote plugins
+        manifestRc = vimUtils.vimrcContent { customRC = ""; };
+        # we call vimrcContent without 'packages' to avoid the init.vim generation
+        neovimRcContent' = vimUtils.vimrcContent {
+          beforePlugins = "";
+          customRC = lib.concatStringsSep "\n" (
+            pluginRC ++ lib.optional (neovimRcContent != null) neovimRcContent
+          );
+          packages = null;
+        };
+
+        packpathDirs.myNeovimPackages = myVimPackage;
+        finalPackdir = neovimUtils.packDir packpathDirs;
+
+        luaPluginRC =
+          let
+            op =
+              acc: normalizedPlugin:
+              acc
+              ++ lib.optional (
+                finalAttrs.autoconfigure && normalizedPlugin.plugin.passthru ? initLua
+              ) normalizedPlugin.plugin.passthru.initLua;
+          in
+          lib.foldl' op [ ] pluginsNormalized;
+
+        rcContent =
+          ''
+            ${luaRcContent}
+          ''
+          + lib.optionalString (neovimRcContent' != null) ''
+            vim.cmd.source "${writeText "init.vim" neovimRcContent'}"
+          ''
+          + lib.concatStringsSep "\n" luaPluginRC;
+
+        getDeps = attrname: map (plugin: plugin.${attrname} or (_: [ ]));
+
+        requiredPlugins = vimUtils.requiredPluginsForPackage myVimPackage;
+        pluginPython3Packages = getDeps "python3Dependencies" requiredPlugins;
+
+        python3Env =
+          lib.warnIf (attrs ? python3Env)
+            "Pass your python packages via the `extraPython3Packages`, e.g., `extraPython3Packages = ps: [ ps.pandas ]`"
+            python3.pkgs.python.withPackages
+            (ps: [ ps.pynvim ] ++ (extraPython3Packages ps) ++ (lib.concatMap (f: f ps) pluginPython3Packages));
+
+        wrapperArgsStr = if lib.isString wrapperArgs then wrapperArgs else lib.escapeShellArgs wrapperArgs;
+
+        generatedWrapperArgs =
+          let
+            binPath = lib.makeBinPath (
+              lib.optional finalAttrs.withRuby rubyEnv ++ lib.optional finalAttrs.withNodeJs nodejs
+            );
+          in
+
+          # vim accepts a limited number of commands so we join them all
           [
-            "--add-flags" ''--cmd "lua ${providerLuaRc}"''
-          ]
-          ++ lib.optionals (packpathDirs.myNeovimPackages.start != [] || packpathDirs.myNeovimPackages.opt != []) [
-            "--add-flags" ''--cmd "set packpath^=${finalPackdir}"''
-            "--add-flags" ''--cmd "set rtp^=${finalPackdir}"''
+            "--add-flags"
+            ''--cmd "lua ${providerLuaRc}"''
           ]
+          ++
+            lib.optionals
+              (packpathDirs.myNeovimPackages.start != [ ] || packpathDirs.myNeovimPackages.opt != [ ])
+              [
+                "--add-flags"
+                ''--cmd "set packpath^=${finalPackdir}"''
+                "--add-flags"
+                ''--cmd "set rtp^=${finalPackdir}"''
+              ]
           ++ lib.optionals finalAttrs.withRuby [
-            "--set" "GEM_HOME" "${rubyEnv}/${rubyEnv.ruby.gemPath}"
-          ] ++ lib.optionals (binPath != "") [
-            "--suffix" "PATH" ":" binPath
+            "--set"
+            "GEM_HOME"
+            "${rubyEnv}/${rubyEnv.ruby.gemPath}"
           ]
-          ;
+          ++ lib.optionals (binPath != "") [
+            "--suffix"
+            "PATH"
+            ":"
+            binPath
+          ];
+
+        providerLuaRc = neovimUtils.generateProviderRc {
+          inherit (finalAttrs)
+            withPython3
+            withNodeJs
+            withPerl
+            withRuby
+            ;
+        };
+
+        # If configure != {}, we can't generate the rplugin.vim file with e.g
+        # NVIM_SYSTEM_RPLUGIN_MANIFEST *and* NVIM_RPLUGIN_MANIFEST env vars set in
+        # the wrapper. That's why only when configure != {} (tested both here and
+        # when postBuild is evaluated), we call makeWrapper once to generate a
+        # wrapper with most arguments we need, excluding those that cause problems to
+        # generate rplugin.vim, but still required for the final wrapper.
+        finalMakeWrapperArgs =
+          [
+            "${neovim-unwrapped}/bin/nvim"
+            "${placeholder "out"}/bin/nvim"
+          ]
+          ++ [
+            "--set"
+            "NVIM_SYSTEM_RPLUGIN_MANIFEST"
+            "${placeholder "out"}/rplugin.vim"
+          ]
+          ++ lib.optionals finalAttrs.wrapRc [
+            "--add-flags"
+            "-u ${writeText "init.lua" rcContent}"
+          ]
+          ++ finalAttrs.generatedWrapperArgs;
 
-    providerLuaRc = neovimUtils.generateProviderRc {
-      inherit (finalAttrs) withPython3 withNodeJs withPerl withRuby;
-    };
-
-    # If configure != {}, we can't generate the rplugin.vim file with e.g
-    # NVIM_SYSTEM_RPLUGIN_MANIFEST *and* NVIM_RPLUGIN_MANIFEST env vars set in
-    # the wrapper. That's why only when configure != {} (tested both here and
-    # when postBuild is evaluated), we call makeWrapper once to generate a
-    # wrapper with most arguments we need, excluding those that cause problems to
-    # generate rplugin.vim, but still required for the final wrapper.
-    finalMakeWrapperArgs =
-      [ "${neovim-unwrapped}/bin/nvim" "${placeholder "out"}/bin/nvim" ]
-      ++ [ "--set" "NVIM_SYSTEM_RPLUGIN_MANIFEST" "${placeholder "out"}/rplugin.vim" ]
-      ++ lib.optionals finalAttrs.wrapRc [ "--add-flags" "-u ${writeText "init.lua" rcContent}" ]
-      ++ finalAttrs.generatedWrapperArgs
-      ;
-
-    perlEnv = perl.withPackages (p: [ p.NeovimExt p.Appcpanminus ]);
-
-    pname = "neovim";
-    version = lib.getVersion neovim-unwrapped;
-  in {
-      name = "${pname}-${version}${extraName}";
-      inherit pname version;
-      inherit plugins;
-
-      __structuredAttrs = true;
-      dontUnpack = true;
-      inherit viAlias vimAlias withNodeJs withPython3 withPerl withRuby;
-      inherit autoconfigure wrapRc providerLuaRc packpathDirs;
-      inherit python3Env rubyEnv;
-      inherit wrapperArgs generatedWrapperArgs;
-      luaRcContent = rcContent;
-      # Remove the symlinks created by symlinkJoin which we need to perform
-      # extra actions upon
-      postBuild = lib.optionalString stdenv.hostPlatform.isLinux ''
-        rm $out/share/applications/nvim.desktop
-        substitute ${neovim-unwrapped}/share/applications/nvim.desktop $out/share/applications/nvim.desktop \
-          --replace-warn 'Name=Neovim' 'Name=Neovim wrapper'
-      ''
-      + lib.optionalString finalAttrs.withPython3 ''
-        makeWrapper ${python3Env.interpreter} $out/bin/nvim-python3 --unset PYTHONPATH --unset PYTHONSAFEPATH
-      ''
-      + lib.optionalString (finalAttrs.withRuby) ''
-        ln -s ${finalAttrs.rubyEnv}/bin/neovim-ruby-host $out/bin/nvim-ruby
-      ''
-      + lib.optionalString finalAttrs.withNodeJs ''
-        ln -s ${neovim-node-client}/bin/neovim-node-host $out/bin/nvim-node
-      ''
-      + lib.optionalString finalAttrs.withPerl ''
-        ln -s ${perlEnv}/bin/perl $out/bin/nvim-perl
-      ''
-      + lib.optionalString finalAttrs.vimAlias ''
-        ln -s $out/bin/nvim $out/bin/vim
-      ''
-      + lib.optionalString finalAttrs.viAlias ''
-        ln -s $out/bin/nvim $out/bin/vi
-      ''
-      + lib.optionalString (manifestRc != null) (let
-        manifestWrapperArgs =
-          [ "${neovim-unwrapped}/bin/nvim" "${placeholder "out"}/bin/nvim-wrapper" ] ++ finalAttrs.generatedWrapperArgs;
-      in ''
-        echo "Generating remote plugin manifest"
-        export NVIM_RPLUGIN_MANIFEST=$out/rplugin.vim
-        makeWrapper ${lib.escapeShellArgs manifestWrapperArgs} ${wrapperArgsStr}
-
-        # Some plugins assume that the home directory is accessible for
-        # initializing caches, temporary files, etc. Even if the plugin isn't
-        # actively used, it may throw an error as soon as Neovim is launched
-        # (e.g., inside an autoload script), causing manifest generation to
-        # fail. Therefore, let's create a fake home directory before generating
-        # the manifest, just to satisfy the needs of these plugins.
-        #
-        # See https://github.com/Yggdroot/LeaderF/blob/v1.21/autoload/lfMru.vim#L10
-        # for an example of this behavior.
-        export HOME="$(mktemp -d)"
-        # Launch neovim with a vimrc file containing only the generated plugin
-        # code. Pass various flags to disable temp file generation
-        # (swap/viminfo) and redirect errors to stderr.
-        # Only display the log on error since it will contain a few normally
-        # irrelevant messages.
-        if ! $out/bin/nvim-wrapper \
-          -u ${writeText "manifest.vim" manifestRc} \
-          -i NONE -n \
-          -V1rplugins.log \
-          +UpdateRemotePlugins +quit! > outfile 2>&1; then
-          cat outfile
-          echo -e "\nGenerating rplugin.vim failed!"
-          exit 1
-        fi
-        rm "${placeholder "out"}/bin/nvim-wrapper"
-      '')
-      + ''
-        rm $out/bin/nvim
-        touch $out/rplugin.vim
-
-        echo "Looking for lua dependencies..."
-        source ${lua}/nix-support/utils.sh
-
-        _addToLuaPath "${finalPackdir}"
-
-        echo "LUA_PATH towards the end of packdir: $LUA_PATH"
-
-        makeWrapper ${lib.escapeShellArgs finalMakeWrapperArgs} ${wrapperArgsStr} \
-            --prefix LUA_PATH ';' "$LUA_PATH" \
-            --prefix LUA_CPATH ';' "$LUA_CPATH"
-      '';
-
-    buildPhase = ''
-      runHook preBuild
-      mkdir -p $out
-      for i in ${neovim-unwrapped}; do
-        lndir -silent $i $out
-      done
-      runHook postBuild
-    '';
-
-    preferLocalBuild = true;
-
-    nativeBuildInputs = [ makeWrapper lndir ];
-
-    # A Vim "package", see ':h packages'
-    vimPackage = myVimPackage;
-
-    checkPhase = ''
-      runHook preCheck
-
-      $out/bin/nvim -i NONE -e +quitall!
-      runHook postCheck
-      '';
-
-    passthru = {
-      inherit providerLuaRc packpathDirs;
-      unwrapped = neovim-unwrapped;
-      initRc = neovimRcContent';
-
-      tests = callPackage ./tests {
-      };
-    };
-
-    meta = {
-      inherit (neovim-unwrapped.meta)
-        description
-        longDescription
-        homepage
-        mainProgram
-        license
-        maintainers
-        platforms;
-
-      # To prevent builds on hydra
-      hydraPlatforms = [];
-      # prefer wrapper over the package
-      priority = (neovim-unwrapped.meta.priority or lib.meta.defaultPriority) - 1;
-    };
-  });
+        perlEnv = perl.withPackages (p: [
+          p.NeovimExt
+          p.Appcpanminus
+        ]);
+
+        pname = "neovim";
+        version = lib.getVersion neovim-unwrapped;
+      in
+      {
+        name = "${pname}-${version}${extraName}";
+        inherit pname version;
+        inherit plugins;
+
+        __structuredAttrs = true;
+        dontUnpack = true;
+        inherit
+          viAlias
+          vimAlias
+          withNodeJs
+          withPython3
+          withPerl
+          withRuby
+          ;
+        inherit
+          autoconfigure
+          wrapRc
+          providerLuaRc
+          packpathDirs
+          ;
+        inherit python3Env rubyEnv;
+        inherit wrapperArgs generatedWrapperArgs;
+        luaRcContent = rcContent;
+        # Remove the symlinks created by symlinkJoin which we need to perform
+        # extra actions upon
+        postBuild =
+          lib.optionalString stdenv.hostPlatform.isLinux ''
+            rm $out/share/applications/nvim.desktop
+            substitute ${neovim-unwrapped}/share/applications/nvim.desktop $out/share/applications/nvim.desktop \
+              --replace-warn 'Name=Neovim' 'Name=Neovim wrapper'
+          ''
+          + lib.optionalString finalAttrs.withPython3 ''
+            makeWrapper ${python3Env.interpreter} $out/bin/nvim-python3 --unset PYTHONPATH --unset PYTHONSAFEPATH
+          ''
+          + lib.optionalString (finalAttrs.withRuby) ''
+            ln -s ${finalAttrs.rubyEnv}/bin/neovim-ruby-host $out/bin/nvim-ruby
+          ''
+          + lib.optionalString finalAttrs.withNodeJs ''
+            ln -s ${neovim-node-client}/bin/neovim-node-host $out/bin/nvim-node
+          ''
+          + lib.optionalString finalAttrs.withPerl ''
+            ln -s ${perlEnv}/bin/perl $out/bin/nvim-perl
+          ''
+          + lib.optionalString finalAttrs.vimAlias ''
+            ln -s $out/bin/nvim $out/bin/vim
+          ''
+          + lib.optionalString finalAttrs.viAlias ''
+            ln -s $out/bin/nvim $out/bin/vi
+          ''
+          + lib.optionalString (manifestRc != null) (
+            let
+              manifestWrapperArgs = [
+                "${neovim-unwrapped}/bin/nvim"
+                "${placeholder "out"}/bin/nvim-wrapper"
+              ] ++ finalAttrs.generatedWrapperArgs;
+            in
+            ''
+              echo "Generating remote plugin manifest"
+              export NVIM_RPLUGIN_MANIFEST=$out/rplugin.vim
+              makeWrapper ${lib.escapeShellArgs manifestWrapperArgs} ${wrapperArgsStr}
+
+              # Some plugins assume that the home directory is accessible for
+              # initializing caches, temporary files, etc. Even if the plugin isn't
+              # actively used, it may throw an error as soon as Neovim is launched
+              # (e.g., inside an autoload script), causing manifest generation to
+              # fail. Therefore, let's create a fake home directory before generating
+              # the manifest, just to satisfy the needs of these plugins.
+              #
+              # See https://github.com/Yggdroot/LeaderF/blob/v1.21/autoload/lfMru.vim#L10
+              # for an example of this behavior.
+              export HOME="$(mktemp -d)"
+              # Launch neovim with a vimrc file containing only the generated plugin
+              # code. Pass various flags to disable temp file generation
+              # (swap/viminfo) and redirect errors to stderr.
+              # Only display the log on error since it will contain a few normally
+              # irrelevant messages.
+              if ! $out/bin/nvim-wrapper \
+                -u ${writeText "manifest.vim" manifestRc} \
+                -i NONE -n \
+                -V1rplugins.log \
+                +UpdateRemotePlugins +quit! > outfile 2>&1; then
+                cat outfile
+                echo -e "\nGenerating rplugin.vim failed!"
+                exit 1
+              fi
+              rm "${placeholder "out"}/bin/nvim-wrapper"
+            ''
+          )
+          + ''
+            rm $out/bin/nvim
+            touch $out/rplugin.vim
+
+            echo "Looking for lua dependencies..."
+            source ${lua}/nix-support/utils.sh
+
+            _addToLuaPath "${finalPackdir}"
+
+            echo "LUA_PATH towards the end of packdir: $LUA_PATH"
+
+            makeWrapper ${lib.escapeShellArgs finalMakeWrapperArgs} ${wrapperArgsStr} \
+                --prefix LUA_PATH ';' "$LUA_PATH" \
+                --prefix LUA_CPATH ';' "$LUA_CPATH"
+          '';
+
+        buildPhase = ''
+          runHook preBuild
+          mkdir -p $out
+          for i in ${neovim-unwrapped}; do
+            lndir -silent $i $out
+          done
+          runHook postBuild
+        '';
+
+        preferLocalBuild = true;
+
+        nativeBuildInputs = [
+          makeWrapper
+          lndir
+        ];
+
+        # A Vim "package", see ':h packages'
+        vimPackage = myVimPackage;
+
+        checkPhase = ''
+          runHook preCheck
+
+          $out/bin/nvim -i NONE -e +quitall!
+          runHook postCheck
+        '';
+
+        passthru = {
+          inherit providerLuaRc packpathDirs;
+          unwrapped = neovim-unwrapped;
+          initRc = neovimRcContent';
+
+          tests =
+            callPackage ./tests
+              {
+              };
+        };
+
+        meta = {
+          inherit (neovim-unwrapped.meta)
+            description
+            longDescription
+            homepage
+            mainProgram
+            license
+            maintainers
+            platforms
+            ;
+
+          # To prevent builds on hydra
+          hydraPlatforms = [ ];
+          # prefer wrapper over the package
+          priority = (neovim-unwrapped.meta.priority or lib.meta.defaultPriority) - 1;
+        };
+      }
+    );
 in
-  lib.makeOverridable wrapper
+lib.makeOverridable wrapper
diff --git a/pkgs/applications/editors/vim/common.nix b/pkgs/applications/editors/vim/common.nix
index afe60212baf7..4dbf706a0a67 100644
--- a/pkgs/applications/editors/vim/common.nix
+++ b/pkgs/applications/editors/vim/common.nix
@@ -2,7 +2,10 @@
 rec {
   version = "9.1.0787";
 
-  outputs = [ "out" "xxd" ];
+  outputs = [
+    "out"
+    "xxd"
+  ];
 
   src = fetchFromGitHub {
     owner = "vim";
@@ -34,11 +37,18 @@ rec {
 
   meta = with lib; {
     description = "Most popular clone of the VI editor";
-    homepage    = "http://www.vim.org";
-    license     = licenses.vim;
-    maintainers = with maintainers; [ das_j equirosa philiptaron ];
-    platforms   = platforms.unix;
+    homepage = "http://www.vim.org";
+    license = licenses.vim;
+    maintainers = with maintainers; [
+      das_j
+      equirosa
+      philiptaron
+    ];
+    platforms = platforms.unix;
     mainProgram = "vim";
-    outputsToInstall = [ "out" "xxd" ];
+    outputsToInstall = [
+      "out"
+      "xxd"
+    ];
   };
 }
diff --git a/pkgs/applications/editors/vim/default.nix b/pkgs/applications/editors/vim/default.nix
index b9c5f4ff7bbc..837e0b9085a0 100644
--- a/pkgs/applications/editors/vim/default.nix
+++ b/pkgs/applications/editors/vim/default.nix
@@ -1,47 +1,84 @@
-{ lib, stdenv, fetchurl, callPackage, ncurses, bash, gawk, gettext, pkg-config
-# default vimrc
-, vimrc ? fetchurl {
+{
+  lib,
+  stdenv,
+  fetchurl,
+  callPackage,
+  ncurses,
+  bash,
+  gawk,
+  gettext,
+  pkg-config,
+  # default vimrc
+  vimrc ? fetchurl {
     name = "default-vimrc";
     url = "https://raw.githubusercontent.com/archlinux/svntogit-packages/68f6d131750aa778807119e03eed70286a17b1cb/trunk/archlinux.vim";
     sha256 = "18ifhv5q9prd175q3vxbqf6qyvkk6bc7d2lhqdk0q78i68kv9y0c";
-  }
-# apple frameworks
-, Carbon, Cocoa
+  },
+  # apple frameworks
+  Carbon,
+  Cocoa,
 }:
 
 let
-  common = callPackage ./common.nix {};
+  common = callPackage ./common.nix { };
 in
 stdenv.mkDerivation {
   pname = "vim";
 
-  inherit (common) version outputs src postPatch hardeningDisable enableParallelBuilding enableParallelInstalling postFixup meta;
+  inherit (common)
+    version
+    outputs
+    src
+    postPatch
+    hardeningDisable
+    enableParallelBuilding
+    enableParallelInstalling
+    postFixup
+    meta
+    ;
 
-  nativeBuildInputs = [ gettext pkg-config ];
-  buildInputs = [ ncurses bash gawk ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [ Carbon Cocoa ];
+  nativeBuildInputs = [
+    gettext
+    pkg-config
+  ];
+  buildInputs =
+    [
+      ncurses
+      bash
+      gawk
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isDarwin [
+      Carbon
+      Cocoa
+    ];
 
   strictDeps = true;
 
-  configureFlags = [
-    "--enable-multibyte"
-    "--enable-nls"
-  ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) ([
-    "vim_cv_toupper_broken=no"
-    "--with-tlib=ncurses"
-    "vim_cv_terminfo=yes"
-    "vim_cv_tgetent=zero" # it does on native anyway
-    "vim_cv_tty_group=tty"
-    "vim_cv_tty_mode=0660"
-    "vim_cv_getcwd_broken=no"
-    "vim_cv_stat_ignores_slash=yes"
-    "vim_cv_memmove_handles_overlap=yes"
-  ] ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
-    "vim_cv_timer_create=no"
-    "vim_cv_timer_create_with_lrt=yes"
-  ] ++ lib.optionals (!stdenv.hostPlatform.isFreeBSD) [
-    "vim_cv_timer_create=yes"
-  ]);
+  configureFlags =
+    [
+      "--enable-multibyte"
+      "--enable-nls"
+    ]
+    ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) (
+      [
+        "vim_cv_toupper_broken=no"
+        "--with-tlib=ncurses"
+        "vim_cv_terminfo=yes"
+        "vim_cv_tgetent=zero" # it does on native anyway
+        "vim_cv_tty_group=tty"
+        "vim_cv_tty_mode=0660"
+        "vim_cv_getcwd_broken=no"
+        "vim_cv_stat_ignores_slash=yes"
+        "vim_cv_memmove_handles_overlap=yes"
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isFreeBSD [
+        "vim_cv_timer_create=no"
+        "vim_cv_timer_create_with_lrt=yes"
+      ]
+      ++ lib.optionals (!stdenv.hostPlatform.isFreeBSD) [
+        "vim_cv_timer_create=yes"
+      ]
+    );
 
   # which.sh is used to for vim's own shebang patching, so make it find
   # binaries for the host platform.
diff --git a/pkgs/applications/editors/vim/full.nix b/pkgs/applications/editors/vim/full.nix
index 5183ee5d39f2..34aa8e84721a 100644
--- a/pkgs/applications/editors/vim/full.nix
+++ b/pkgs/applications/editors/vim/full.nix
@@ -1,33 +1,60 @@
-{ source ? "default", callPackage, lib, stdenv, ncurses, pkg-config, gettext
-, writeText, config, glib, gtk2-x11, gtk3-x11, lua, python3, perl, tcl, ruby
-, libX11, libXext, libSM, libXpm, libXt, libXaw, libXau, libXmu, libsodium
-, libICE
-, vimPlugins
-, makeWrapper
-, wrapGAppsHook3
-
-# apple frameworks
-, CoreServices, CoreData, Cocoa, Foundation, libobjc
-
-, features          ? "huge" # One of tiny, small, normal, big or huge
-, wrapPythonDrv     ? false
-, guiSupport        ? config.vim.gui or (if stdenv.hostPlatform.isDarwin then "gtk2" else "gtk3")
-, luaSupport        ? config.vim.lua or true
-, perlSupport       ? config.vim.perl or false      # Perl interpreter
-, pythonSupport     ? config.vim.python or true     # Python interpreter
-, rubySupport       ? config.vim.ruby or true       # Ruby interpreter
-, nlsSupport        ? config.vim.nls or false       # Enable NLS (gettext())
-, tclSupport        ? config.vim.tcl or false       # Include Tcl interpreter
-, multibyteSupport  ? config.vim.multibyte or false # Enable multibyte editing support
-, cscopeSupport     ? config.vim.cscope or true     # Enable cscope interface
-, netbeansSupport   ? config.netbeans or true       # Enable NetBeans integration support.
-, ximSupport        ? config.vim.xim or true        # less than 15KB, needed for deadkeys
-, darwinSupport     ? config.vim.darwin or false    # Enable Darwin support
-, ftNixSupport      ? config.vim.ftNix or true      # Add nix indentation support from vim-nix (not needed for basic syntax highlighting)
-, sodiumSupport     ? config.vim.sodium or true     # Enable sodium based encryption
+{
+  source ? "default",
+  callPackage,
+  lib,
+  stdenv,
+  ncurses,
+  pkg-config,
+  gettext,
+  writeText,
+  config,
+  glib,
+  gtk2-x11,
+  gtk3-x11,
+  lua,
+  python3,
+  perl,
+  tcl,
+  ruby,
+  libX11,
+  libXext,
+  libSM,
+  libXpm,
+  libXt,
+  libXaw,
+  libXau,
+  libXmu,
+  libsodium,
+  libICE,
+  vimPlugins,
+  makeWrapper,
+  wrapGAppsHook3,
+
+  # apple frameworks
+  CoreServices,
+  CoreData,
+  Cocoa,
+  Foundation,
+  libobjc,
+
+  features ? "huge", # One of tiny, small, normal, big or huge
+  wrapPythonDrv ? false,
+  guiSupport ? config.vim.gui or (if stdenv.hostPlatform.isDarwin then "gtk2" else "gtk3"),
+  luaSupport ? config.vim.lua or true,
+  perlSupport ? config.vim.perl or false, # Perl interpreter
+  pythonSupport ? config.vim.python or true, # Python interpreter
+  rubySupport ? config.vim.ruby or true, # Ruby interpreter
+  nlsSupport ? config.vim.nls or false, # Enable NLS (gettext())
+  tclSupport ? config.vim.tcl or false, # Include Tcl interpreter
+  multibyteSupport ? config.vim.multibyte or false, # Enable multibyte editing support
+  cscopeSupport ? config.vim.cscope or true, # Enable cscope interface
+  netbeansSupport ? config.netbeans or true, # Enable NetBeans integration support.
+  ximSupport ? config.vim.xim or true, # less than 15KB, needed for deadkeys
+  darwinSupport ? config.vim.darwin or false, # Enable Darwin support
+  ftNixSupport ? config.vim.ftNix or true, # Add nix indentation support from vim-nix (not needed for basic syntax highlighting)
+  sodiumSupport ? config.vim.sodium or true, # Enable sodium based encryption
 }:
 
-
 let
   nixosRuntimepath = writeText "nixos-vimrc" ''
     set nocompatible
@@ -59,13 +86,21 @@ let
     endif
   '';
 
-  common = callPackage ./common.nix {};
+  common = callPackage ./common.nix { };
 
-in stdenv.mkDerivation {
+in
+stdenv.mkDerivation {
 
   pname = "vim-full";
 
-  inherit (common) version outputs postPatch hardeningDisable enableParallelBuilding meta;
+  inherit (common)
+    version
+    outputs
+    postPatch
+    hardeningDisable
+    enableParallelBuilding
+    meta
+    ;
 
   src = builtins.getAttr source {
     default = common.src; # latest release
@@ -73,74 +108,79 @@ in stdenv.mkDerivation {
 
   patches = [ ./cflags-prune.diff ];
 
-  configureFlags = [
-    "--with-features=${features}"
-    "--disable-xsmp"              # XSMP session management
-    "--disable-xsmp_interact"     # XSMP interaction
-    "--disable-workshop"          # Sun Visual Workshop support
-    "--disable-sniff"             # Sniff interface
-    "--disable-hangulinput"       # Hangul input support
-    "--disable-fontset"           # X fontset output support
-    "--disable-acl"               # ACL support
-    "--disable-gpm"               # GPM (Linux mouse daemon)
-    "--disable-mzschemeinterp"
-    "--disable-gtk_check"
-    "--disable-gtk2_check"
-    "--disable-gnome_check"
-    "--disable-motif_check"
-    "--disable-athena_check"
-    "--disable-nextaf_check"
-    "--disable-carbon_check"
-    "--disable-gtktest"
-  ] ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    "vim_cv_toupper_broken=no"
-    "--with-tlib=ncurses"
-    "vim_cv_terminfo=yes"
-    "vim_cv_tgetent=zero" # it does on native anyway
-    "vim_cv_tty_group=tty"
-    "vim_cv_tty_mode=0660"
-    "vim_cv_getcwd_broken=no"
-    "vim_cv_stat_ignores_slash=yes"
-    "vim_cv_memmove_handles_overlap=yes"
-  ]
+  configureFlags =
+    [
+      "--with-features=${features}"
+      "--disable-xsmp" # XSMP session management
+      "--disable-xsmp_interact" # XSMP interaction
+      "--disable-workshop" # Sun Visual Workshop support
+      "--disable-sniff" # Sniff interface
+      "--disable-hangulinput" # Hangul input support
+      "--disable-fontset" # X fontset output support
+      "--disable-acl" # ACL support
+      "--disable-gpm" # GPM (Linux mouse daemon)
+      "--disable-mzschemeinterp"
+      "--disable-gtk_check"
+      "--disable-gtk2_check"
+      "--disable-gnome_check"
+      "--disable-motif_check"
+      "--disable-athena_check"
+      "--disable-nextaf_check"
+      "--disable-carbon_check"
+      "--disable-gtktest"
+    ]
+    ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+      "vim_cv_toupper_broken=no"
+      "--with-tlib=ncurses"
+      "vim_cv_terminfo=yes"
+      "vim_cv_tgetent=zero" # it does on native anyway
+      "vim_cv_tty_group=tty"
+      "vim_cv_tty_mode=0660"
+      "vim_cv_getcwd_broken=no"
+      "vim_cv_stat_ignores_slash=yes"
+      "vim_cv_memmove_handles_overlap=yes"
+    ]
     ++ lib.optional (guiSupport == "gtk2" || guiSupport == "gtk3") "--enable-gui=${guiSupport}"
-  ++ lib.optional stdenv.hostPlatform.isDarwin
-     (if darwinSupport then "--enable-darwin" else "--disable-darwin")
-  ++ lib.optionals luaSupport [
-    "--with-lua-prefix=${lua}"
-    "--enable-luainterp"
-  ] ++ lib.optionals lua.pkgs.isLuaJIT [
-    "--with-luajit"
-  ]
-  ++ lib.optionals pythonSupport [
-    "--enable-python3interp=yes"
-    "--with-python3-config-dir=${python3}/lib"
-    # Disables Python 2
-    "--disable-pythoninterp"
-  ]
-  ++ lib.optional nlsSupport          "--enable-nls"
-  ++ lib.optional perlSupport         "--enable-perlinterp"
-  ++ lib.optional rubySupport         "--enable-rubyinterp"
-  ++ lib.optional tclSupport          "--enable-tclinterp"
-  ++ lib.optional multibyteSupport    "--enable-multibyte"
-  ++ lib.optional cscopeSupport       "--enable-cscope"
-  ++ lib.optional netbeansSupport     "--enable-netbeans"
-  ++ lib.optional ximSupport          "--enable-xim"
-  ++ lib.optional sodiumSupport       "--enable-sodium";
-
-  nativeBuildInputs = [
-    pkg-config
-  ]
-  ++ lib.optional wrapPythonDrv makeWrapper
-  ++ lib.optional nlsSupport gettext
-  ++ lib.optional perlSupport perl
-  ++ lib.optional (guiSupport == "gtk3") wrapGAppsHook3
-  ;
-
-  buildInputs = [
-    ncurses
-    glib
-  ]
+    ++ lib.optional stdenv.hostPlatform.isDarwin (
+      if darwinSupport then "--enable-darwin" else "--disable-darwin"
+    )
+    ++ lib.optionals luaSupport [
+      "--with-lua-prefix=${lua}"
+      "--enable-luainterp"
+    ]
+    ++ lib.optionals lua.pkgs.isLuaJIT [
+      "--with-luajit"
+    ]
+    ++ lib.optionals pythonSupport [
+      "--enable-python3interp=yes"
+      "--with-python3-config-dir=${python3}/lib"
+      # Disables Python 2
+      "--disable-pythoninterp"
+    ]
+    ++ lib.optional nlsSupport "--enable-nls"
+    ++ lib.optional perlSupport "--enable-perlinterp"
+    ++ lib.optional rubySupport "--enable-rubyinterp"
+    ++ lib.optional tclSupport "--enable-tclinterp"
+    ++ lib.optional multibyteSupport "--enable-multibyte"
+    ++ lib.optional cscopeSupport "--enable-cscope"
+    ++ lib.optional netbeansSupport "--enable-netbeans"
+    ++ lib.optional ximSupport "--enable-xim"
+    ++ lib.optional sodiumSupport "--enable-sodium";
+
+  nativeBuildInputs =
+    [
+      pkg-config
+    ]
+    ++ lib.optional wrapPythonDrv makeWrapper
+    ++ lib.optional nlsSupport gettext
+    ++ lib.optional perlSupport perl
+    ++ lib.optional (guiSupport == "gtk3") wrapGAppsHook3;
+
+  buildInputs =
+    [
+      ncurses
+      glib
+    ]
     # All X related dependencies
     ++ lib.optionals (guiSupport == "gtk2" || guiSupport == "gtk3") [
       libSM
@@ -155,7 +195,13 @@ in stdenv.mkDerivation {
     ]
     ++ lib.optional (guiSupport == "gtk2") gtk2-x11
     ++ lib.optional (guiSupport == "gtk3") gtk3-x11
-    ++ lib.optionals darwinSupport [ CoreServices CoreData Cocoa Foundation libobjc ]
+    ++ lib.optionals darwinSupport [
+      CoreServices
+      CoreData
+      Cocoa
+      Foundation
+      libobjc
+    ]
     ++ lib.optional luaSupport lua
     ++ lib.optional pythonSupport python3
     ++ lib.optional tclSupport tcl
@@ -166,24 +212,28 @@ in stdenv.mkDerivation {
   env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isDarwin "-fdeclspec";
 
   preConfigure = lib.optionalString ftNixSupport ''
-      cp ${vimPlugins.vim-nix.src}/ftplugin/nix.vim runtime/ftplugin/nix.vim
-      cp ${vimPlugins.vim-nix.src}/indent/nix.vim runtime/indent/nix.vim
-    '';
+    cp ${vimPlugins.vim-nix.src}/ftplugin/nix.vim runtime/ftplugin/nix.vim
+    cp ${vimPlugins.vim-nix.src}/indent/nix.vim runtime/indent/nix.vim
+  '';
 
   preInstall = ''
     mkdir -p $out/share/applications $out/share/icons/{hicolor,locolor}/{16x16,32x32,48x48}/apps
   '';
 
-  postInstall = ''
-    ln -s $out/bin/vim $out/bin/vi
-  '' + lib.optionalString stdenv.hostPlatform.isLinux ''
-    ln -sfn '${nixosRuntimepath}' "$out"/share/vim/vimrc
-  '';
+  postInstall =
+    ''
+      ln -s $out/bin/vim $out/bin/vi
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      ln -sfn '${nixosRuntimepath}' "$out"/share/vim/vimrc
+    '';
 
-  postFixup = common.postFixup + lib.optionalString wrapPythonDrv ''
-    wrapProgram "$out/bin/vim" --prefix PATH : "${python3}/bin" \
-      --set NIX_PYTHONPATH "${python3}/${python3.sitePackages}"
-  '';
+  postFixup =
+    common.postFixup
+    + lib.optionalString wrapPythonDrv ''
+      wrapProgram "$out/bin/vim" --prefix PATH : "${python3}/bin" \
+        --set NIX_PYTHONPATH "${python3}/${python3.sitePackages}"
+    '';
 
   dontStrip = true;
 }
diff --git a/pkgs/applications/editors/vim/macvim-configurable.nix b/pkgs/applications/editors/vim/macvim-configurable.nix
index cca5d06ba90a..36253f918a5c 100644
--- a/pkgs/applications/editors/vim/macvim-configurable.nix
+++ b/pkgs/applications/editors/vim/macvim-configurable.nix
@@ -1,63 +1,81 @@
-{ lib, stdenv, callPackage, vimUtils, buildEnv, makeWrapper }:
+{
+  lib,
+  stdenv,
+  callPackage,
+  vimUtils,
+  buildEnv,
+  makeWrapper,
+}:
 
 let
-  makeCustomizable = macvim: macvim // {
-    # configure expects the same args as vimUtils.vimrcFile.
-    # This is the same as the value given to neovim.override { configure = … }
-    # or the value of vim-full.customize { vimrcConfig = … }
-    #
-    # Note: Like neovim and vim-full, configuring macvim disables the
-    # sourcing of the user's vimrc. Use `customRC = "source $HOME/.vim/vimrc"`
-    # if you want to preserve that behavior.
-    configure = let
-      doConfig = config: let
-        vimrcConfig = config // {
-          # always source the bundled system vimrc
-          beforePlugins = ''
-            source $VIM/vimrc
-            ${config.beforePlugins or ""}
-          '';
-        };
-      in buildEnv {
-        name = macvim.name;
-        paths = [ macvim ];
-        pathsToLink = [
-          "/"
-          "/bin"
-          "/Applications/MacVim.app/Contents/MacOS"
-          "/Applications/MacVim.app/Contents/bin"
-        ];
-        nativeBuildInputs = [ makeWrapper ];
-        # We need to do surgery on the resulting app. We can't just make a wrapper for vim because this
-        # is a GUI app. We need to copy the actual GUI executable image as AppKit uses the loaded image's
-        # path to locate the bundle. We can use symlinks for other executables and resources though.
-        postBuild = ''
-          # Replace the Contents/MacOS/MacVim symlink with the original file
-          target=$(readlink $out/Applications/MacVim.app/Contents/MacOS/MacVim)
-          rm $out/Applications/MacVim.app/Contents/MacOS/MacVim
-          cp -a -t $out/Applications/MacVim.app/Contents/MacOS "$target"
+  makeCustomizable =
+    macvim:
+    macvim
+    // {
+      # configure expects the same args as vimUtils.vimrcFile.
+      # This is the same as the value given to neovim.override { configure = … }
+      # or the value of vim-full.customize { vimrcConfig = … }
+      #
+      # Note: Like neovim and vim-full, configuring macvim disables the
+      # sourcing of the user's vimrc. Use `customRC = "source $HOME/.vim/vimrc"`
+      # if you want to preserve that behavior.
+      configure =
+        let
+          doConfig =
+            config:
+            let
+              vimrcConfig = config // {
+                # always source the bundled system vimrc
+                beforePlugins = ''
+                  source $VIM/vimrc
+                  ${config.beforePlugins or ""}
+                '';
+              };
+            in
+            buildEnv {
+              name = macvim.name;
+              paths = [ macvim ];
+              pathsToLink = [
+                "/"
+                "/bin"
+                "/Applications/MacVim.app/Contents/MacOS"
+                "/Applications/MacVim.app/Contents/bin"
+              ];
+              nativeBuildInputs = [ makeWrapper ];
+              # We need to do surgery on the resulting app. We can't just make a wrapper for vim because this
+              # is a GUI app. We need to copy the actual GUI executable image as AppKit uses the loaded image's
+              # path to locate the bundle. We can use symlinks for other executables and resources though.
+              postBuild = ''
+                # Replace the Contents/MacOS/MacVim symlink with the original file
+                target=$(readlink $out/Applications/MacVim.app/Contents/MacOS/MacVim)
+                rm $out/Applications/MacVim.app/Contents/MacOS/MacVim
+                cp -a -t $out/Applications/MacVim.app/Contents/MacOS "$target"
 
-          # Wrap the Vim binary for our vimrc
-          wrapProgram $out/Applications/MacVim.app/Contents/MacOS/Vim \
-            --add-flags "-u ${vimUtils.vimrcFile vimrcConfig}"
+                # Wrap the Vim binary for our vimrc
+                wrapProgram $out/Applications/MacVim.app/Contents/MacOS/Vim \
+                  --add-flags "-u ${vimUtils.vimrcFile vimrcConfig}"
 
-          # Replace each symlink in bin/ with the original. Most of them point at other symlinks
-          # and we need those original symlinks to point into our new app bundle.
-          for prefix in bin Applications/MacVim.app/Contents/bin; do
-            for link in $out/$prefix/*; do
-              target=$(readlink "$link")
-              # don't copy binaries like vimtutor, but we do need mvim
-              [ -L "$target" ] || [ "$(basename "$target")" = mvim ] || continue;
-              rm "$link"
-              cp -a -t $out/$prefix "$target"
-            done
-          done
-        '';
-        meta = macvim.meta;
-      };
-    in lib.makeOverridable (lib.setFunctionArgs doConfig (lib.functionArgs vimUtils.vimrcFile));
+                # Replace each symlink in bin/ with the original. Most of them point at other symlinks
+                # and we need those original symlinks to point into our new app bundle.
+                for prefix in bin Applications/MacVim.app/Contents/bin; do
+                  for link in $out/$prefix/*; do
+                    target=$(readlink "$link")
+                    # don't copy binaries like vimtutor, but we do need mvim
+                    [ -L "$target" ] || [ "$(basename "$target")" = mvim ] || continue;
+                    rm "$link"
+                    cp -a -t $out/$prefix "$target"
+                  done
+                done
+              '';
+              meta = macvim.meta;
+            };
+        in
+        lib.makeOverridable (lib.setFunctionArgs doConfig (lib.functionArgs vimUtils.vimrcFile));
 
-    override = f: makeCustomizable (macvim.override f);
-    overrideAttrs = f: makeCustomizable (macvim.overrideAttrs f);
-  };
-in { inherit makeCustomizable; }
+      override = f: makeCustomizable (macvim.override f);
+      overrideAttrs = f: makeCustomizable (macvim.overrideAttrs f);
+    };
+in
+{
+  inherit makeCustomizable;
+}
diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
index 23aa24ff9b6d..3d401f553f35 100644
--- a/pkgs/applications/editors/vim/macvim.nix
+++ b/pkgs/applications/editors/vim/macvim.nix
@@ -1,18 +1,19 @@
-{ lib
-, stdenv
-, fetchFromGitHub
-, runCommand
-, ncurses
-, gettext
-, pkg-config
-, cscope
-, ruby_3_2
-, tcl
-, perl540
-, luajit
-, darwin
-, libiconv
-, python3
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  runCommand,
+  ncurses,
+  gettext,
+  pkg-config,
+  cscope,
+  ruby_3_2,
+  tcl,
+  perl540,
+  luajit,
+  darwin,
+  libiconv,
+  python3,
 }:
 
 # Try to match MacVim's documented script interface compatibility
@@ -25,7 +26,7 @@ let
   # Some of these we could patch into the relevant source files (such as xcodebuild and
   # qlmanage) but some are used by Xcode itself and we have no choice but to put them in PATH.
   # Symlinking them in this way is better than just putting all of /usr/bin in there.
-  buildSymlinks = runCommand "macvim-build-symlinks" {} ''
+  buildSymlinks = runCommand "macvim-build-symlinks" { } ''
     mkdir -p $out/bin
     ln -s /usr/bin/xcrun /usr/bin/xcodebuild /usr/bin/tiffutil /usr/bin/qlmanage $out/bin
   '';
@@ -45,9 +46,19 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
-  nativeBuildInputs = [ pkg-config buildSymlinks ];
+  nativeBuildInputs = [
+    pkg-config
+    buildSymlinks
+  ];
   buildInputs = [
-    gettext ncurses cscope luajit ruby tcl perl python3
+    gettext
+    ncurses
+    cscope
+    luajit
+    ruby
+    tcl
+    perl
+    python3
   ];
 
   patches = [ ./macvim.patch ];
@@ -123,8 +134,7 @@ stdenv.mkDerivation (finalAttrs: {
         XCODEFLAGS="-scheme MacVim -derivedDataPath $NIX_BUILD_TOP/derivedData"
         --with-xcodecfg="Release"
       )
-    ''
-  ;
+    '';
 
   # Because we're building with system clang, this means we're building against Xcode's SDK and
   # linking against system libraries. The configure script is picking up Nix Libsystem (via ruby)
@@ -205,6 +215,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.vim;
     maintainers = [ ];
     platforms = platforms.darwin;
-    hydraPlatforms = []; # hydra can't build this as long as we rely on Xcode and sandboxProfile
+    hydraPlatforms = [ ]; # hydra can't build this as long as we rely on Xcode and sandboxProfile
   };
 })
diff --git a/pkgs/applications/editors/vim/plugins/aliases.nix b/pkgs/applications/editors/vim/plugins/aliases.nix
index 8a95ceb753e0..da7d51abb4b2 100644
--- a/pkgs/applications/editors/vim/plugins/aliases.nix
+++ b/pkgs/applications/editors/vim/plugins/aliases.nix
@@ -6,145 +6,147 @@ final: prev:
 let
   # Removing recurseForDerivation prevents derivations of aliased attribute
   # set to appear while listing all the packages available.
-  removeRecurseForDerivations = alias:
+  removeRecurseForDerivations =
+    alias:
     if alias.recurseForDerivations or false then
-      lib.removeAttrs alias ["recurseForDerivations"]
-    else alias;
+      lib.removeAttrs alias [ "recurseForDerivations" ]
+    else
+      alias;
 
   # Disabling distribution prevents top-level aliases for non-recursed package
   # sets from building on Hydra.
-  removeDistribute = alias:
-    if lib.isDerivation alias then
-      lib.dontDistribute alias
-    else alias;
+  removeDistribute = alias: if lib.isDerivation alias then lib.dontDistribute alias else alias;
 
   # Make sure that we are not shadowing something from
   # all-packages.nix.
-  checkInPkgs = n: alias: if builtins.hasAttr n prev
-                          then throw "Alias ${n} is still in vim-plugins"
-                          else alias;
+  checkInPkgs =
+    n: alias: if builtins.hasAttr n prev then throw "Alias ${n} is still in vim-plugins" else alias;
 
-  mapAliases = aliases:
-    lib.mapAttrs (n: alias: removeDistribute
-                             (removeRecurseForDerivations
-                              (checkInPkgs n alias)))
-                     aliases;
+  mapAliases =
+    aliases:
+    lib.mapAttrs (
+      n: alias: removeDistribute (removeRecurseForDerivations (checkInPkgs n alias))
+    ) aliases;
 
-  deprecations = lib.mapAttrs (old: info:
-    throw "${old} was renamed to ${info.new} on ${info.date}. Please update to ${info.new}."
+  deprecations = lib.mapAttrs (
+    old: info: throw "${old} was renamed to ${info.new} on ${info.date}. Please update to ${info.new}."
   ) (lib.importJSON ./deprecated.json);
 
 in
-mapAliases (with prev; {
-  airline             = vim-airline;
-  alternative         = a-vim; # backwards compat, added 2014-10-21
-  bats                = bats-vim;
-  BufOnly             = BufOnly-vim;
-  calendar            = calendar-vim;
-  coffee-script       = vim-coffee-script;
-  coffeeScript        = vim-coffee-script; # backwards compat, added 2014-10-18
-  Solarized           = vim-colors-solarized;
-  solarized           = vim-colors-solarized;
-  colors-solarized    = vim-colors-solarized;
-  caw                 = caw-vim;
-  chad                = chadtree;
-  colorsamplerpack    = Colour-Sampler-Pack;
-  Colour_Sampler_Pack = Colour-Sampler-Pack;
-  command_T           = command-t; # backwards compat, added 2014-10-18
-  commentary          = vim-commentary;
-  committia           = committia-vim;
-  concealedyank       = concealedyank-vim;
-  context-filetype    = context_filetype-vim;
-  Cosco               = cosco-vim;
-  css_color_5056      = vim-css-color;
-  CSApprox            = csapprox;
-  csv                 = csv-vim;
-  ctrlp               = ctrlp-vim;
-  cute-python         = vim-cute-python;
-  denite              = denite-nvim;
-  easy-align          = vim-easy-align;
-  easygit             = vim-easygit;
-  easymotion          = vim-easymotion;
-  echodoc             = echodoc-vim;
-  eighties            = vim-eighties;
-  extradite           = vim-extradite;
-  fugitive            = vim-fugitive;
-  ghc-mod-vim         = ghcmod-vim;
-  ghcmod              = ghcmod-vim;
-  goyo                = goyo-vim;
-  Gist                = vim-gist;
-  gitgutter           = vim-gitgutter;
-  gundo               = gundo-vim;
-  Gundo               = gundo-vim; # backwards compat, added 2015-10-03
-  haskellConceal      = vim-haskellconceal; # backwards compat, added 2014-10-18
-  haskellConcealPlus  = vim-haskellConcealPlus;
-  haskellconceal      = vim-haskellconceal;
-  hier                = vim-hier;
-  hlint-refactor      = hlint-refactor-vim;
-  hoogle              = vim-hoogle;
-  Hoogle              = vim-hoogle;
-  indent-blankline-nvim-lua = indent-blankline-nvim; # backwards compat, added 2021-07-05
-  ipython             = vim-ipython;
-  latex-live-preview  = vim-latex-live-preview;
-  maktaba             = vim-maktaba;
-  multiple-cursors    = vim-multiple-cursors;
-  necoGhc             = neco-ghc; # backwards compat, added 2014-10-18
-  neocomplete         = neocomplete-vim;
-  neoinclude          = neoinclude-vim;
-  neomru              = neomru-vim;
-  neosnippet          = neosnippet-vim;
-  nvim-ts-rainbow     = throw "nvim-ts-rainbow has been deprecated: Use rainbow-delimiters-nvim"; # Added 2023-11-30
-  nvim-ts-rainbow2    = throw "nvim-ts-rainbow2 has been deprecated: Use rainbow-delimiters-nvim"; # Added 2023-11-30
-  The_NERD_Commenter  = nerdcommenter;
-  The_NERD_tree       = nerdtree;
-  open-browser        = open-browser-vim;
-  pathogen            = vim-pathogen;
-  peskcolor-vim       = throw "peskcolor-vim has been removed: abandoned by upstream"; # Added 2024-08-23
-  polyglot            = vim-polyglot;
-  prettyprint         = vim-prettyprint;
-  quickrun            = vim-quickrun;
-  rainbow_parentheses = rainbow_parentheses-vim;
-  repeat              = vim-repeat;
-  riv                 = riv-vim;
-  rhubarb             = vim-rhubarb;
-  sensible            = vim-sensible;
-  signature           = vim-signature;
-  snipmate            = vim-snipmate;
-  sourcemap           = sourcemap-vim;
-  "sourcemap.vim"     = sourcemap-vim;
-  surround            = vim-surround;
-  sleuth              = vim-sleuth;
-  solidity            = vim-solidity;
-  stylish-haskell     = vim-stylish-haskell;
-  stylishHaskell      = vim-stylish-haskell; # backwards compat, added 2014-10-18
-  suda-vim            = vim-suda; # backwards compat, added 2024-05-16
-  Supertab            = supertab;
-  Syntastic           = syntastic;
-  SyntaxRange         = vim-SyntaxRange;
-  table-mode          = vim-table-mode;
-  taglist             = taglist-vim;
-  tabpagebuffer       = tabpagebuffer-vim;
-  tabpagecd           = vim-tabpagecd;
-  Tabular             = tabular;
-  Tagbar              = tagbar;
-  thumbnail           = thumbnail-vim;
-  tlib                = tlib_vim;
-  tmux-navigator      = vim-tmux-navigator;
-  tmuxNavigator       = vim-tmux-navigator; # backwards compat, added 2014-10-18
-  todo-nvim           = throw "todo-nvim has been removed: abandoned by upstream"; # Added 2023-08-23
-  tslime              = tslime-vim;
-  unite               = unite-vim;
-  UltiSnips           = ultisnips;
-  vim-addon-vim2nix   = vim2nix;
-  vim-sourcetrail     = throw "vim-sourcetrail has been removed: abandoned by upstream"; # Added 2022-08-14
-  vimproc             = vimproc-vim;
-  vimshell            = vimshell-vim;
-  vinegar             = vim-vinegar;
-  watchdogs           = vim-watchdogs;
-  WebAPI              = webapi-vim;
-  wombat256           = wombat256-vim; # backwards compat, added 2015-7-8
-  yankring            = YankRing-vim;
-  Yankring            = YankRing-vim;
-  xterm-color-table   = xterm-color-table-vim;
-  zeavim              = zeavim-vim;
-} // deprecations)
+mapAliases (
+  with prev;
+  {
+    airline = vim-airline;
+    alternative = a-vim; # backwards compat, added 2014-10-21
+    bats = bats-vim;
+    BufOnly = BufOnly-vim;
+    calendar = calendar-vim;
+    coffee-script = vim-coffee-script;
+    coffeeScript = vim-coffee-script; # backwards compat, added 2014-10-18
+    Solarized = vim-colors-solarized;
+    solarized = vim-colors-solarized;
+    colors-solarized = vim-colors-solarized;
+    caw = caw-vim;
+    chad = chadtree;
+    colorsamplerpack = Colour-Sampler-Pack;
+    Colour_Sampler_Pack = Colour-Sampler-Pack;
+    command_T = command-t; # backwards compat, added 2014-10-18
+    commentary = vim-commentary;
+    committia = committia-vim;
+    concealedyank = concealedyank-vim;
+    context-filetype = context_filetype-vim;
+    Cosco = cosco-vim;
+    css_color_5056 = vim-css-color;
+    CSApprox = csapprox;
+    csv = csv-vim;
+    ctrlp = ctrlp-vim;
+    cute-python = vim-cute-python;
+    denite = denite-nvim;
+    easy-align = vim-easy-align;
+    easygit = vim-easygit;
+    easymotion = vim-easymotion;
+    echodoc = echodoc-vim;
+    eighties = vim-eighties;
+    extradite = vim-extradite;
+    fugitive = vim-fugitive;
+    ghc-mod-vim = ghcmod-vim;
+    ghcmod = ghcmod-vim;
+    goyo = goyo-vim;
+    Gist = vim-gist;
+    gitgutter = vim-gitgutter;
+    gundo = gundo-vim;
+    Gundo = gundo-vim; # backwards compat, added 2015-10-03
+    haskellConceal = vim-haskellconceal; # backwards compat, added 2014-10-18
+    haskellConcealPlus = vim-haskellConcealPlus;
+    haskellconceal = vim-haskellconceal;
+    hier = vim-hier;
+    hlint-refactor = hlint-refactor-vim;
+    hoogle = vim-hoogle;
+    Hoogle = vim-hoogle;
+    indent-blankline-nvim-lua = indent-blankline-nvim; # backwards compat, added 2021-07-05
+    ipython = vim-ipython;
+    latex-live-preview = vim-latex-live-preview;
+    maktaba = vim-maktaba;
+    multiple-cursors = vim-multiple-cursors;
+    necoGhc = neco-ghc; # backwards compat, added 2014-10-18
+    neocomplete = neocomplete-vim;
+    neoinclude = neoinclude-vim;
+    neomru = neomru-vim;
+    neosnippet = neosnippet-vim;
+    nvim-ts-rainbow = throw "nvim-ts-rainbow has been deprecated: Use rainbow-delimiters-nvim"; # Added 2023-11-30
+    nvim-ts-rainbow2 = throw "nvim-ts-rainbow2 has been deprecated: Use rainbow-delimiters-nvim"; # Added 2023-11-30
+    The_NERD_Commenter = nerdcommenter;
+    The_NERD_tree = nerdtree;
+    open-browser = open-browser-vim;
+    pathogen = vim-pathogen;
+    peskcolor-vim = throw "peskcolor-vim has been removed: abandoned by upstream"; # Added 2024-08-23
+    polyglot = vim-polyglot;
+    prettyprint = vim-prettyprint;
+    quickrun = vim-quickrun;
+    rainbow_parentheses = rainbow_parentheses-vim;
+    repeat = vim-repeat;
+    riv = riv-vim;
+    rhubarb = vim-rhubarb;
+    sensible = vim-sensible;
+    signature = vim-signature;
+    snipmate = vim-snipmate;
+    sourcemap = sourcemap-vim;
+    "sourcemap.vim" = sourcemap-vim;
+    surround = vim-surround;
+    sleuth = vim-sleuth;
+    solidity = vim-solidity;
+    stylish-haskell = vim-stylish-haskell;
+    stylishHaskell = vim-stylish-haskell; # backwards compat, added 2014-10-18
+    suda-vim = vim-suda; # backwards compat, added 2024-05-16
+    Supertab = supertab;
+    Syntastic = syntastic;
+    SyntaxRange = vim-SyntaxRange;
+    table-mode = vim-table-mode;
+    taglist = taglist-vim;
+    tabpagebuffer = tabpagebuffer-vim;
+    tabpagecd = vim-tabpagecd;
+    Tabular = tabular;
+    Tagbar = tagbar;
+    thumbnail = thumbnail-vim;
+    tlib = tlib_vim;
+    tmux-navigator = vim-tmux-navigator;
+    tmuxNavigator = vim-tmux-navigator; # backwards compat, added 2014-10-18
+    todo-nvim = throw "todo-nvim has been removed: abandoned by upstream"; # Added 2023-08-23
+    tslime = tslime-vim;
+    unite = unite-vim;
+    UltiSnips = ultisnips;
+    vim-addon-vim2nix = vim2nix;
+    vim-sourcetrail = throw "vim-sourcetrail has been removed: abandoned by upstream"; # Added 2022-08-14
+    vimproc = vimproc-vim;
+    vimshell = vimshell-vim;
+    vinegar = vim-vinegar;
+    watchdogs = vim-watchdogs;
+    WebAPI = webapi-vim;
+    wombat256 = wombat256-vim; # backwards compat, added 2015-7-8
+    yankring = YankRing-vim;
+    Yankring = YankRing-vim;
+    xterm-color-table = xterm-color-table-vim;
+    zeavim = zeavim-vim;
+  }
+  // deprecations
+)
diff --git a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
index b746e186644e..ac5fb20e183b 100644
--- a/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
+++ b/pkgs/applications/editors/vim/plugins/build-vim-plugin.nix
@@ -1,47 +1,59 @@
-{ lib
-, stdenv
-, rtpPath
-, toVimPlugin
+{
+  lib,
+  stdenv,
+  rtpPath,
+  toVimPlugin,
 }:
 
 {
   addRtp = drv: lib.warn "`addRtp` is deprecated, does nothing." drv;
 
   buildVimPlugin =
-    { name ? "${attrs.pname}-${attrs.version}"
-    , src
-    , unpackPhase ? ""
-    , configurePhase ? ":"
-    , buildPhase ? ":"
-    , preInstall ? ""
-    , postInstall ? ""
-    , path ? "."
-    , addonInfo ? null
-    , meta ? { }
-    , ...
+    {
+      name ? "${attrs.pname}-${attrs.version}",
+      src,
+      unpackPhase ? "",
+      configurePhase ? ":",
+      buildPhase ? ":",
+      preInstall ? "",
+      postInstall ? "",
+      path ? ".",
+      addonInfo ? null,
+      meta ? { },
+      ...
     }@attrs:
     let
-      drv = stdenv.mkDerivation (attrs // {
-        name = lib.warnIf (attrs ? vimprefix) "The 'vimprefix' is now hardcoded in toVimPlugin" name;
-
-        __structuredAttrs = true;
-        inherit unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
-
-        installPhase = ''
-          runHook preInstall
-
-          target=$out/${rtpPath}/${path}
-          mkdir -p $out/${rtpPath}
-          cp -r . $target
-
-          runHook postInstall
-        '';
-
-        meta = {
-          platforms = lib.platforms.all;
-        } // meta;
-      });
+      drv = stdenv.mkDerivation (
+        attrs
+        // {
+          name = lib.warnIf (attrs ? vimprefix) "The 'vimprefix' is now hardcoded in toVimPlugin" name;
+
+          __structuredAttrs = true;
+          inherit
+            unpackPhase
+            configurePhase
+            buildPhase
+            addonInfo
+            preInstall
+            postInstall
+            ;
+
+          installPhase = ''
+            runHook preInstall
+
+            target=$out/${rtpPath}/${path}
+            mkdir -p $out/${rtpPath}
+            cp -r . $target
+
+            runHook postInstall
+          '';
+
+          meta = {
+            platforms = lib.platforms.all;
+          } // meta;
+        }
+      );
     in
-      toVimPlugin drv;
+    toVimPlugin drv;
 
 }
diff --git a/pkgs/applications/editors/vim/plugins/default.nix b/pkgs/applications/editors/vim/plugins/default.nix
index fd821bbec970..4ee82593a198 100644
--- a/pkgs/applications/editors/vim/plugins/default.nix
+++ b/pkgs/applications/editors/vim/plugins/default.nix
@@ -1,13 +1,21 @@
 # TODO check that no license information gets lost
-{ callPackage, config, lib, vimUtils, vim, darwin, llvmPackages
-, neovim-unwrapped
-, neovimUtils
+{
+  callPackage,
+  config,
+  lib,
+  vimUtils,
+  vim,
+  darwin,
+  llvmPackages,
+  neovim-unwrapped,
+  neovimUtils,
 }:
 
 let
 
-  inherit (vimUtils.override {inherit vim;})
-    buildVimPlugin;
+  inherit (vimUtils.override { inherit vim; })
+    buildVimPlugin
+    ;
 
   inherit (lib) extends;
 
@@ -30,13 +38,10 @@ let
     inherit llvmPackages;
   };
 
-  aliases = if config.allowAliases then (import ./aliases.nix lib) else final: prev: {};
+  aliases = if config.allowAliases then (import ./aliases.nix lib) else final: prev: { };
 
-  extensible-self = lib.makeExtensible
-    (extends aliases
-      (extends overrides
-        (extends plugins initialPackages)
-      )
-    );
+  extensible-self = lib.makeExtensible (
+    extends aliases (extends overrides (extends plugins initialPackages))
+  );
 in
-  extensible-self
+extensible-self
diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
index c9d299687971..927346bad9f1 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix
@@ -1,6 +1,21 @@
 # generated by pkgs/applications/editors/vim/plugins/nvim-treesitter/update.py
 
-{ buildGrammar, fetchCrate, fetchFromBitbucket, fetchFromGitHub, fetchFromGitLab, fetchFromGitea, fetchFromGitiles, fetchFromRepoOrCz, fetchFromSourcehut, fetchHex, fetchPypi, fetchgit, fetchhg, fetchsvn }:
+{
+  buildGrammar,
+  fetchCrate,
+  fetchFromBitbucket,
+  fetchFromGitHub,
+  fetchFromGitLab,
+  fetchFromGitea,
+  fetchFromGitiles,
+  fetchFromRepoOrCz,
+  fetchFromSourcehut,
+  fetchHex,
+  fetchPypi,
+  fetchgit,
+  fetchhg,
+  fetchsvn,
+}:
 
 {
   ada = buildGrammar {
diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
index c1e80f20d198..ef1fd6363c71 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
@@ -1,4 +1,13 @@
-{ lib, callPackage, tree-sitter, neovim, neovimUtils, runCommand, vimPlugins, tree-sitter-grammars }:
+{
+  lib,
+  callPackage,
+  tree-sitter,
+  neovim,
+  neovimUtils,
+  runCommand,
+  vimPlugins,
+  tree-sitter-grammars,
+}:
 
 self: super:
 
@@ -15,18 +24,21 @@ let
   #   ocaml-interface
   #   tree-sitter-ocaml-interface
   #   tree-sitter-ocaml_interface
-  builtGrammars = generatedGrammars // lib.concatMapAttrs
-    (k: v:
+  builtGrammars =
+    generatedGrammars
+    // lib.concatMapAttrs (
+      k: v:
       let
         replaced = lib.replaceStrings [ "_" ] [ "-" ] k;
       in
       {
         "tree-sitter-${k}" = v;
-      } // lib.optionalAttrs (k != replaced) {
+      }
+      // lib.optionalAttrs (k != replaced) {
         ${replaced} = v;
         "tree-sitter-${replaced}" = v;
-      })
-    generatedDerivations;
+      }
+    ) generatedDerivations;
 
   allGrammars = lib.attrValues generatedDerivations;
 
@@ -35,9 +47,9 @@ let
   # or for all grammars:
   # pkgs.vimPlugins.nvim-treesitter.withAllGrammars
   withPlugins =
-    f: self.nvim-treesitter.overrideAttrs {
-      passthru.dependencies = map grammarToPlugin
-        (f (tree-sitter.builtGrammars // builtGrammars));
+    f:
+    self.nvim-treesitter.overrideAttrs {
+      passthru.dependencies = map grammarToPlugin (f (tree-sitter.builtGrammars // builtGrammars));
     };
 
   withAllGrammars = withPlugins (_: allGrammars);
@@ -49,7 +61,13 @@ in
   '';
 
   passthru = (super.nvim-treesitter.passthru or { }) // {
-    inherit builtGrammars allGrammars grammarToPlugin withPlugins withAllGrammars;
+    inherit
+      builtGrammars
+      allGrammars
+      grammarToPlugin
+      withPlugins
+      withAllGrammars
+      ;
 
     grammarPlugins = lib.mapAttrs (_: grammarToPlugin) generatedDerivations;
 
@@ -81,16 +99,11 @@ in
       tree-sitter-queries-are-present-for-custom-grammars =
         let
           pluginsToCheck =
-            builtins.map
-            (grammar: grammarToPlugin grammar)
-            # true is here because there is `recurseForDerivations = true`
-            (lib.remove true
-              (lib.attrValues tree-sitter-grammars)
-            );
+            builtins.map (grammar: grammarToPlugin grammar)
+              # true is here because there is `recurseForDerivations = true`
+              (lib.remove true (lib.attrValues tree-sitter-grammars));
         in
-        runCommand "nvim-treesitter-test-queries-are-present-for-custom-grammars"
-        { CI = true; }
-        ''
+        runCommand "nvim-treesitter-test-queries-are-present-for-custom-grammars" { CI = true; } ''
           function check_grammar {
             EXPECTED_FILES="$2/parser/$1.so `ls $2/queries/$1/*.scm`"
 
@@ -110,12 +123,7 @@ in
             done
           }
 
-          ${lib.concatLines
-            (lib.forEach
-              pluginsToCheck
-              (g: "check_grammar \"${g.grammarName}\" \"${g}\"")
-            )
-          }
+          ${lib.concatLines (lib.forEach pluginsToCheck (g: "check_grammar \"${g.grammarName}\" \"${g}\""))}
           touch $out
         '';
 
@@ -123,13 +131,9 @@ in
         let
           pluginsToCheck =
             # true is here because there is `recurseForDerivations = true`
-            (lib.remove true
-              (lib.attrValues vimPlugins.nvim-treesitter-parsers)
-            );
+            (lib.remove true (lib.attrValues vimPlugins.nvim-treesitter-parsers));
         in
-        runCommand "nvim-treesitter-test-no-queries-for-official-grammars"
-        { CI = true; }
-        ''
+        runCommand "nvim-treesitter-test-no-queries-for-official-grammars" { CI = true; } ''
           touch $out
 
           function check_grammar {
@@ -141,19 +145,17 @@ in
             fi
           }
 
-          ${lib.concatLines
-            (lib.forEach
-              pluginsToCheck
-              (g: "check_grammar \"${g.grammarName}\" \"${g}\"")
-            )
-          }
+          ${lib.concatLines (lib.forEach pluginsToCheck (g: "check_grammar \"${g.grammarName}\" \"${g}\""))}
         '';
     };
   };
 
-  meta = with lib; (super.nvim-treesitter.meta or { }) // {
-    license = licenses.asl20;
-    maintainers = with maintainers; [ figsoda ];
-  };
+  meta =
+    with lib;
+    (super.nvim-treesitter.meta or { })
+    // {
+      license = licenses.asl20;
+      maintainers = with maintainers; [ figsoda ];
+    };
   nvimRequireCheck = "nvim-treesitter";
 }
diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/update-shell.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/update-shell.nix
index 04d83d42c873..a81c4daa32f8 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/update-shell.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/update-shell.nix
@@ -1,4 +1,6 @@
-{ pkgs ? import ../../../../../.. { } }:
+{
+  pkgs ? import ../../../../../.. { },
+}:
 
 with pkgs;
 
@@ -11,7 +13,11 @@ let
 in
 
 mkShell {
-  packages = [ neovim nurl python3 ];
+  packages = [
+    neovim
+    nurl
+    python3
+  ];
 
   NVIM_TREESITTER = nvim-treesitter;
 }
diff --git a/pkgs/applications/editors/vim/plugins/updater.nix b/pkgs/applications/editors/vim/plugins/updater.nix
index 1a62f13a0408..41413a5b4c66 100644
--- a/pkgs/applications/editors/vim/plugins/updater.nix
+++ b/pkgs/applications/editors/vim/plugins/updater.nix
@@ -1,13 +1,14 @@
-{ buildPythonApplication
-, nix
-, makeWrapper
-, python3Packages
-, lib
-, nix-prefetch-git
-, nurl
-
-# optional
-, neovim-unwrapped
+{
+  buildPythonApplication,
+  nix,
+  makeWrapper,
+  python3Packages,
+  lib,
+  nix-prefetch-git,
+  nurl,
+
+  # optional
+  neovim-unwrapped,
 }:
 buildPythonApplication {
   pname = "vim-plugins-updater";
@@ -32,15 +33,20 @@ buildPythonApplication {
     cp ${./get-plugins.nix} $out/bin/get-plugins.nix
 
     # wrap python scripts
-    makeWrapperArgs+=( --prefix PATH : "${lib.makeBinPath [
-      nix nix-prefetch-git neovim-unwrapped nurl ]}" --prefix PYTHONPATH : "${./.}:${../../../../../maintainers/scripts/pluginupdate-py}" )
+    makeWrapperArgs+=( --prefix PATH : "${
+      lib.makeBinPath [
+        nix
+        nix-prefetch-git
+        neovim-unwrapped
+        nurl
+      ]
+    }" --prefix PYTHONPATH : "${./.}:${../../../../../maintainers/scripts/pluginupdate-py}" )
     wrapPythonPrograms
   '';
 
   shellHook = ''
     export PYTHONPATH=pkgs/applications/editors/vim/plugins:maintainers/scripts/pluginupdate-py:$PYTHONPATH
-    '';
+  '';
 
   meta.mainProgram = "vim-plugins-updater";
 }
-
diff --git a/pkgs/applications/editors/vim/plugins/vim-clap/default.nix b/pkgs/applications/editors/vim/plugins/vim-clap/default.nix
index 391370c54efd..6b6df43b3d59 100644
--- a/pkgs/applications/editors/vim/plugins/vim-clap/default.nix
+++ b/pkgs/applications/editors/vim/plugins/vim-clap/default.nix
@@ -1,13 +1,14 @@
-{ lib
-, rustPlatform
-, fetchFromGitHub
-, pkg-config
-, libgit2
-, zlib
-, stdenv
-, darwin
-, vimUtils
-, nix-update-script
+{
+  lib,
+  rustPlatform,
+  fetchFromGitHub,
+  pkg-config,
+  libgit2,
+  zlib,
+  stdenv,
+  darwin,
+  vimUtils,
+  nix-update-script,
 }:
 
 let
@@ -46,14 +47,16 @@ let
       pkg-config
     ];
 
-    buildInputs = [
-      libgit2
-      zlib
-    ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      darwin.apple_sdk.frameworks.AppKit
-      darwin.apple_sdk.frameworks.CoreServices
-      darwin.apple_sdk.frameworks.SystemConfiguration
-    ];
+    buildInputs =
+      [
+        libgit2
+        zlib
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        darwin.apple_sdk.frameworks.AppKit
+        darwin.apple_sdk.frameworks.CoreServices
+        darwin.apple_sdk.frameworks.SystemConfiguration
+      ];
   };
 in
 
diff --git a/pkgs/applications/editors/vim/plugins/vim-utils.nix b/pkgs/applications/editors/vim/plugins/vim-utils.nix
index d5536ee3b63a..d201ed239205 100644
--- a/pkgs/applications/editors/vim/plugins/vim-utils.nix
+++ b/pkgs/applications/editors/vim/plugins/vim-utils.nix
@@ -1,218 +1,238 @@
 # tests available at pkgs/test/vim
-{ lib, stdenv, vim, vimPlugins, buildEnv, writeText
-, runCommand, makeWrapper
-, python3
-, callPackage, makeSetupHook
-, linkFarm
+{
+  lib,
+  stdenv,
+  vim,
+  vimPlugins,
+  buildEnv,
+  writeText,
+  runCommand,
+  makeWrapper,
+  python3,
+  callPackage,
+  makeSetupHook,
+  linkFarm,
 }:
 
 /*
+  USAGE EXAMPLE
+  =============
 
-USAGE EXAMPLE
-=============
+  Install Vim like this eg using nixos option environment.systemPackages which will provide
+  vim-with-plugins in PATH:
 
-Install Vim like this eg using nixos option environment.systemPackages which will provide
-vim-with-plugins in PATH:
+    vim-full.customize {
+      name = "vim-with-plugins"; # optional
 
-  vim-full.customize {
-    name = "vim-with-plugins"; # optional
-
-    # add custom .vimrc lines like this:
-    vimrcConfig.customRC = ''
-      set hidden
-    '';
+      # add custom .vimrc lines like this:
+      vimrcConfig.customRC = ''
+        set hidden
+      '';
 
-    # store your plugins in Vim packages
-    vimrcConfig.packages.myVimPackage = with pkgs.vimPlugins; {
-      # loaded on launch
-      start = [ youcompleteme fugitive ];
-      # manually loadable by calling `:packadd $plugin-name`
-      opt = [ phpCompletion elm-vim ];
-      # To automatically load a plugin when opening a filetype, add vimrc lines like:
-      # autocmd FileType php :packadd phpCompletion
+      # store your plugins in Vim packages
+      vimrcConfig.packages.myVimPackage = with pkgs.vimPlugins; {
+        # loaded on launch
+        start = [ youcompleteme fugitive ];
+        # manually loadable by calling `:packadd $plugin-name`
+        opt = [ phpCompletion elm-vim ];
+        # To automatically load a plugin when opening a filetype, add vimrc lines like:
+        # autocmd FileType php :packadd phpCompletion
+      };
     };
-  };
-
-WHAT IS A VIM PLUGIN?
-=====================
-Typical plugin files:
-
-  plugin/P1.vim
-  autoload/P1.vim
-  ftplugin/xyz.vim
-  doc/plugin-documentation.txt (traditional documentation)
-  README(.md) (nowadays thanks to github)
-
-
-Vim offers the :h rtp setting which works for most plugins. Thus adding
-this to your .vimrc should make most plugins work:
-
-  set rtp+=~/.nix-profile/share/vim-plugins/youcompleteme
-  " or for p in ["youcompleteme"] | exec 'set rtp+=~/.nix-profile/share/vim-plugins/'.p | endfor
-
-Learn about about plugin Vim plugin mm managers at
-http://vim-wiki.mawercer.de/wiki/topic/vim%20plugin%20managment.html.
-
-The documentation can be accessed by Vim's :help command if it was tagged.
-See vimHelpTags sample code below.
-
-CONTRIBUTING AND CUSTOMIZING
-============================
-The example file pkgs/applications/editors/vim/plugins/default.nix provides
-both:
-* manually mantained plugins
-* plugins created by VAM's nix#ExportPluginsForNix implementation
-
-I highly recommend to lookup vim plugin attribute names at the [vim-pi] project
- which is a database containing all plugins from
-vim.org and quite a lot of found at github and similar sources. vim-pi's documented purpose
-is to associate vim.org script ids to human readable names so that dependencies
-can be describe easily.
 
-How to find a name?
-  * http://vam.mawercer.de/ or VAM's
-  * grep vim-pi
-  * use VAM's completion or :AddonsInfo command
-
-It might happen than a plugin is not known by vim-pi yet. We encourage you to
-contribute to vim-pi so that plugins can be updated automatically.
-
-
-CREATING DERIVATIONS AUTOMATICALLY BY PLUGIN NAME
-==================================================
-Most convenient is to use a ~/.vim-scripts file putting a plugin name into each line
-as documented by [VAM]'s README.md
-It is the same format you pass to vimrcConfig.vam.pluginDictionaries from the
-usage example above.
-
-Then create a temp vim file and insert:
-
-  let opts = {}
-  let opts.path_to_nixpkgs = '/etc/nixos/nixpkgs'
-  let opts.cache_file = '/tmp/export-vim-plugin-for-nix-cache-file'
-  let opts.plugin_dictionaries = map(readfile("vim-plugins"), 'eval(v:val)')
-  " add more files
-  " let opts.plugin_dictionaries += map(.. other file )
-  call nix#ExportPluginsForNix(opts)
-
-Then ":source %" it.
-
-nix#ExportPluginsForNix is provided by ./vim2nix
-
-A buffer will open containing the plugin derivation lines as well list
-fitting the vimrcConfig.vam.pluginDictionaries option.
-
-Thus the most simple usage would be:
-
-  vim_with_plugins =
-    let vim = vim-full;
-        inherit (vimUtil.override {inherit vim}) rtpPath addRtp buildVimPlugin vimHelpTags;
-        vimPlugins = [
-          # the derivation list from the buffer created by nix#ExportPluginsForNix
-          # don't set which will default to pkgs.vimPlugins
+  WHAT IS A VIM PLUGIN?
+  =====================
+  Typical plugin files:
+
+    plugin/P1.vim
+    autoload/P1.vim
+    ftplugin/xyz.vim
+    doc/plugin-documentation.txt (traditional documentation)
+    README(.md) (nowadays thanks to github)
+
+  Vim offers the :h rtp setting which works for most plugins. Thus adding
+  this to your .vimrc should make most plugins work:
+
+    set rtp+=~/.nix-profile/share/vim-plugins/youcompleteme
+    " or for p in ["youcompleteme"] | exec 'set rtp+=~/.nix-profile/share/vim-plugins/'.p | endfor
+
+  Learn about about plugin Vim plugin mm managers at
+  http://vim-wiki.mawercer.de/wiki/topic/vim%20plugin%20managment.html.
+
+  The documentation can be accessed by Vim's :help command if it was tagged.
+  See vimHelpTags sample code below.
+
+  CONTRIBUTING AND CUSTOMIZING
+  ============================
+  The example file pkgs/applications/editors/vim/plugins/default.nix provides
+  both:
+  * manually mantained plugins
+  * plugins created by VAM's nix#ExportPluginsForNix implementation
+
+  I highly recommend to lookup vim plugin attribute names at the [vim-pi] project
+   which is a database containing all plugins from
+  vim.org and quite a lot of found at github and similar sources. vim-pi's documented purpose
+  is to associate vim.org script ids to human readable names so that dependencies
+  can be describe easily.
+
+  How to find a name?
+    * http://vam.mawercer.de/ or VAM's
+    * grep vim-pi
+    * use VAM's completion or :AddonsInfo command
+
+  It might happen than a plugin is not known by vim-pi yet. We encourage you to
+  contribute to vim-pi so that plugins can be updated automatically.
+
+  CREATING DERIVATIONS AUTOMATICALLY BY PLUGIN NAME
+  ==================================================
+  Most convenient is to use a ~/.vim-scripts file putting a plugin name into each line
+  as documented by [VAM]'s README.md
+  It is the same format you pass to vimrcConfig.vam.pluginDictionaries from the
+  usage example above.
+
+  Then create a temp vim file and insert:
+
+    let opts = {}
+    let opts.path_to_nixpkgs = '/etc/nixos/nixpkgs'
+    let opts.cache_file = '/tmp/export-vim-plugin-for-nix-cache-file'
+    let opts.plugin_dictionaries = map(readfile("vim-plugins"), 'eval(v:val)')
+    " add more files
+    " let opts.plugin_dictionaries += map(.. other file )
+    call nix#ExportPluginsForNix(opts)
+
+  Then ":source %" it.
+
+  nix#ExportPluginsForNix is provided by ./vim2nix
+
+  A buffer will open containing the plugin derivation lines as well list
+  fitting the vimrcConfig.vam.pluginDictionaries option.
+
+  Thus the most simple usage would be:
+
+    vim_with_plugins =
+      let vim = vim-full;
+          inherit (vimUtil.override {inherit vim}) rtpPath addRtp buildVimPlugin vimHelpTags;
+          vimPlugins = [
+            # the derivation list from the buffer created by nix#ExportPluginsForNix
+            # don't set which will default to pkgs.vimPlugins
+          ];
+      in vim.customize {
+        name = "vim-with-plugins";
+
+        vimrcConfig.customRC = '' .. '';
+
+        vimrcConfig.vam.knownPlugins = vimPlugins;
+        vimrcConfig.vam.pluginDictionaries = [
+            # the plugin list form ~/.vim-scripts turned into nix format added to
+            # the buffer created by the nix#ExportPluginsForNix
         ];
-    in vim.customize {
-      name = "vim-with-plugins";
+      }
 
-      vimrcConfig.customRC = '' .. '';
+  vim_with_plugins can be installed like any other application within Nix.
 
-      vimrcConfig.vam.knownPlugins = vimPlugins;
-      vimrcConfig.vam.pluginDictionaries = [
-          # the plugin list form ~/.vim-scripts turned into nix format added to
-          # the buffer created by the nix#ExportPluginsForNix
-      ];
-    }
-
-vim_with_plugins can be installed like any other application within Nix.
-
-[VAM]    https://github.com/MarcWeber/vim-addon-manager
-[vim-pi] https://bitbucket.org/vimcommunity/vim-pi
+  [VAM]    https://github.com/MarcWeber/vim-addon-manager
+  [vim-pi] https://bitbucket.org/vimcommunity/vim-pi
 */
 
-
 let
   inherit lib;
 
   # make sure a plugin is a derivation and its dependencies are derivations. If
   # plugin already is a derivation, this is a no-op. If it is a string, it is
   # looked up in knownPlugins.
-  pluginToDrv = knownPlugins: plugin:
-  let
-    drv =
-      if builtins.isString plugin then
-        # make sure `pname` is set to that we are able to convert the derivation
-        # back to a string.
-        ( knownPlugins.${plugin} // { pname = plugin; })
-      else
-        plugin;
-  in
+  pluginToDrv =
+    knownPlugins: plugin:
+    let
+      drv =
+        if builtins.isString plugin then
+          # make sure `pname` is set to that we are able to convert the derivation
+          # back to a string.
+          (knownPlugins.${plugin} // { pname = plugin; })
+        else
+          plugin;
+    in
     # make sure all the dependencies of the plugin are also derivations
-    drv // { dependencies = map (pluginToDrv knownPlugins) (drv.dependencies or []); };
+    drv // { dependencies = map (pluginToDrv knownPlugins) (drv.dependencies or [ ]); };
 
   # transitive closure of plugin dependencies (plugin needs to be a derivation)
-  transitiveClosure = plugin:
-    [ plugin ] ++ (
-      lib.unique (builtins.concatLists (map transitiveClosure plugin.dependencies or []))
-    );
+  transitiveClosure =
+    plugin:
+    [ plugin ]
+    ++ (lib.unique (builtins.concatLists (map transitiveClosure plugin.dependencies or [ ])));
 
   findDependenciesRecursively = plugins: lib.concatMap transitiveClosure plugins;
 
-  vamDictToNames = x:
-      if builtins.isString x then [x]
-      else (lib.optional (x ? name) x.name)
-            ++ (x.names or []);
+  vamDictToNames =
+    x: if builtins.isString x then [ x ] else (lib.optional (x ? name) x.name) ++ (x.names or [ ]);
 
   rtpPath = ".";
 
-  vimFarm = prefix: name: drvs:
-    let mkEntryFromDrv = drv: { name = "${prefix}/${lib.getName drv}"; path = drv; };
-    in linkFarm name (map mkEntryFromDrv drvs);
+  vimFarm =
+    prefix: name: drvs:
+    let
+      mkEntryFromDrv = drv: {
+        name = "${prefix}/${lib.getName drv}";
+        path = drv;
+      };
+    in
+    linkFarm name (map mkEntryFromDrv drvs);
 
-  /* Generates a packpath folder as expected by vim
-       Example:
-       packDir (myVimPackage.{ start = [ vimPlugins.vim-fugitive ]; opt = [] })
-       => "/nix/store/xxxxx-pack-dir"
+  /*
+    Generates a packpath folder as expected by vim
+      Example:
+      packDir (myVimPackage.{ start = [ vimPlugins.vim-fugitive ]; opt = [] })
+      => "/nix/store/xxxxx-pack-dir"
   */
-  packDir = packages:
-  let
-    packageLinks = packageName: {start ? [], opt ? []}:
+  packDir =
+    packages:
     let
-      # `nativeImpl` expects packages to be derivations, not strings (as
-      # opposed to older implementations that have to maintain backwards
-      # compatibility). Therefore we don't need to deal with "knownPlugins"
-      # and can simply pass `null`.
-      depsOfOptionalPlugins = lib.subtractLists opt (findDependenciesRecursively opt);
-      startWithDeps = findDependenciesRecursively start;
-      allPlugins = lib.unique (startWithDeps ++ depsOfOptionalPlugins);
-      allPython3Dependencies = ps:
-        lib.flatten (builtins.map (plugin: (plugin.python3Dependencies or (_: [])) ps) allPlugins);
-      python3Env = python3.withPackages allPython3Dependencies;
-
-      packdirStart = vimFarm "pack/${packageName}/start" "packdir-start" allPlugins;
-      packdirOpt = vimFarm "pack/${packageName}/opt" "packdir-opt" opt;
-      # Assemble all python3 dependencies into a single `site-packages` to avoid doing recursive dependency collection
-      # for each plugin.
-      # This directory is only for python import search path, and will not slow down the startup time.
-      # see :help python3-directory for more details
-      python3link = runCommand "vim-python3-deps" {} ''
-        mkdir -p $out/pack/${packageName}/start/__python3_dependencies
-        ln -s ${python3Env}/${python3Env.sitePackages} $out/pack/${packageName}/start/__python3_dependencies/python3
-      '';
+      packageLinks =
+        packageName:
+        {
+          start ? [ ],
+          opt ? [ ],
+        }:
+        let
+          # `nativeImpl` expects packages to be derivations, not strings (as
+          # opposed to older implementations that have to maintain backwards
+          # compatibility). Therefore we don't need to deal with "knownPlugins"
+          # and can simply pass `null`.
+          depsOfOptionalPlugins = lib.subtractLists opt (findDependenciesRecursively opt);
+          startWithDeps = findDependenciesRecursively start;
+          allPlugins = lib.unique (startWithDeps ++ depsOfOptionalPlugins);
+          allPython3Dependencies =
+            ps: lib.flatten (builtins.map (plugin: (plugin.python3Dependencies or (_: [ ])) ps) allPlugins);
+          python3Env = python3.withPackages allPython3Dependencies;
+
+          packdirStart = vimFarm "pack/${packageName}/start" "packdir-start" allPlugins;
+          packdirOpt = vimFarm "pack/${packageName}/opt" "packdir-opt" opt;
+          # Assemble all python3 dependencies into a single `site-packages` to avoid doing recursive dependency collection
+          # for each plugin.
+          # This directory is only for python import search path, and will not slow down the startup time.
+          # see :help python3-directory for more details
+          python3link = runCommand "vim-python3-deps" { } ''
+            mkdir -p $out/pack/${packageName}/start/__python3_dependencies
+            ln -s ${python3Env}/${python3Env.sitePackages} $out/pack/${packageName}/start/__python3_dependencies/python3
+          '';
+        in
+        [
+          packdirStart
+          packdirOpt
+        ]
+        ++ lib.optional (allPython3Dependencies python3.pkgs != [ ]) python3link;
     in
-      [ packdirStart packdirOpt ] ++ lib.optional (allPython3Dependencies python3.pkgs != []) python3link;
-  in
     buildEnv {
       name = "vim-pack-dir";
       paths = (lib.flatten (lib.mapAttrsToList packageLinks packages));
     };
 
-  nativeImpl = packages:
-  ''
+  nativeImpl = packages: ''
     set packpath^=${packDir packages}
     set runtimepath^=${packDir packages}
   '';
 
-  /* Generates a vimrc string
+  /*
+    Generates a vimrc string
 
     packages is an attrset with {name: { start = [ vim derivations ]; opt = [ vim derivations ]; }
     Example:
@@ -223,58 +243,67 @@ let
         customRC = ''let mapleader = " "'';
 
       };
-   */
-  vimrcContent = {
-    packages ? null,
-    vam ? null, # deprecated
-    pathogen ? null, # deprecated
-    plug ? null,
-    beforePlugins ? ''
-      " configuration generated by NIX
-      set nocompatible
-    '',
-    customRC ? null
-  }:
+  */
+  vimrcContent =
+    {
+      packages ? null,
+      vam ? null, # deprecated
+      pathogen ? null, # deprecated
+      plug ? null,
+      beforePlugins ? ''
+        " configuration generated by NIX
+        set nocompatible
+      '',
+      customRC ? null,
+    }:
 
     let
-      /* vim-plug is an extremely popular vim plugin manager.
-      */
+      # vim-plug is an extremely popular vim plugin manager.
       plugImpl =
-      ''
-        source ${vimPlugins.vim-plug}/plug.vim
-        silent! call plug#begin('/dev/null')
+        ''
+          source ${vimPlugins.vim-plug}/plug.vim
+          silent! call plug#begin('/dev/null')
 
-        '' + (lib.concatMapStringsSep "\n" (pkg: "Plug '${pkg}'") plug.plugins) + ''
+        ''
+        + (lib.concatMapStringsSep "\n" (pkg: "Plug '${pkg}'") plug.plugins)
+        + ''
 
-        call plug#end()
-      '';
+          call plug#end()
+        '';
 
-     # vim-addon-manager = VAM (deprecated)
+      # vim-addon-manager = VAM (deprecated)
       vamImpl =
-      let
-        knownPlugins = vam.knownPlugins or vimPlugins;
-
-        # plugins specified by the user
-        specifiedPlugins = map (pluginToDrv knownPlugins) (lib.concatMap vamDictToNames vam.pluginDictionaries);
-        # plugins with dependencies
-        plugins = findDependenciesRecursively specifiedPlugins;
-        vamPackages.vam =  {
-          start = plugins;
-        };
-      in
+        let
+          knownPlugins = vam.knownPlugins or vimPlugins;
+
+          # plugins specified by the user
+          specifiedPlugins = map (pluginToDrv knownPlugins) (
+            lib.concatMap vamDictToNames vam.pluginDictionaries
+          );
+          # plugins with dependencies
+          plugins = findDependenciesRecursively specifiedPlugins;
+          vamPackages.vam = {
+            start = plugins;
+          };
+        in
         nativeImpl vamPackages;
 
-      entries = [
-        beforePlugins
-      ]
-      ++ lib.optional (vam != null) (lib.warn "'vam' attribute is deprecated. Use 'packages' instead in your vim configuration" vamImpl)
-      ++ lib.optional (packages != null && packages != []) (nativeImpl packages)
-      ++ lib.optional (pathogen != null) (throw "pathogen is now unsupported, replace `pathogen = {}` with `packages.home = { start = []; }`")
-      ++ lib.optional (plug != null) plugImpl
-      ++ [ customRC ];
+      entries =
+        [
+          beforePlugins
+        ]
+        ++ lib.optional (vam != null) (
+          lib.warn "'vam' attribute is deprecated. Use 'packages' instead in your vim configuration" vamImpl
+        )
+        ++ lib.optional (packages != null && packages != [ ]) (nativeImpl packages)
+        ++ lib.optional (pathogen != null) (
+          throw "pathogen is now unsupported, replace `pathogen = {}` with `packages.home = { start = []; }`"
+        )
+        ++ lib.optional (plug != null) plugImpl
+        ++ [ customRC ];
 
     in
-      lib.concatStringsSep "\n" (lib.filter (x: x != null && x != "") entries);
+    lib.concatStringsSep "\n" (lib.filter (x: x != null && x != "") entries);
 
   vimrcFile = settings: writeText "vimrc" (vimrcContent settings);
 
@@ -285,82 +314,109 @@ rec {
   inherit vimrcContent;
   inherit packDir;
 
-  makeCustomizable = let
-    mkVimrcFile = vimrcFile; # avoid conflict with argument name
-  in vim: vim // {
-    # Returns a customized vim that uses the specified vimrc configuration.
-    customize =
-      { # The name of the derivation.
-        name ? "vim"
-      , # A shell word used to specify the names of the customized executables.
-        # The shell variable $exe can be used to refer to the wrapped executable's name.
-        # Examples: "my-$exe", "$exe-with-plugins", "\${exe/vim/v1m}"
-        executableName ?
-          if lib.hasInfix "vim" name then
-            lib.replaceStrings [ "vim" ] [ "$exe" ] name
-          else
-            "\${exe/vim/${lib.escapeShellArg name}}"
-      , # A custom vimrc configuration, treated as an argument to vimrcContent (see the documentation in this file).
-        vimrcConfig ? null
-      , # A custom vimrc file.
-        vimrcFile ? null
-      , # A custom gvimrc file.
-        gvimrcFile ? null
-      , # If set to true, return the *vim wrappers only.
-        # If set to false, overlay the wrappers on top of the original vim derivation.
-        # This ensures that things like man pages and .desktop files are available.
-        standalone ? name != "vim" && wrapManual != true
-
-      , # deprecated arguments (TODO: remove eventually)
-        wrapManual ? null, wrapGui ? null, vimExecutableName ? null, gvimExecutableName ? null,
-      }:
-      lib.warnIf (wrapManual != null) ''
-        vim.customize: wrapManual is deprecated: the manual is now included by default if `name == "vim"`.
-        ${if wrapManual == true && name != "vim" then "Set `standalone = false` to include the manual."
-        else lib.optionalString (wrapManual == false && name == "vim") "Set `standalone = true` to get the *vim wrappers only."
-        }''
-      lib.warnIf (wrapGui != null)
-        "vim.customize: wrapGui is deprecated: gvim is now automatically included if present"
-      lib.throwIfNot (vimExecutableName == null && gvimExecutableName == null)
-        "vim.customize: (g)vimExecutableName is deprecated: use executableName instead (see source code for examples)"
-      (let
-        vimrc =
-          if vimrcFile != null then vimrcFile
-          else if vimrcConfig != null then mkVimrcFile vimrcConfig
-          else throw "at least one of vimrcConfig and vimrcFile must be specified";
-        bin = runCommand "${name}-bin" { nativeBuildInputs = [ makeWrapper ]; } ''
-          vimrc=${lib.escapeShellArg vimrc}
-          gvimrc=${lib.optionalString (gvimrcFile != null) (lib.escapeShellArg gvimrcFile)}
-
-          mkdir -p "$out/bin"
-          for exe in ${
-            if standalone then "{,g,r,rg,e}vim {,g}vimdiff vi"
-            else "{,g,r,rg,e}{vim,view} {,g}vimdiff ex vi"
-          }; do
-            if [[ -e ${vim}/bin/$exe ]]; then
-              dest="$out/bin/${executableName}"
-              if [[ -e $dest ]]; then
-                echo "ambiguous executableName: ''${dest##*/} already exists"
-                continue
-              fi
-              makeWrapper ${vim}/bin/"$exe" "$dest" \
-                --add-flags "-u ''${vimrc@Q} ''${gvimrc:+-U ''${gvimrc@Q}}"
-            fi
-          done
-        '';
-      in if standalone then bin else
-        buildEnv {
-          inherit name;
-          paths = [ (lib.lowPrio vim) bin ];
-        });
-
-    override = f: makeCustomizable (vim.override f);
-    overrideAttrs = f: makeCustomizable (vim.overrideAttrs f);
-  };
+  makeCustomizable =
+    let
+      mkVimrcFile = vimrcFile; # avoid conflict with argument name
+    in
+    vim:
+    vim
+    // {
+      # Returns a customized vim that uses the specified vimrc configuration.
+      customize =
+        {
+          # The name of the derivation.
+          name ? "vim",
+          # A shell word used to specify the names of the customized executables.
+          # The shell variable $exe can be used to refer to the wrapped executable's name.
+          # Examples: "my-$exe", "$exe-with-plugins", "\${exe/vim/v1m}"
+          executableName ?
+            if lib.hasInfix "vim" name then
+              lib.replaceStrings [ "vim" ] [ "$exe" ] name
+            else
+              "\${exe/vim/${lib.escapeShellArg name}}",
+          # A custom vimrc configuration, treated as an argument to vimrcContent (see the documentation in this file).
+          vimrcConfig ? null,
+          # A custom vimrc file.
+          vimrcFile ? null,
+          # A custom gvimrc file.
+          gvimrcFile ? null,
+          # If set to true, return the *vim wrappers only.
+          # If set to false, overlay the wrappers on top of the original vim derivation.
+          # This ensures that things like man pages and .desktop files are available.
+          standalone ? name != "vim" && wrapManual != true,
+
+          # deprecated arguments (TODO: remove eventually)
+          wrapManual ? null,
+          wrapGui ? null,
+          vimExecutableName ? null,
+          gvimExecutableName ? null,
+        }:
+        lib.warnIf (wrapManual != null)
+          ''
+            vim.customize: wrapManual is deprecated: the manual is now included by default if `name == "vim"`.
+            ${
+              if wrapManual == true && name != "vim" then
+                "Set `standalone = false` to include the manual."
+              else
+                lib.optionalString (
+                  wrapManual == false && name == "vim"
+                ) "Set `standalone = true` to get the *vim wrappers only."
+            }''
+          lib.warnIf
+          (wrapGui != null)
+          "vim.customize: wrapGui is deprecated: gvim is now automatically included if present"
+          lib.throwIfNot
+          (vimExecutableName == null && gvimExecutableName == null)
+          "vim.customize: (g)vimExecutableName is deprecated: use executableName instead (see source code for examples)"
+          (
+            let
+              vimrc =
+                if vimrcFile != null then
+                  vimrcFile
+                else if vimrcConfig != null then
+                  mkVimrcFile vimrcConfig
+                else
+                  throw "at least one of vimrcConfig and vimrcFile must be specified";
+              bin = runCommand "${name}-bin" { nativeBuildInputs = [ makeWrapper ]; } ''
+                vimrc=${lib.escapeShellArg vimrc}
+                gvimrc=${lib.optionalString (gvimrcFile != null) (lib.escapeShellArg gvimrcFile)}
+
+                mkdir -p "$out/bin"
+                for exe in ${
+                  if standalone then "{,g,r,rg,e}vim {,g}vimdiff vi" else "{,g,r,rg,e}{vim,view} {,g}vimdiff ex vi"
+                }; do
+                  if [[ -e ${vim}/bin/$exe ]]; then
+                    dest="$out/bin/${executableName}"
+                    if [[ -e $dest ]]; then
+                      echo "ambiguous executableName: ''${dest##*/} already exists"
+                      continue
+                    fi
+                    makeWrapper ${vim}/bin/"$exe" "$dest" \
+                      --add-flags "-u ''${vimrc@Q} ''${gvimrc:+-U ''${gvimrc@Q}}"
+                  fi
+                done
+              '';
+            in
+            if standalone then
+              bin
+            else
+              buildEnv {
+                inherit name;
+                paths = [
+                  (lib.lowPrio vim)
+                  bin
+                ];
+              }
+          );
+
+      override = f: makeCustomizable (vim.override f);
+      overrideAttrs = f: makeCustomizable (vim.overrideAttrs f);
+    };
 
   vimWithRC = throw "vimWithRC was removed, please use vim.customize instead";
 
-  vimGenDocHook = callPackage ({ vim }:
+  vimGenDocHook = callPackage (
+    { vim }:
     makeSetupHook {
       name = "vim-gen-doc-hook";
       propagatedBuildInputs = [ vim ];
@@ -368,9 +424,11 @@ rec {
         vimBinary = "${vim}/bin/vim";
         inherit rtpPath;
       };
-    } ./vim-gen-doc-hook.sh) {};
+    } ./vim-gen-doc-hook.sh
+  ) { };
 
-  vimCommandCheckHook = callPackage ({ neovim-unwrapped }:
+  vimCommandCheckHook = callPackage (
+    { neovim-unwrapped }:
     makeSetupHook {
       name = "vim-command-check-hook";
       propagatedBuildInputs = [ neovim-unwrapped ];
@@ -378,9 +436,11 @@ rec {
         vimBinary = "${neovim-unwrapped}/bin/nvim";
         inherit rtpPath;
       };
-    } ./vim-command-check-hook.sh) {};
+    } ./vim-command-check-hook.sh
+  ) { };
 
-  neovimRequireCheckHook = callPackage ({ neovim-unwrapped }:
+  neovimRequireCheckHook = callPackage (
+    { neovim-unwrapped }:
     makeSetupHook {
       name = "neovim-require-check-hook";
       propagatedBuildInputs = [ neovim-unwrapped ];
@@ -388,45 +448,65 @@ rec {
         nvimBinary = "${neovim-unwrapped}/bin/nvim";
         inherit rtpPath;
       };
-    } ./neovim-require-check-hook.sh) {};
-
-  inherit (import ./build-vim-plugin.nix {
-    inherit lib stdenv rtpPath toVimPlugin;
-  }) buildVimPlugin;
+    } ./neovim-require-check-hook.sh
+  ) { };
+
+  inherit
+    (import ./build-vim-plugin.nix {
+      inherit
+        lib
+        stdenv
+        rtpPath
+        toVimPlugin
+        ;
+    })
+    buildVimPlugin
+    ;
 
   buildVimPluginFrom2Nix = lib.warn "buildVimPluginFrom2Nix is deprecated: use buildVimPlugin instead" buildVimPlugin;
 
   # used to figure out which python dependencies etc. neovim needs
-  requiredPlugins = {
-    packages ? {},
-    plug ? null, ...
-  }:
+  requiredPlugins =
+    {
+      packages ? { },
+      plug ? null,
+      ...
+    }:
     let
       nativePluginsConfigs = lib.attrsets.attrValues packages;
       nonNativePlugins = (lib.optionals (plug != null) plug.plugins);
       nativePlugins = lib.concatMap (requiredPluginsForPackage) nativePluginsConfigs;
     in
-      nativePlugins ++ nonNativePlugins;
-
+    nativePlugins ++ nonNativePlugins;
 
   # figures out which python dependencies etc. is needed for one vim package
-  requiredPluginsForPackage = { start ? [], opt ? []}:
+  requiredPluginsForPackage =
+    {
+      start ? [ ],
+      opt ? [ ],
+    }:
     start ++ opt;
 
-  toVimPlugin = drv:
-    drv.overrideAttrs(oldAttrs: {
+  toVimPlugin =
+    drv:
+    drv.overrideAttrs (oldAttrs: {
       name = "vimplugin-${oldAttrs.name}";
       # dont move the "doc" folder since vim expects it
-      forceShare = [ "man" "info" ];
-
-      nativeBuildInputs = oldAttrs.nativeBuildInputs or []
-      ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
-        vimCommandCheckHook vimGenDocHook
-        # many neovim plugins keep using buildVimPlugin
-        neovimRequireCheckHook
+      forceShare = [
+        "man"
+        "info"
       ];
 
-      passthru = (oldAttrs.passthru or {}) // {
+      nativeBuildInputs =
+        oldAttrs.nativeBuildInputs or [ ]
+        ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
+          vimCommandCheckHook
+          vimGenDocHook
+          # many neovim plugins keep using buildVimPlugin
+          neovimRequireCheckHook
+        ];
+
+      passthru = (oldAttrs.passthru or { }) // {
         vimPlugin = true;
       };
     });
diff --git a/pkgs/applications/editors/vim/vimacs.nix b/pkgs/applications/editors/vim/vimacs.nix
index e54ac39b2ae4..09f092be322d 100644
--- a/pkgs/applications/editors/vim/vimacs.nix
+++ b/pkgs/applications/editors/vim/vimacs.nix
@@ -1,13 +1,23 @@
-{ lib, stdenv, config, vim-full, macvim, vimPlugins
-, useMacvim ? stdenv.hostPlatform.isDarwin && (config.vimacs.macvim or true)
-, vimacsExtraArgs ? "" }:
+{
+  lib,
+  stdenv,
+  config,
+  vim-full,
+  macvim,
+  vimPlugins,
+  useMacvim ? stdenv.hostPlatform.isDarwin && (config.vimacs.macvim or true),
+  vimacsExtraArgs ? "",
+}:
 
 stdenv.mkDerivation rec {
   pname = "vimacs";
   version = lib.getVersion vimPackage;
   vimPackage = if useMacvim then macvim else vim-full;
 
-  buildInputs = [ vimPackage vimPlugins.vimacs ];
+  buildInputs = [
+    vimPackage
+    vimPlugins.vimacs
+  ];
 
   buildCommand = ''
     mkdir -p "$out"/bin
diff --git a/pkgs/test/vim/default.nix b/pkgs/test/vim/default.nix
index 5a3bf376fb88..eb76745d038e 100644
--- a/pkgs/test/vim/default.nix
+++ b/pkgs/test/vim/default.nix
@@ -1,12 +1,20 @@
-{ vimUtils, vim-full, vimPlugins, pkgs }:
+{
+  vimUtils,
+  vim-full,
+  vimPlugins,
+  pkgs,
+}:
 let
   inherit (vimUtils) buildVimPlugin;
 
   packages.myVimPackage.start = with vimPlugins; [ vim-nix ];
 
 in
-  pkgs.recurseIntoAttrs (rec {
-  vim_empty_config = vimUtils.vimrcFile { beforePlugins = ""; customRC = ""; };
+pkgs.recurseIntoAttrs (rec {
+  vim_empty_config = vimUtils.vimrcFile {
+    beforePlugins = "";
+    customRC = "";
+  };
 
   ### vim tests
   ##################
