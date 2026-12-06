From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] neovim: migrate to by-name, update top-level paths to by-name
Date: Sun, 06 Dec 2026 17:21:40 +0000
Message-ID: <598375.patch.36427361a17d@nixpkgs.nixlore.dev>
In-Reply-To: <598375@nixpkgs.nixlore.dev>
References: <598375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598375/commits/36427361a17d859d088f6eb19a1dc4c0ab5e42b4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS                                     |   2 +-
 .../editors/neovim/build-neovim-plugin.nix    |  57 --
 .../editors/neovim/plugin-submodule.nix       | 165 -----
 .../editors/neovim/ruby_provider/Gemfile      |   4 -
 .../editors/neovim/ruby_provider/Gemfile.lock |  19 -
 .../editors/neovim/ruby_provider/gemset.nix   |  46 --
 .../editors/neovim/tests/default.nix          | 582 ------------------
 .../editors/neovim/tests/init-override.vim    |   1 -
 .../neovim/tests/init-single-lines.vim        |   3 -
 .../neovim/to-nvim-treesitter-grammar.sh      |  40 --
 pkgs/applications/editors/neovim/utils.nix    | 382 ------------
 pkgs/applications/editors/neovim/wrapper.nix  | 487 ---------------
 .../by-name/ne/neovim/build-neovim-plugin.nix |  59 ++
 pkgs/by-name/ne/neovim/package.nix            |   6 +
 pkgs/by-name/ne/neovim/plugin-submodule.nix   | 165 +++++
 pkgs/by-name/ne/neovim/ruby_provider/Gemfile  |   4 +
 .../ne/neovim/ruby_provider/Gemfile.lock      |  19 +
 .../ne/neovim/ruby_provider/gemset.nix        |  46 ++
 pkgs/by-name/ne/neovim/tests/default.nix      | 582 ++++++++++++++++++
 .../by-name/ne/neovim/tests/init-override.vim |   1 +
 .../ne/neovim/tests/init-single-lines.vim     |   3 +
 .../ne/neovim/to-nvim-treesitter-grammar.sh   |  40 ++
 pkgs/by-name/ne/neovim/utils.nix              | 384 ++++++++++++
 pkgs/by-name/ne/neovim/wrapper.nix            | 487 +++++++++++++++
 pkgs/top-level/all-packages.nix               |   7 +-
 25 files changed, 1799 insertions(+), 1792 deletions(-)
 delete mode 100644 pkgs/applications/editors/neovim/build-neovim-plugin.nix
 delete mode 100644 pkgs/applications/editors/neovim/plugin-submodule.nix
 delete mode 100644 pkgs/applications/editors/neovim/ruby_provider/Gemfile
 delete mode 100644 pkgs/applications/editors/neovim/ruby_provider/Gemfile.lock
 delete mode 100644 pkgs/applications/editors/neovim/ruby_provider/gemset.nix
 delete mode 100644 pkgs/applications/editors/neovim/tests/default.nix
 delete mode 100644 pkgs/applications/editors/neovim/tests/init-override.vim
 delete mode 100644 pkgs/applications/editors/neovim/tests/init-single-lines.vim
 delete mode 100644 pkgs/applications/editors/neovim/to-nvim-treesitter-grammar.sh
 delete mode 100644 pkgs/applications/editors/neovim/utils.nix
 delete mode 100644 pkgs/applications/editors/neovim/wrapper.nix
 create mode 100644 pkgs/by-name/ne/neovim/build-neovim-plugin.nix
 create mode 100644 pkgs/by-name/ne/neovim/package.nix
 create mode 100644 pkgs/by-name/ne/neovim/plugin-submodule.nix
 create mode 100644 pkgs/by-name/ne/neovim/ruby_provider/Gemfile
 create mode 100644 pkgs/by-name/ne/neovim/ruby_provider/Gemfile.lock
 create mode 100644 pkgs/by-name/ne/neovim/ruby_provider/gemset.nix
 create mode 100644 pkgs/by-name/ne/neovim/tests/default.nix
 create mode 100644 pkgs/by-name/ne/neovim/tests/init-override.vim
 create mode 100644 pkgs/by-name/ne/neovim/tests/init-single-lines.vim
 create mode 100644 pkgs/by-name/ne/neovim/to-nvim-treesitter-grammar.sh
 create mode 100644 pkgs/by-name/ne/neovim/utils.nix
 create mode 100644 pkgs/by-name/ne/neovim/wrapper.nix

diff --git a/ci/OWNERS b/ci/OWNERS
index 5f7ef2d88cac..5160de7ebedb 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -372,7 +372,7 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/top-level/lua-packages.nix      @NixOS/lua
 
 # Neovim
-/pkgs/applications/editors/neovim           @NixOS/neovim
+/pkgs/by-name/ne/neovim           @NixOS/neovim
 /doc/languages-frameworks/neovim.section.md @NixOS/neovim @NixOS/documentation-team
 
 # VimPlugins
diff --git a/pkgs/applications/editors/neovim/build-neovim-plugin.nix b/pkgs/applications/editors/neovim/build-neovim-plugin.nix
deleted file mode 100644
index 55f9a3e8218a..000000000000
--- a/pkgs/applications/editors/neovim/build-neovim-plugin.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  lua,
-  toVimPlugin,
-}:
-let
-  # sanitizeDerivationName
-  normalizeName = lib.replaceStrings [ "." ] [ "-" ];
-in
-
-# function to create vim plugin from lua packages that are already packaged in
-# luaPackages
-{
-  # the lua derivation to convert into a neovim plugin
-  luaAttr ? (lua.pkgs.${normalizeName attrs.pname}),
-  ...
-}@attrs:
-let
-  originalLuaDrv =
-    if (lib.typeOf luaAttr == "string") then
-      lib.warn
-        "luaAttr as string is deprecated since September 2024. Pass a lua derivation directly ( e.g., `buildNeovimPlugin { luaAttr = lua.pkgs.plenary-nvim; }`)"
-        lua.pkgs.${normalizeName luaAttr}
-    else
-      luaAttr;
-
-  luaDrv = originalLuaDrv.overrideAttrs (old: {
-    version = attrs.version or old.version;
-    __intentionallyOverridingVersion = true;
-    rockspecVersion = old.rockspecVersion;
-    luarocksConfig = (old.luarocksConfig or { }) // {
-      # to create a flat hierarchy
-      lua_modules_path = "lua";
-      # neovim expects C modules to also be in the lua directory
-      lib_modules_path = "lua";
-    };
-  });
-
-  finalDrv = toVimPlugin (
-    luaDrv.overrideAttrs (
-      old:
-      attrs
-      // {
-        nativeBuildInputs = old.nativeBuildInputs or [ ] ++ [
-          lua.pkgs.luarocksMoveDataFolder
-        ];
-        version =
-          if attrs ? version then
-            "${originalLuaDrv.version}-unstable-${attrs.version}"
-          else
-            originalLuaDrv.version;
-        __intentionallyOverridingVersion = true;
-      }
-    )
-  );
-in
-finalDrv
diff --git a/pkgs/applications/editors/neovim/plugin-submodule.nix b/pkgs/applications/editors/neovim/plugin-submodule.nix
deleted file mode 100644
index 7fe1df4a2970..000000000000
--- a/pkgs/applications/editors/neovim/plugin-submodule.nix
+++ /dev/null
@@ -1,165 +0,0 @@
-{ config, lib, ... }:
-let
-  /*
-    transform all plugins into an attrset
-    { optional = bool; plugin = package; }
-  */
-  normalizePlugins =
-    plugins:
-    let
-      defaultPlugin = {
-        plugin = null;
-        config = null;
-        optional = false;
-        type = "viml";
-      };
-    in
-    map (x: defaultPlugin // (if x ? plugin then x else { plugin = x; })) plugins;
-
-  pluginWithConfigType =
-    with lib;
-    types.submodule {
-      options = {
-        config = mkOption {
-          type = types.nullOr types.lines;
-          description = "Configuration associated with this plugin. Use the 'type' plugin option to set the language (viml by default).";
-          default = null;
-          example = "set title";
-        };
-
-        type = lib.mkOption {
-          type = lib.types.either (lib.types.enum [
-            "lua"
-            "viml"
-          ]) lib.types.str;
-          description = "Language used in config. Configurations are aggregated per-language.";
-          default = "viml";
-        };
-
-        optional = mkEnableOption "optional" // {
-          description = "Don't load automatically on startup (load with :packadd)";
-        };
-
-        plugin = mkOption {
-          type = types.package;
-          example = lib.literalExpression "vimPlugins.vim-fugitive";
-          description = "vim plugin";
-        };
-      };
-    };
-
-in
-{
-  options = {
-    plugins = lib.mkOption {
-      type = with lib.types; listOf (either package pluginWithConfigType);
-      default = [ ];
-      apply = normalizePlugins;
-      example = lib.literalExpression ''
-        with pkgs.vimPlugins; [
-          yankring
-          vim-nix
-          { plugin = vim-startify;
-            config = "let g:startify_change_to_vcs_root = 0";
-          }
-        ]
-      '';
-      description = ''
-        List of vim plugins to install optionally associated with
-        configuration to be placed in init.vim.
-      '';
-    };
-
-    runtimeDeps = lib.mkOption {
-      readOnly = true;
-      type = with lib.types; listOf package;
-      description = ''
-        List of derivations required at runtime
-      '';
-    };
-
-    pluginAdvisedLua = lib.mkOption {
-      readOnly = true;
-      type = lib.types.listOf lib.types.lines;
-      description = ''
-        Recommended configuration set in vim plugins via ".passthru.initLua".
-      '';
-    };
-
-    userPluginViml = lib.mkOption {
-      readOnly = true;
-      type = lib.types.nullOr lib.types.lines;
-      description = ''
-        The viml config set by the user.
-      '';
-    };
-
-    userPluginConfigs = lib.mkOption {
-      readOnly = true;
-      type = lib.types.attrsOf lib.types.lines;
-      description = ''
-        The user configurations (viml, lua, ...) set by the user.
-      '';
-    };
-
-    pluginPython3Packages = lib.mkOption {
-      readOnly = true;
-      type = lib.types.listOf (lib.types.functionTo (lib.types.listOf lib.types.package));
-      example = lib.literalExpression "[ (ps: [ ps.python-language-server ]) ]";
-      description = ''
-        Packages required by the plugins to work with the python3 provider.
-      '';
-    };
-
-    luaDependencies = lib.mkOption {
-      readOnly = true;
-      type = lib.types.listOf (lib.types.nullOr lib.types.package);
-      example = lib.literalExpression "[ (lp: [ lp.mpack ]) ]";
-      description = ''
-        Lua dependencies required by the plugins.
-      '';
-    };
-  };
-
-  config =
-    let
-      pluginsNormalized = config.plugins;
-
-      userPluginConfigs =
-        let
-          grouped = lib.groupBy (x: x.type) pluginsNormalized;
-          configsOnly = lib.foldl (acc: p: if p.config != null then acc ++ [ p.config ] else acc) [ ];
-        in
-        lib.mapAttrs (_name: vals: lib.concatStringsSep "\n" (configsOnly vals)) grouped;
-    in
-    {
-      pluginAdvisedLua =
-        let
-          op =
-            acc: normalizedPlugin:
-            acc
-            ++ lib.optional (
-              normalizedPlugin.plugin.passthru ? initLua
-            ) normalizedPlugin.plugin.passthru.initLua;
-        in
-        lib.foldl' op [ ] pluginsNormalized;
-
-      runtimeDeps =
-        let
-          op = acc: normalizedPlugin: acc ++ normalizedPlugin.plugin.runtimeDeps or [ ];
-        in
-        lib.foldl' op [ ] pluginsNormalized;
-
-      userPluginViml = userPluginConfigs.viml or null;
-
-      inherit userPluginConfigs;
-
-      pluginPython3Packages = map (plugin: plugin.python3Dependencies or (_: [ ])) pluginsNormalized;
-
-      luaDependencies =
-        let
-          op = acc: p: acc ++ (p.plugin.requiredLuaModules or [ ]);
-        in
-        lib.foldl' op [ ] pluginsNormalized;
-    };
-}
diff --git a/pkgs/applications/editors/neovim/ruby_provider/Gemfile b/pkgs/applications/editors/neovim/ruby_provider/Gemfile
deleted file mode 100644
index e59d0636aacc..000000000000
--- a/pkgs/applications/editors/neovim/ruby_provider/Gemfile
+++ /dev/null
@@ -1,4 +0,0 @@
-source 'https://rubygems.org'
-
-gem 'neovim'
-gem 'logger'
diff --git a/pkgs/applications/editors/neovim/ruby_provider/Gemfile.lock b/pkgs/applications/editors/neovim/ruby_provider/Gemfile.lock
deleted file mode 100644
index ad005030b00e..000000000000
--- a/pkgs/applications/editors/neovim/ruby_provider/Gemfile.lock
+++ /dev/null
@@ -1,19 +0,0 @@
-GEM
-  remote: https://rubygems.org/
-  specs:
-    logger (1.6.1)
-    msgpack (1.7.5)
-    multi_json (1.15.0)
-    neovim (0.10.0)
-      msgpack (~> 1.1)
-      multi_json (~> 1.0)
-
-PLATFORMS
-  ruby
-
-DEPENDENCIES
-  logger
-  neovim
-
-BUNDLED WITH
-   2.5.16
diff --git a/pkgs/applications/editors/neovim/ruby_provider/gemset.nix b/pkgs/applications/editors/neovim/ruby_provider/gemset.nix
deleted file mode 100644
index f19ac51e9d55..000000000000
--- a/pkgs/applications/editors/neovim/ruby_provider/gemset.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  logger = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0lwncq2rf8gm79g2rcnnyzs26ma1f4wnfjm6gs4zf2wlsdz5in9s";
-      type = "gem";
-    };
-    version = "1.6.1";
-  };
-  msgpack = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "1a5fsgchkpcca4wf3pipbb2jbj523l7fbaq37j10cr0yymwlkc7z";
-      type = "gem";
-    };
-    version = "1.7.5";
-  };
-  multi_json = {
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "sha256-H9BBOLbkqQAX6NG4BMA5AxOZhm/z+6u3girqNnx4YV0=";
-      type = "gem";
-    };
-    version = "1.15.0";
-  };
-  neovim = {
-    dependencies = [
-      "msgpack"
-      "multi_json"
-    ];
-    groups = [ "default" ];
-    platforms = [ ];
-    source = {
-      remotes = [ "https://rubygems.org" ];
-      sha256 = "0gl34rriwwmj6p1s6ms0b311wmqaqiyc510svq31283jk0kp0qcd";
-      type = "gem";
-    };
-    version = "0.10.0";
-  };
-}
diff --git a/pkgs/applications/editors/neovim/tests/default.nix b/pkgs/applications/editors/neovim/tests/default.nix
deleted file mode 100644
index d867a4d87985..000000000000
--- a/pkgs/applications/editors/neovim/tests/default.nix
+++ /dev/null
@@ -1,582 +0,0 @@
-/*
-  run tests with `nix-build -A neovim.tests`
-
-  The attrset exposes both the wrapped neovim and the associated test for easier debugging
-
-  Here are some common neovim flags used in the tests:
-  -e runs neovim in `:h Ex-mode` which returns an exit code != 0 when hitting an error
-  -i NONE  gets rid of shada warnings
-*/
-{
-  vimUtils,
-  neovimUtils,
-  writeText,
-  neovim,
-  vimPlugins,
-  wrapNeovimUnstable,
-  neovim-unwrapped,
-  fetchFromGitLab,
-  runCommandLocal,
-  testers,
-  pkgs,
-}:
-let
-  plugins = with vimPlugins; [
-    {
-      plugin = vim-obsession;
-      config = ''
-        map <Leader>$ <Cmd>Obsession<CR>
-      '';
-    }
-    {
-      plugin = vim-obsession;
-      type = "lua";
-      config = ''
-        -- this is a comment
-        vim.g.nixpkgs_test_value = 42
-      '';
-    }
-  ];
-
-  packagesWithSingleLineConfigs = with vimPlugins; [
-    {
-      plugin = vim-obsession;
-      config = "map <Leader>$ <Cmd>Obsession<CR>";
-    }
-    {
-      plugin = trouble-nvim;
-      config = ''" placeholder config'';
-    }
-  ];
-
-  nvim-with-luasnip = wrapNeovim2 "-with-luasnip" {
-    plugins = [
-      {
-        plugin = vimPlugins.luasnip;
-      }
-    ];
-  };
-
-  # build should fail with a wrong
-  nvim-run-failing-check =
-    (wrapNeovimUnstable neovim-unwrapped {
-      luaRcContent = "this is an invalid lua statement to break the build";
-    }).overrideAttrs
-      {
-        doCheck = true;
-      };
-
-  wrapNeovim2 =
-    suffix: config:
-    wrapNeovimUnstable neovim-unwrapped (
-      config
-      // {
-        extraName = suffix;
-      }
-    );
-
-  nmt = fetchFromGitLab {
-    owner = "rycee";
-    repo = "nmt";
-    rev = "d2cc8c1042b1c2511f68f40e2790a8c0e29eeb42";
-    hash = "sha256-bGpNixbWoLSPIMOLxE6MaEX5Jn/XrnlMwA1agbrfbPo=";
-  };
-
-  /*
-    neovim-drv must be a wrapped neovim
-    - exposes lua config in $luarcGeneric
-    - exposes vim config in $vimrcGeneric
-  */
-
-  runTest =
-    neovim-drv: buildCommand:
-    runCommandLocal "test-${neovim-drv.name}"
-      {
-        meta.platforms = neovim-drv.meta.platforms;
-      }
-      (
-        ''
-          export PATH="${neovim-drv}/bin:$PATH"
-          source ${nmt}/bash-lib/assertions.sh
-          vimrc="${writeText "test-${neovim-drv.name}-init.vim" neovim-drv.initRc}"
-          luarc="${writeText "test-${neovim-drv.name}-init.lua" neovim-drv.luaRcContent}"
-          luarcGeneric="$out/patched.lua"
-          vimrcGeneric="$out/patched.vim"
-          mkdir $out
-          export HOME=$TMPDIR
-          ${pkgs.perl}/bin/perl -pe "s|\Q$NIX_STORE\E/[a-z0-9]{32}-|$NIX_STORE/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-|g" < "$vimrc" > "$vimrcGeneric"
-          ${pkgs.perl}/bin/perl -pe "s|\Q$NIX_STORE\E/[a-z0-9]{32}-|$NIX_STORE/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-|g" < "$luarc" > "$luarcGeneric"
-        ''
-        + buildCommand
-      );
-
-  nvim_with_rocks_nvim = (
-    wrapNeovimUnstable neovim-unwrapped {
-      extraName = "with-rocks-nvim";
-      wrapperArgs = "--set NVIM_APPNAME test-rocks-nvim";
-      plugins = [ vimPlugins.rocks-nvim ];
-    }
-  );
-in
-pkgs.lib.recurseIntoAttrs rec {
-
-  inherit nmt;
-
-  failed_check = testers.testBuildFailure nvim-run-failing-check;
-
-  vim_empty_config = vimUtils.vimrcFile {
-    beforePlugins = "";
-    customRC = "";
-  };
-
-  ### neovim tests
-  ##################
-  nvim_with_plugins = wrapNeovim2 "-with-plugins" {
-    inherit plugins;
-    neovimRcContent = ''
-      " just a comment
-    '';
-  };
-
-  nvim_singlelines = wrapNeovim2 "-single-lines" {
-    plugins = packagesWithSingleLineConfigs;
-    neovimRcContent = ''
-      " just a comment
-    '';
-  };
-
-  # test that passthru.initRc hasn't changed
-  passthruInitRc = runTest nvim_singlelines ''
-    INITRC=${
-      pkgs.writeTextFile {
-        name = "initrc";
-        text = nvim_singlelines.passthru.initRc;
-      }
-    }
-    assertFileContent \
-      $INITRC \
-      "${./init-single-lines.vim}"
-  '';
-
-  # test single line concatenation
-  singlelinesconfig = runTest nvim_singlelines ''
-    assertFileContains \
-      "$luarcGeneric" \
-      "vim.cmd.source \"/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-init.vim"
-    assertFileContent \
-      "$vimrcGeneric" \
-      "${./init-single-lines.vim}"
-  '';
-
-  nvim_via_override = neovim.override {
-    extraName = "-via-override";
-    configure = {
-      packages.foo.start = [ vimPlugins.ale ];
-      customRC = ''
-        :help ale
-      '';
-    };
-  };
-
-  nvim_with_aliases = neovim.override {
-    extraName = "-with-aliases";
-    vimAlias = true;
-    viAlias = true;
-  };
-
-  # test it still works with vim-plug
-  nvim_with_plug = neovim.override {
-    extraName = "-with-plug";
-    configure.packages.plugins = with pkgs.vimPlugins; {
-      start = [
-        (base16-vim.overrideAttrs (old: {
-          pname = old.pname + "-unique-for-tests-please-dont-use";
-        }))
-      ];
-    };
-    configure.customRC = ''
-      color base16-tomorrow-night
-      set background=dark
-    '';
-  };
-
-  run_nvim_with_plug = runTest nvim_with_plug ''
-    ${nvim_with_plug}/bin/nvim -V3log.txt -i NONE -c 'color base16-tomorrow-night'  +quit! -e
-  '';
-
-  nvim_with_autoconfigure = pkgs.neovim.override {
-    configure = {
-      packages.myPlugins.start = [
-        vimPlugins.unicode-vim
-        vimPlugins.fzf-hoogle-vim
-      ];
-    };
-    autoconfigure = true;
-  };
-
-  nvim_with_runtimeDeps = pkgs.neovim.override {
-    configure = {
-      packages.myPlugins.start = [
-        pkgs.vimPlugins.hex-nvim
-      ];
-    };
-    autowrapRuntimeDeps = true;
-  };
-
-  nvim_with_ftplugin =
-    let
-      # this plugin checks that it's ftplugin/vim.tex is loaded before $VIMRUNTIME/ftplugin/vim.tex
-      # $VIMRUNTIME/ftplugin/vim.tex sources $VIMRUNTIME/ftplugin/initex.vim which sets b:did_ftplugin
-      # we save b:did_ftplugin's value in a `plugin_was_loaded_too_late` file
-      texFtplugin =
-        (pkgs.runCommandLocal "tex-ftplugin" { } ''
-          mkdir -p $out/ftplugin
-          echo 'call system("echo ". exists("b:did_ftplugin") . " > plugin_was_loaded_too_late")' >> $out/ftplugin/tex.vim
-          echo ':q!' >> $out/ftplugin/tex.vim
-        '')
-        // {
-          pname = "test-ftplugin";
-        };
-    in
-
-    neovim.override {
-      extraName = "-with-ftplugin";
-      configure.packages.plugins = {
-        start = [
-          texFtplugin
-        ];
-      };
-    };
-
-  nvim_with_no_pname_plugin = neovim.override {
-    extraName = "-with-no-pname-plugin";
-    configure.packages.plugins = {
-      start = [
-        vimPlugins.corePlugins
-      ];
-    };
-  };
-
-  # regression test that ftplugin files from plugins are loaded before the ftplugin
-  # files from $VIMRUNTIME
-  run_nvim_with_ftplugin = runTest nvim_with_ftplugin ''
-    echo '\documentclass{article}' > main.tex
-
-    ${nvim_with_ftplugin}/bin/nvim -i NONE -V3log.txt main.tex -c "set ft?" -c quit
-    ls -l $TMPDIR
-    # check the saved value b:did_ftplugin then our plugin has been loaded instead of neovim's
-    result="$(cat plugin_was_loaded_too_late)"
-    echo $result
-    [ "$result" = 0 ]
-  '';
-
-  run_nvim_with_no_pname_plugin = runTest nvim_with_no_pname_plugin ''
-    ${nvim_with_no_pname_plugin}/bin/nvim -i NONE -e --headless +quit
-  '';
-
-  # Generate a neovim wrapper with only a init.lua and no init.vim file
-  nvim_with_only_init_lua = wrapNeovim2 "-only-lua-init-file" {
-    luaRcContent = "-- some text";
-  };
-
-  # check that we do not generate an init.vim file if it is not needed
-  no_init_vim_file = runTest nvim_with_only_init_lua ''
-    ${nvim_with_only_init_lua}/bin/nvim -i NONE -e --headless -c 'if len(getscriptinfo({"name":"init.vim"})) == 0 | quit | else | cquit | fi'
-    # This does now work because the lua file is sourced via loadfile() which
-    # does not add the file name to :scriptnames and getscriptinfo().
-    #${nvim_with_only_init_lua}/bin/nvim -i NONE -e --headless -c 'if len(getscriptinfo({"name":"init.lua"})) == 1 | quit | else | cquit | fi'
-
-    assertFileRegex ${nvim_with_only_init_lua}/bin/nvim 'VIMINIT=.*init.lua'
-  '';
-
-  # check that the vim-doc hook correctly generates the tag
-  # we know for a fact packer has a doc folder
-  checkForTags = vimPlugins.packer-nvim.overrideAttrs (oldAttrs: {
-    doInstallCheck = true;
-    installCheckPhase = ''
-      [ -f $out/doc/tags ]
-    '';
-  });
-
-  # check that the vim-doc hook correctly generates the tag
-  # for neovim packages from luaPackages
-  # we know for a fact gitsigns-nvim has a doc folder and comes from luaPackages
-  checkForTagsLuaPackages = vimPlugins.gitsigns-nvim.overrideAttrs (oldAttrs: {
-    doInstallCheck = true;
-    installCheckPhase = ''
-      [ -f $out/doc/tags ]
-    '';
-  });
-
-  nvim_with_gitsigns_plugin = neovim.override {
-    extraName = "-with-gitsigns-plugin";
-    configure.packages.plugins = {
-      start = [
-        vimPlugins.gitsigns-nvim
-      ];
-    };
-  };
-
-  checkHelpLuaPackages = runTest nvim_with_gitsigns_plugin ''
-    ${nvim_with_gitsigns_plugin}/bin/nvim -i NONE -c 'help gitsigns' +quitall! -e
-  '';
-
-  # nixpkgs should detect that no wrapping is necessary
-  nvimShouldntWrap = wrapNeovim2 "-should-not-wrap" { };
-
-  # this will generate a neovimRc content but we disable wrapping
-  nvimDontWrap = wrapNeovim2 "-forced-nowrap" {
-    wrapRc = false;
-    neovimRcContent = ''
-      " this shouldn't trigger the creation of an init.vim
-    '';
-  };
-
-  force-nowrap = runTest nvimDontWrap ''
-    ! grep -F -- ' -u' ${nvimDontWrap}/bin/nvim
-  '';
-
-  nvim_via_override-test = runTest nvim_via_override ''
-    assertFileContent \
-      "$vimrcGeneric" \
-      "${./init-override.vim}"
-  '';
-
-  checkAliases = runTest nvim_with_aliases ''
-    folder=${nvim_with_aliases}/bin
-    assertFileIsExecutable "$folder/vi"
-    assertFileIsExecutable "$folder/vim"
-  '';
-
-  # having no RC generated should autodisable init.vim wrapping
-  nvim_autowrap = runTest nvim_via_override ''
-    ! grep ${nvimShouldntWrap}/bin/nvim
-  '';
-
-  # system remote plugin manifest should be generated, deoplete should be usable
-  # without the user having to do `UpdateRemotePlugins`. To test, launch neovim
-  # and do `:call deoplete#enable()`. It will print an error if the remote
-  # plugin is not registered.
-  test_nvim_with_remote_plugin = neovim.override {
-    extraName = "-remote";
-    configure.packages.foo.start = with vimPlugins; [ deoplete-nvim ];
-  };
-
-  nvimWithLuaPackages = wrapNeovim2 "-with-lua-packages" {
-    extraLuaPackages = ps: [ ps.mpack ];
-    luaRcContent = ''
-      require("mpack")
-    '';
-  };
-
-  nvim_with_lua_packages = runTest nvimWithLuaPackages ''
-    ${nvimWithLuaPackages}/bin/nvim -V3log.txt -i NONE --noplugin +quitall! -e
-  '';
-
-  # nixpkgs should install optional packages in the opt folder
-  nvim_with_opt_plugin = neovim.override {
-    extraName = "-with-opt-plugin";
-    configure.packages.opt-plugins = with pkgs.vimPlugins; {
-      opt = [
-        (dashboard-nvim.overrideAttrs (old: {
-          pname = old.pname + "-unique-for-tests-please-dont-use-opt";
-        }))
-      ];
-    };
-    configure.customRC = ''
-      " Load all autoloaded plugins
-      packloadall
-
-      " Try to run Dashboard, and throw if it succeeds
-      try
-        Dashboard
-        echo "Dashboard found, throwing error"
-        cquit 1
-      catch /^Vim\%((\a\+)\)\=:E492/
-        echo "Dashboard not found"
-      endtry
-
-      " Load Dashboard as an optional
-      packadd dashboard-nvim-unique-for-tests-please-dont-use-opt
-
-      " Try to run Dashboard again, and throw if it fails
-      let res = exists(':Dashboard')
-      if res == 0
-        echo "Dashboard not found, throwing error"
-        cquit 1
-      endif
-      cquit 0
-    '';
-  };
-
-  run_nvim_with_opt_plugin = runTest nvim_with_opt_plugin ''
-    ${nvim_with_opt_plugin}/bin/nvim -i NONE +quit! -e
-  '';
-
-  autoconfigure = runTest nvim_with_autoconfigure ''
-    assertFileContains \
-      "$luarc" \
-      '${vimPlugins.unicode-vim.passthru.initLua}'
-  '';
-
-  autowrap_runtime_deps = runTest nvim_with_runtimeDeps ''
-    assertFileContains \
-      "${nvim_with_runtimeDeps}/bin/nvim" \
-      '${pkgs.xxd}/bin'
-  '';
-
-  inherit nvim-with-luasnip;
-  # check that bringing in one plugin with lua deps makes those deps visible from wrapper
-  # for instance luasnip has a dependency on jsregexp
-  can_require_transitive_deps = runTest nvim-with-luasnip ''
-    nvim --headless -i NONE -c "lua require'jsregexp'" -e +quitall!
-  '';
-
-  inherit nvim_with_rocks_nvim;
-  rocks_install_plenary = runTest nvim_with_rocks_nvim ''
-    nvim -V3rocks-log.txt -i NONE +'Rocks install plenary.nvim' +quit! -e
-  '';
-
-  can_load_lua_config = runTest nvim_with_plugins ''
-    if ! nvim --headless -V3lua-config-log.txt -i NONE -c 'lua if vim.g.nixpkgs_test_value ~= 42 then os.exit(42) end' +quit! -e; then
-      echo "Failed to find plugin config"
-      exit 1
-    fi
-  '';
-
-  inherit (vimPlugins) corePlugins;
-
-  nvim_require_check_lua_module =
-    let
-      inherit (neovim-unwrapped.lua.pkgs) luaexpat luassert;
-    in
-    vimUtils.buildVimPlugin {
-      pname = "neovim-require-check-lua-module-test";
-      version = "0";
-      src = runCommandLocal "neovim-require-check-lua-module-src" { } ''
-        mkdir -p "$out/lua/require-check-luamods"
-        mkdir -p "$out/plugin"
-        cat > "$out/plugin/require-check-luamods.vim" <<'EOF'
-        let g:require_check_luamods_plugin_loaded = 1
-        EOF
-        cat > "$out/lua/require-check-luamods/init.lua" <<'EOF'
-        if vim.g.require_check_luamods_plugin_loaded ~= 1 then
-          error("plugin script was not sourced")
-        end
-        -- lxp: direct C dependency from luaexpat (package.cpath)
-        require("lxp")
-        -- say: transitive dependency of luassert (package.path closure)
-        require("say")
-        return {}
-        EOF
-      '';
-      requiredLuaModules = [
-        luaexpat
-        luassert
-      ];
-    };
-
-  nvim_require_check_passthru_lua_module =
-    let
-      inherit (neovim-unwrapped.lua.pkgs) luassert;
-    in
-    vimUtils.buildVimPlugin {
-      pname = "neovim-require-check-passthru-lua-module-test";
-      version = "0";
-      src = runCommandLocal "neovim-require-check-passthru-lua-module-src" { } ''
-        mkdir -p "$out/lua/require-check-passthru-luamods"
-        cat > "$out/lua/require-check-passthru-luamods/init.lua" <<'EOF'
-        require("say")
-        return {}
-        EOF
-      '';
-      passthru.requiredLuaModules = [ luassert ];
-    };
-
-  nvim_require_check_neovim_plugin =
-    let
-      luaPkg = neovim-unwrapped.lua.pkgs.buildLuarocksPackage {
-        pname = "neovim-require-check-fails";
-        version = "0.0.1-1";
-        src = runCommandLocal "neovim-require-check-fails-src" { } ''
-          mkdir -p "$out"
-          cat > "$out/neovim-require-check-fails-0.0.1-1.rockspec" <<'EOF'
-          package = "neovim-require-check-fails"
-          version = "0.0.1-1"
-          source = {
-            url = "."
-          }
-          build = {
-            type = "none"
-          }
-          EOF
-        '';
-      };
-    in
-    testers.testBuildFailure (
-      neovimUtils.buildNeovimPlugin {
-        luaAttr = luaPkg;
-        doCheck = true;
-        postInstall = ''
-          mkdir -p "$out/lua"
-          cat > "$out/lua/require_check_fails.lua" <<'EOF'
-          error("neovimRequireCheckHook required installed module")
-          EOF
-        '';
-      }
-    );
-
-  nvim_require_check_ignores_test_modules = vimUtils.buildVimPlugin {
-    pname = "neovim-require-check-ignores-test-modules";
-    version = "0";
-    src = runCommandLocal "neovim-require-check-ignores-test-modules-src" { } ''
-      mkdir -p \
-        "$out/lua/require-check-ignores"/{debug,script,scripts,test,tests,spec,_meta} \
-        "$out/lua/require-check-ignores"
-      cat > "$out/lua/require-check-ignores/init.lua" <<'EOF'
-      return {}
-      EOF
-      for dir in debug script scripts test tests spec _meta; do
-        cat > "$out/lua/require-check-ignores/$dir/failing.lua" <<EOF
-      error("excluded $dir directory was required")
-      EOF
-      done
-      cat > "$out/lua/require-check-ignores/failing_meta.lua" <<'EOF'
-      error("excluded _meta module was required")
-      EOF
-      cat > "$out/lua/require-check-ignores/failing_spec.lua" <<'EOF'
-      error("excluded _spec module was required")
-      EOF
-      cat > "$out/lua/require-check-ignores/failing.spec.lua" <<'EOF'
-      error("excluded .spec module was required")
-      EOF
-      cat > "$out/lua/require-check-ignores/failing.test.lua" <<'EOF'
-      error("excluded .test module was required")
-      EOF
-      cat > "$out/lua/require-check-ignores/meta.lua" <<'EOF'
-      error("excluded meta module was required")
-      EOF
-    '';
-  };
-
-  nvim_require_check_rtp_no_duplicate = vimUtils.buildVimPlugin {
-    pname = "neovim-require-check-rtp-no-duplicate-test";
-    version = "0";
-    src = runCommandLocal "neovim-require-check-rtp-no-duplicate-src" { } ''
-      mkdir -p "$out/lua/require-check-rtp-dedup"
-      cat > "$out/lua/require-check-rtp-dedup/init.lua" <<'EOF'
-      local target = "lua/require-check-rtp-dedup/init.lua"
-      local matches = vim.api.nvim_get_runtime_file(target, true)
-      if #matches ~= 1 then
-        error(
-          ("expected plugin on runtimepath exactly once, found %d:\n%s"):format(
-            #matches,
-            table.concat(matches, "\n")
-          )
-        )
-      end
-      return {}
-      EOF
-    '';
-  };
-}
diff --git a/pkgs/applications/editors/neovim/tests/init-override.vim b/pkgs/applications/editors/neovim/tests/init-override.vim
deleted file mode 100644
index 04ee66760185..000000000000
--- a/pkgs/applications/editors/neovim/tests/init-override.vim
+++ /dev/null
@@ -1 +0,0 @@
-:help ale
diff --git a/pkgs/applications/editors/neovim/tests/init-single-lines.vim b/pkgs/applications/editors/neovim/tests/init-single-lines.vim
deleted file mode 100644
index 7b4df7787614..000000000000
--- a/pkgs/applications/editors/neovim/tests/init-single-lines.vim
+++ /dev/null
@@ -1,3 +0,0 @@
-map <Leader>$ <Cmd>Obsession<CR>
-" placeholder config
-" just a comment
diff --git a/pkgs/applications/editors/neovim/to-nvim-treesitter-grammar.sh b/pkgs/applications/editors/neovim/to-nvim-treesitter-grammar.sh
deleted file mode 100644
index abe16c805309..000000000000
--- a/pkgs/applications/editors/neovim/to-nvim-treesitter-grammar.sh
+++ /dev/null
@@ -1,40 +0,0 @@
-echo "Sourcing to-nvim-treesitter-grammar.sh"
-
-toNvimTreesitterGrammar() {
-    echo "Executing toNvimTreesitterGrammar"
-
-    mkdir -p "$out/parser"
-    if [ -e "$origGrammar/parser.wasm" ]; then
-        ln -s "$origGrammar/parser.wasm" "$out/parser/$grammarName.wasm"
-    else
-        ln -s "$origGrammar/parser" "$out/parser/$grammarName.so"
-    fi
-
-    if [ "$installQueries" != 1 ]; then
-        echo "Installing queries is disabled: installQueries=$installQueries"
-        return
-    fi
-
-    echo "Installing queries for $grammarName"
-
-    mkdir -p "$out/queries/$grammarName"
-    if [ -d "$origGrammar/queries/$grammarName" ]; then
-        echo "Moving queries from neovim queries dir"
-        for file in "$origGrammar/queries/$grammarName/"*; do
-            ln -s "$file" "$out/queries/$grammarName/$(basename "$file")"
-        done
-    else
-        if [ -d "$origGrammar/queries" ]; then
-            echo "Moving queries from standard queries dir"
-
-            for file in "$origGrammar/queries/"*; do
-                ln -s "$file" "$out/queries/$grammarName/$(basename "$file")"
-            done
-        else
-            echo "Missing queries for $grammarName"
-        fi
-    fi
-}
-
-echo "Using toNvimTreesitterGrammar"
-preDistPhases+=" toNvimTreesitterGrammar"
diff --git a/pkgs/applications/editors/neovim/utils.nix b/pkgs/applications/editors/neovim/utils.nix
deleted file mode 100644
index 31836dd316f8..000000000000
--- a/pkgs/applications/editors/neovim/utils.nix
+++ /dev/null
@@ -1,382 +0,0 @@
-{
-  lib,
-  stdenv,
-  makeSetupHook,
-  callPackage,
-  config,
-  vimUtils,
-  vimPlugins,
-  neovim-unwrapped,
-  lua,
-  wrapNeovimUnstable,
-}:
-let
-  inherit (vimUtils) toVimPlugin;
-
-  /*
-    transform all plugins into an attrset
-    { optional = bool; plugin = package; }
-  */
-  normalizePlugins =
-    plugins:
-    let
-      defaultPlugin = {
-        plugin = null;
-        config = null;
-        optional = false;
-      };
-    in
-    map (x: defaultPlugin // (if (x ? plugin) then x else { plugin = x; })) plugins;
-
-  /**
-    accepts a list of normalized plugins and convert them into a vim package
-
-    # Type
-
-    ```
-    normalizedPluginsToVimPackage :: [AttrSet] -> AttrSet
-    ```
-
-    # Examples
-    :::{.example}
-
-    ```nix
-    normalizedPluginsToVimPackage [ { plugin = vim-fugitive; optional = false'} ]
-    => { start = [ vim-fugitive ]; opt = []; }
-    :::
-  */
-  normalizedPluginsToVimPackage =
-    normalizedPlugins:
-    let
-      pluginsPartitioned = lib.partition (x: x.optional == true) normalizedPlugins;
-    in
-    {
-      start = map (x: x.plugin) pluginsPartitioned.wrong;
-      opt = map (x: x.plugin) pluginsPartitioned.right;
-    };
-
-  /**
-    * Builds a vim package (see ':h packages') with additional info:
-    - the user lua configuration (specified by user)
-    - the advised and advised by nixpkgs in passthru.initLua)
-    - runtime dependencies (specified in plugins' "runtimeDeps")
-    - plugin dependencies (vim plugins, python deps)
-  */
-  makeVimPackageInfo =
-    # a list of neovim plugin derivations, for instance
-    #  [
-    #     {
-    #       plugin   = vimPlugins.grug-far-nvim;
-    #       config   = "let g:grug_far = { 'startInInsertMode': v:false }";
-    #       optional = false;
-    #     }
-    #     {
-    #       plugin = vimPlugins.far-vim;
-    #       type   = "lua";
-    #       config = "vim.g['far#source'] = 'rg'";
-    #     }
-    #     vimPlugins.vim-fugitive
-    #  ]
-    plugins:
-
-    let
-      neovimConfig =
-        structuredConfigure:
-        let
-          module = import ./plugin-submodule.nix;
-          # Generate init.vim configuration
-          cfg = (
-            lib.evalModules {
-              modules = [
-                module
-                structuredConfigure
-              ];
-            }
-          );
-        in
-        cfg.config;
-
-      checked_cfg = neovimConfig {
-        inherit plugins;
-        _file = "pkgs/applications/editors/neovim/plugin-submodule.nix";
-      };
-
-      pluginsNormalized = checked_cfg.plugins;
-
-      vimPackage = normalizedPluginsToVimPackage pluginsNormalized;
-
-    in
-    {
-
-      # viml config set by the user along with the plugin
-      inherit (checked_cfg)
-        userPluginViml # redefine via userPluginConfigs
-        runtimeDeps
-        pluginAdvisedLua
-        pluginPython3Packages
-        luaDependencies
-        userPluginConfigs
-        ;
-
-      # A Vim "package", see ':h packages'
-      # You most likely want to use vimPackage as follows:
-      #     packpathDirs.myNeovimPackages = vimPackage;
-      #     finalPackdir = neovimUtils.packDir packpathDirs;
-      inherit vimPackage;
-
-    };
-
-  /*
-    returns everything needed for the caller to wrap its own neovim:
-    - the generated content of the future init.vim
-    - the arguments to wrap neovim with
-    The caller is responsible for writing the init.vim and adding it to the wrapped
-    arguments (["-u" writeText "init.vim" GENERATEDRC)]).
-    This makes it possible to write the config anywhere: on a per-project basis
-    .nvimrc or in $XDG_CONFIG_HOME/nvim/init.vim to avoid sideeffects.
-    Indeed, note that wrapping with `-u init.vim` has sideeffects like .nvimrc won't be loaded
-    anymore, $MYVIMRC won't be set etc
-  */
-  makeNeovimConfig =
-    {
-      customRC ? "",
-      customLuaRC ? "",
-      # the function you would have passed to lua.withPackages
-      extraLuaPackages ? (_: [ ]),
-      ...
-    }@attrs:
-    let
-      luaEnv = neovim-unwrapped.lua.withPackages extraLuaPackages;
-    in
-    lib.warn
-      "neovimUtils.makeNeovimConfig is deprecated. Use wrapNeovim or wrapNeovimUnstable directly."
-      (
-        attrs
-        // {
-          neovimRcContent = customRC;
-          luaRcContent =
-            if attrs ? luaRcContent then
-              lib.warn "makeNeovimConfig: luaRcContent parameter is deprecated. Please use customLuaRC instead." attrs.luaRcContent
-            else
-              customLuaRC;
-          wrapperArgs = lib.optionals (luaEnv != null) [
-            "--prefix"
-            "LUA_PATH"
-            ";"
-            (neovim-unwrapped.lua.pkgs.luaLib.genLuaPathAbsStr luaEnv)
-            "--prefix"
-            "LUA_CPATH"
-            ";"
-            (neovim-unwrapped.lua.pkgs.luaLib.genLuaCPathAbsStr luaEnv)
-          ];
-        }
-      );
-
-  # to keep backwards compatibility for people using neovim.override
-  legacyWrapper =
-    neovim:
-    {
-      extraMakeWrapperArgs ? "",
-      configure ? { },
-      ...
-    }@attrs:
-    let
-
-      # we convert from the old configure.format to
-      plugins =
-        if builtins.hasAttr "plug" configure then
-          throw "The neovim legacy wrapper doesn't support configure.plug anymore, please setup your plugins via 'configure.packages' instead"
-        else
-          lib.flatten (lib.mapAttrsToList genPlugin (configure.packages or { }));
-      genPlugin =
-        packageName:
-        {
-          start ? [ ],
-          opt ? [ ],
-        }:
-        start
-        ++ (map (p: {
-          plugin = p;
-          optional = true;
-        }) opt);
-
-    in
-    wrapNeovimUnstable neovim (
-      attrs
-      // {
-        neovimRcContent = configure.customRC or "";
-        luaRcContent = configure.customLuaRC or "";
-        inherit plugins;
-
-        wrapperArgs = lib.escapeShellArgs (attrs.wrapperArgs or [ ]) + " " + extraMakeWrapperArgs;
-
-        wrapRc = configure != { };
-        legacyWrapper = true;
-      }
-    );
-
-  /*
-    Generate vim.g.<LANG>_host_prog lua rc to setup host providers
-
-    Mapping a boolean argument to a key that tells us whether to add
-        vim.g.<LANG>_host_prog=$out/bin/nvim-<LANG>
-    Or this:
-        let g:loaded_${prog}_provider=0
-    While the latter tells nvim that this provider is not available
-  */
-  generateProviderRc =
-    {
-      withPython3 ? false,
-      withNodeJs ? false,
-      withRuby ? false,
-      # Perl is problematic https://github.com/NixOS/nixpkgs/issues/132368
-      withPerl ? false,
-
-      # so that we can pass the full neovim config while ignoring it
-      ...
-    }:
-    let
-      hostprog_check_table = {
-        node = withNodeJs;
-        python = false;
-        python3 = withPython3;
-        ruby = withRuby;
-        perl = withPerl;
-      };
-
-      genProviderCommand =
-        prog: withProg:
-        if withProg then
-          "vim.g.${prog}_host_prog='${placeholder "out"}/bin/nvim-${prog}'"
-        else
-          "vim.g.loaded_${prog}_provider=0";
-
-      hostProviderLua = lib.mapAttrsToList genProviderCommand hostprog_check_table;
-    in
-    lib.concatStringsSep ";" hostProviderLua;
-
-  /*
-    Converts a lua package into a neovim plugin.
-    Does so by installing the lua package with a flat hierarchy of folders
-  */
-  buildNeovimPlugin = callPackage ./build-neovim-plugin.nix {
-    inherit (vimUtils) toVimPlugin;
-    inherit lua;
-  };
-
-  toGrammarName = lib.flip lib.pipe [
-    lib.getName
-
-    # added in buildGrammar
-    (lib.removeSuffix "-grammar")
-
-    # grammars from tree-sitter.builtGrammars
-    (lib.removePrefix "tree-sitter-")
-    (lib.replaceStrings [ "-" ] [ "_" ])
-  ];
-
-  nvimGrammars = lib.mapAttrsToList (
-    name: value:
-    value.origGrammar
-      or (throw "additions to `pkgs.vimPlugins.nvim-treesitter.grammarPlugins` set should be passed through `pkgs.neovimUtils.grammarToPlugin` first")
-  ) vimPlugins.nvim-treesitter.grammarPlugins;
-
-  isNvimGrammar = x: builtins.elem x nvimGrammars;
-
-  toNvimTreesitterGrammar = makeSetupHook {
-    name = "to-nvim-treesitter-grammar";
-    meta.license = lib.licenses.mit;
-  } ./to-nvim-treesitter-grammar.sh;
-
-  grammarToPlugin =
-    grammar:
-    # If the grammar has already been processed by this function, return it as-is.
-    # This makes the function idempotent and prevents double-wrapping which mangles
-    # the names of the generated parser files.
-    if grammar ? origGrammar then
-      grammar
-    else
-      let
-        name = toGrammarName grammar;
-      in
-
-      (toVimPlugin (
-        stdenv.mkDerivation (finalAttrs: {
-          pname = "nvim-treesitter-grammar-${name}";
-          inherit (grammar) version;
-
-          origGrammar = grammar;
-          grammarName = name;
-
-          # Queries for nvim-treesitter's (not just tree-sitter's) officially
-          # supported languages are bundled with nvim-treesitter
-          # Queries from repositories for such languages are incompatible
-          # with nvim's implementation of treesitter.
-          #
-          # We try our best effort to only include queries for niche languages
-          # (there are grammars for them in nixpkgs, but they're in
-          # `tree-sitter-grammars.tree-sitter-*`; `vimPlugins.nvim-treesitter-parsers.*`
-          # only includes officially supported languages)
-          #
-          # To use grammar for a niche language, users usually do:
-          #   packages.all.start = with final.vimPlugins; [
-          #     (pkgs.neovimUtils.grammarToPlugin pkgs.tree-sitter-grammars.tree-sitter-LANG)
-          #   ]
-          #
-          # See also https://github.com/NixOS/nixpkgs/pull/344849#issuecomment-2381447839
-          installQueries = !isNvimGrammar grammar;
-
-          dontUnpack = true;
-          __structuredAttrs = true;
-
-          nativeBuildInputs = [ toNvimTreesitterGrammar ];
-
-          passthru = grammar.passthru or { } // {
-            isTreesitterGrammar = true;
-          };
-
-          meta = {
-            platforms = lib.platforms.all;
-          }
-          // grammar.meta;
-        })
-      ));
-
-  /*
-    Fork of vimUtils.packDir that additionally generates a propagated-build-inputs-file that
-    can be used by the lua hooks to generate a proper LUA_PATH
-
-    Generates a packpath folder as expected by vim
-       Example:
-       packDir ( {myVimPackage = { start = [ vimPlugins.vim-fugitive ]; opt = []; }; })
-       => "/nix/store/xxxxx-pack-dir"
-  */
-  packDir =
-    packages:
-    let
-      rawPackDir = vimUtils.packDir packages;
-    in
-    rawPackDir.override {
-      postBuild = ''
-        mkdir $out/nix-support
-        for i in $(find -L $out -name propagated-build-inputs ); do
-          cat "$i" >> $out/nix-support/propagated-build-inputs
-        done
-      '';
-    };
-
-in
-{
-  inherit makeNeovimConfig;
-  inherit makeVimPackageInfo;
-  inherit generateProviderRc;
-  inherit legacyWrapper;
-  inherit grammarToPlugin;
-  inherit packDir;
-  inherit normalizePlugins normalizedPluginsToVimPackage;
-
-  inherit buildNeovimPlugin;
-}
-// lib.optionalAttrs config.allowAliases {
-  buildNeovimPluginFrom2Nix = throw "buildNeovimPluginFrom2Nix was renamed to buildNeovimPlugin" buildNeovimPlugin; # converted to throw on 2025-12-30
-}
diff --git a/pkgs/applications/editors/neovim/wrapper.nix b/pkgs/applications/editors/neovim/wrapper.nix
deleted file mode 100644
index 9c66c701a6f3..000000000000
--- a/pkgs/applications/editors/neovim/wrapper.nix
+++ /dev/null
@@ -1,487 +0,0 @@
-{
-  stdenv,
-  lib,
-  wayland,
-  makeWrapper,
-  bundlerEnv,
-  wl-clipboard,
-  ruby,
-  nodejs,
-  writeText,
-  neovim-node-client,
-  python3,
-  callPackage,
-  neovimUtils,
-  perl,
-  lndir,
-  runCommand,
-}:
-
-neovim-unwrapped:
-
-let
-  # inherit interpreter from neovim
-  lua = neovim-unwrapped.lua;
-
-  /**
-    Build a wrapped Neovim with built-in configuration.
-
-    This is a lower-level alternative to wrapNeovim conceived to handle more
-    usecases when wrapping neovim. The interface is being actively worked on so
-    expect breakage. use `wrapNeovim` instead if you want a stable alternative
-
-    # Inputs
-    `attrs`
-    : Configuration for the wrapped Neovim application. See properties below.
-
-    # Configuration Properties
-    `extraName` (defaults to `""`)
-
-    `autoconfigure` (defaults to `true`)
-    : Certain plugins need a custom configuration (available in passthru.initLua) to work with nix. If true, the wrapper automatically appends those snippets when necessary
-
-    `autowrapRuntimeDeps` (defaults to `true`)
-    : Append to PATH runtime deps of plugins
-
-    `wrapperArgs` (defaults to `[ ]`)
-    : Should contain all args but the binary. Can be either a string or list
-
-    `withPython2` (defaults to `false`)
-
-    `withPython3` (defaults to `false`)
-
-    `extraPython3Packages` (defaults to `(_: [ ])`)
-    : The function you would have passed to python3.withPackages
-
-    `waylandSupport` (defaults to `lib.meta.availableOn stdenv.hostPlatform wayland`)
-
-    `withNodeJs` (defaults to `false`)
-
-    `withPerl` (defaults to `false`)
-
-    `withRuby` (defaults to `false`)
-
-    `vimAlias` (defaults to `false`)
-    : Whether to create symlinks in $out/bin/vi(m) -> $out/bin/nvim
-
-    `viAlias` (defaults to `false`)
-
-    `wrapRc` (defaults to `true`)
-    : It sets the VIMINIT environment variable to "lua dofile('${customRc}')"
-      set to false if you want to control where to save the generated config
-      (e.g., in ~/.config/init.vim or project/.nvimrc)
-
-    `neovimRcContent` (defaults to `null`)
-    : `vimL` code that should be sourced as part of the generated init.lua file
-
-    `luaRcContent` (defaults to `""`)
-    : `lua` code to put into the generated init.lua file
-
-    `packpathDirs` (defaults to `null`)
-    : DEPRECATED: entry to load in packpath
-      use 'plugins' instead
-
-    `plugins` (defaults to `[ ]`)
-    : A list of neovim plugin derivations. See example below.
-
-    `extraLuaPackages` (defaults to `(_: [ ])`)
-    : The function you would have passed to lua.withPackages
-
-    # Examples
-    :::{.example #example-neovim-plugins}
-    ## `plugins` usage example
-    ```nix
-    {
-      plugins = [
-        {
-          plugin   = vimPlugins.grug-far-nvim;
-          config   = "let g:grug_far = { 'startInInsertMode': v:false }";
-          optional = false;
-        }
-        {
-          plugin = vimPlugins.far-vim;
-          type   = "lua";
-          config = "vim.g['far#source'] = 'rg'";
-        }
-        vimPlugins.vim-fugitive
-      ]
-    }
-    ```
-    :::
-  */
-  wrapper =
-    {
-      extraName ? "",
-      # certain plugins need a custom configuration (available in passthru.initLua)
-      # to work with nix.
-      # if true, the wrapper automatically appends those snippets when necessary
-      autoconfigure ? true,
-
-      # append to PATH runtime deps of plugins
-      autowrapRuntimeDeps ? true,
-
-      # should contain all args but the binary. Can be either a string or list
-      wrapperArgs ? [ ],
-      withPython2 ? false,
-      withPython3 ? false,
-      # the function you would have passed to python3.withPackages
-      extraPython3Packages ? (_: [ ]),
-
-      waylandSupport ? lib.meta.availableOn stdenv.hostPlatform wayland,
-      withNodeJs ? false,
-      withPerl ? false,
-      withRuby ? false,
-
-      # whether to create symlinks in $out/bin/vi(m) -> $out/bin/nvim
-      vimAlias ? false,
-      viAlias ? false,
-
-      # it sets the VIMINIT environment variable to "lua dofile('${customRc}')"
-      # set to false if you want to control where to save the generated config
-      # (e.g., in ~/.config/init.vim or project/.nvimrc)
-      wrapRc ? true,
-      # vimL code that should be sourced as part of the generated init.lua file
-      neovimRcContent ? null,
-      # lua code to put into the generated init.lua file
-      luaRcContent ? "",
-      # DEPRECATED: entry to load in packpath
-      # use 'plugins' instead
-      packpathDirs ? null, # not used anymore
-
-      # a list of neovim plugin derivations, for instance
-      #  plugins = [
-      #    {
-      #      plugin   = vimPlugins.grug-far-nvim;
-      #      config   = "let g:grug_far = { 'startInInsertMode': v:false }";
-      #      optional = false;
-      #    }
-      #    {
-      #      plugin = vimPlugins.far-vim;
-      #      type   = "lua";
-      #      config = "vim.g['far#source'] = 'rg'";
-      #    }
-      #    vimPlugins.vim-fugitive
-      #  ]
-      plugins ? [ ],
-      # the function you would have passed to lua.withPackages
-      extraLuaPackages ? (_: [ ]),
-      ...
-    }@attrs:
-    assert
-      withPython2
-      -> throw "Python2 support has been removed from the neovim wrapper, please remove withPython2 and python2Env.";
-
-    assert
-      packpathDirs != null
-      -> throw "packpathdirs is not used anymore: pass a list of neovim plugin derivations in 'plugins' instead.";
-
-    stdenv.mkDerivation (
-      finalAttrs:
-      let
-
-        rubyEnv = bundlerEnv {
-          name = "neovim-ruby-env";
-          gemdir = ./ruby_provider;
-          postBuild = ''
-            ln -sf ${ruby}/bin/* $out/bin
-          '';
-        };
-
-        # a limited RC script used only to generate the manifest for remote plugins
-        manifestRc = "";
-
-        # plugin-related information
-        vimPackageInfo = neovimUtils.makeVimPackageInfo finalAttrs.plugins;
-
-        # we call vimrcContent without 'packages' to avoid the init.vim generation
-        neovimRcContent' = lib.concatStringsSep "\n" (
-          lib.optional (vimPackageInfo.userPluginConfigs.viml or "" != "") (
-            vimPackageInfo.userPluginConfigs.viml
-          )
-          ++ (lib.optional (neovimRcContent != null) neovimRcContent)
-        );
-
-        packpathDirs.myNeovimPackages = vimPackageInfo.vimPackage;
-        finalPackdir = neovimUtils.packDir packpathDirs;
-
-        luaDeps = extraLuaPackages lua.pkgs ++ vimPackageInfo.luaDependencies;
-
-        luaPathLuaRc =
-          let
-            luaEnv = lua.withPackages (_: luaDeps);
-
-            # getLuaPath / getLuaCPath are not interpreter dependant at the moment and might thus cause
-            # errors between luajit/Puc lua
-            generatedLuaPath = lua.pkgs.getLuaPath luaEnv;
-            generatedLuaCPath = lua.pkgs.getLuaCPath luaEnv;
-          in
-          ''
-            package.path = "${generatedLuaPath}".. ";" .. package.path
-            package.cpath = "${generatedLuaCPath}".. ";" .. package.cpath
-          '';
-
-        rcContent = lib.concatStringsSep "\n" (
-          lib.optional (luaDeps != [ ]) luaPathLuaRc
-          ++ [ providerLuaRc ]
-          ++ lib.optional (luaRcContent != "") luaRcContent
-          ++ lib.optional (
-            vimPackageInfo.userPluginConfigs.lua or "" != ""
-          ) vimPackageInfo.userPluginConfigs.lua
-          ++ lib.optional (neovimRcContent' != "") ''
-            vim.cmd.source "${writeText "init.vim" neovimRcContent'}"
-          ''
-          ++ lib.optionals autoconfigure vimPackageInfo.pluginAdvisedLua
-        );
-
-        python3Env =
-          lib.warnIf (attrs ? python3Env)
-            "Pass your python packages via the `extraPython3Packages`, e.g., `extraPython3Packages = ps: [ ps.pandas ]`"
-            python3.pkgs.python.withPackages
-            (
-              ps:
-              [ ps.pynvim ]
-              ++ (extraPython3Packages ps)
-              ++ (lib.concatMap (f: f ps) vimPackageInfo.pluginPython3Packages)
-            );
-
-        wrapperArgsStr = if lib.isString wrapperArgs then wrapperArgs else lib.escapeShellArgs wrapperArgs;
-
-        generatedWrapperArgs =
-
-          # neovimUtils.legacyWrapper adds a `legacyWrapper` attribute to let us know we run in "legacy" mode
-          lib.optionals (attrs ? legacyWrapper) [
-            # vim accepts a limited number of commands so we join all the provider ones
-            "--add-flags"
-            ''--cmd "lua ${providerLuaRc}"''
-          ]
-          ++
-            lib.optionals
-              (
-                finalAttrs.packpathDirs.myNeovimPackages.start != [ ]
-                || finalAttrs.packpathDirs.myNeovimPackages.opt != [ ]
-              )
-              [
-                "--add-flags"
-                ''--cmd "set packpath^=${finalPackdir}"''
-                "--add-flags"
-                ''--cmd "set rtp^=${finalPackdir}"''
-              ]
-          ++ lib.optionals finalAttrs.withRuby [
-            "--set"
-            "GEM_HOME"
-            "${rubyEnv}/${rubyEnv.ruby.gemPath}"
-          ]
-          ++ lib.optionals (finalAttrs.runtimeDeps != [ ]) [
-            "--suffix"
-            "PATH"
-            ":"
-            (lib.makeBinPath finalAttrs.runtimeDeps)
-          ];
-
-        providerLuaRc =
-          let
-            hostPython3 =
-              runCommand "nvim-host-${python3Env.name}"
-                {
-                  nativeBuildInputs = [
-                    makeWrapper
-                  ];
-                }
-                ''
-                  makeWrapper ${python3Env.interpreter} $out/bin/nvim-python3 --unset PYTHONPATH --unset PYTHONSAFEPATH
-                '';
-
-            genProviderCommand =
-              prog: withProg: exec:
-              if withProg then
-                "vim.g.${prog}_host_prog='${exec}'"
-              else
-                # speeds up neovim by bypassing provider discovery
-                "vim.g.loaded_${prog}_provider=0";
-          in
-          lib.concatStringsSep ";" [
-            (genProviderCommand "node" finalAttrs.withNodeJs "${neovim-node-client}/bin/neovim-node-host")
-            (genProviderCommand "perl" finalAttrs.withPerl "${perlEnv}/bin/perl")
-            (genProviderCommand "ruby" finalAttrs.withRuby "${finalAttrs.rubyEnv}/bin/neovim-ruby-host")
-            (genProviderCommand "python3" finalAttrs.withPython3 "${hostPython3}/bin/nvim-python3")
-          ];
-
-        # If `configure` != {}, we can't generate the rplugin.vim file with e.g
-        # NVIM_SYSTEM_RPLUGIN_MANIFEST *and* NVIM_RPLUGIN_MANIFEST env vars set in
-        # the wrapper. That's why only when `configure` != {} (tested both here and
-        # when `postBuild` is evaluated), we call makeWrapper once to generate a
-        # wrapper with most arguments we need, excluding those that cause problems to
-        # generate rplugin.vim, but still required for the final wrapper.
-        finalMakeWrapperArgs = [
-          "${neovim-unwrapped}/bin/nvim"
-          "${placeholder "out"}/bin/nvim"
-        ]
-        ++ [
-          "--set"
-          "NVIM_SYSTEM_RPLUGIN_MANIFEST"
-          "${placeholder "out"}/rplugin.vim"
-        ]
-        ++ lib.optionals finalAttrs.wrapRc [
-          "--set-default"
-          "VIMINIT"
-          "lua dofile('${writeText "init.lua" finalAttrs.luaRcContent}')"
-        ]
-        ++ finalAttrs.generatedWrapperArgs;
-
-        perlEnv = perl.withPackages (p: [
-          p.NeovimExt
-          p.Appcpanminus
-        ]);
-
-        pname = "neovim";
-        version = lib.getVersion neovim-unwrapped;
-      in
-      {
-        name = "${pname}-${version}${extraName}";
-        inherit pname version;
-        inherit plugins;
-
-        strictDeps = true;
-
-        __structuredAttrs = true;
-        dontUnpack = true;
-        inherit
-          viAlias
-          vimAlias
-          waylandSupport
-          withNodeJs
-          withPython3
-          withPerl
-          withRuby
-          ;
-        inherit
-          autoconfigure
-          autowrapRuntimeDeps
-          wrapRc
-          providerLuaRc
-          packpathDirs
-          ;
-        inherit python3Env rubyEnv;
-        inherit wrapperArgs generatedWrapperArgs;
-
-        runtimeDeps =
-          lib.optionals finalAttrs.waylandSupport [ wl-clipboard ]
-          ++ lib.optional finalAttrs.withRuby rubyEnv
-          ++ lib.optional finalAttrs.withNodeJs nodejs
-          ++ lib.optionals finalAttrs.autowrapRuntimeDeps vimPackageInfo.runtimeDeps;
-
-        luaRcContent = rcContent;
-        # Remove the symlinks created by symlinkJoin which we need to perform
-        # extra actions upon
-        postBuild =
-          lib.optionalString stdenv.hostPlatform.isLinux ''
-            rm $out/share/applications/org.neovim.nvim.desktop
-            substitute ${neovim-unwrapped}/share/applications/org.neovim.nvim.desktop $out/share/applications/org.neovim.nvim.desktop \
-              --replace-warn 'Name=Neovim' 'Name=Neovim wrapper'
-          ''
-          + lib.optionalString finalAttrs.vimAlias ''
-            ln -s $out/bin/nvim $out/bin/vim
-          ''
-          + lib.optionalString finalAttrs.viAlias ''
-            ln -s $out/bin/nvim $out/bin/vi
-          ''
-          + lib.optionalString (manifestRc != null) (
-            let
-              manifestWrapperArgs = [
-                "${neovim-unwrapped}/bin/nvim"
-                "${placeholder "out"}/bin/nvim-wrapper"
-              ]
-              ++ finalAttrs.generatedWrapperArgs;
-            in
-            ''
-              echo "Generating remote plugin manifest"
-              export NVIM_RPLUGIN_MANIFEST=$out/rplugin.vim
-              makeWrapper ${lib.escapeShellArgs manifestWrapperArgs} ${wrapperArgsStr}
-
-              # Some plugins assume that the home directory is accessible for
-              # initializing caches, temporary files, etc. Even if the plugin isn't
-              # actively used, it may throw an error as soon as Neovim is launched
-              # (e.g., inside an autoload script), causing manifest generation to
-              # fail. Therefore, let's create a fake home directory before generating
-              # the manifest, just to satisfy the needs of these plugins.
-              #
-              # See https://github.com/Yggdroot/LeaderF/blob/v1.21/autoload/lfMru.vim#L10
-              # for an example of this behavior.
-              export HOME="$(mktemp -d)"
-              # Launch neovim with a vimrc file containing only the generated plugin
-              # code. Pass various flags to disable temp file generation
-              # (swap/viminfo) and redirect errors to stderr.
-              # Only display the log on error since it will contain a few normally
-              # irrelevant messages.
-              if ! $out/bin/nvim-wrapper \
-                -u ${writeText "manifest.vim" manifestRc} \
-                -i NONE -n \
-                -V1rplugins.log \
-                +UpdateRemotePlugins +quit! > outfile 2>&1; then
-                cat outfile
-                echo -e "\nGenerating rplugin.vim failed!"
-                exit 1
-              fi
-              rm "${placeholder "out"}/bin/nvim-wrapper"
-            ''
-          )
-          + ''
-            rm $out/bin/nvim
-            touch $out/rplugin.vim
-
-            makeWrapper ${lib.escapeShellArgs finalMakeWrapperArgs} ${wrapperArgsStr}
-          '';
-
-        buildPhase = ''
-          runHook preBuild
-          mkdir -p $out
-          for i in ${neovim-unwrapped}; do
-            lndir -silent $i $out
-          done
-          runHook postBuild
-        '';
-
-        preferLocalBuild = true;
-
-        nativeBuildInputs = [
-          makeWrapper
-          lndir
-        ];
-
-        vimPackage = vimPackageInfo.vimPackage;
-
-        checkPhase = ''
-          runHook preCheck
-
-          $out/bin/nvim -i NONE -e +quitall!
-          runHook postCheck
-        '';
-
-        passthru = {
-          inherit providerLuaRc packpathDirs;
-          unwrapped = neovim-unwrapped;
-          initRc = neovimRcContent';
-
-          tests = callPackage ./tests { };
-        };
-
-        meta = {
-          inherit (neovim-unwrapped.meta)
-            description
-            longDescription
-            homepage
-            mainProgram
-            license
-            teams
-            platforms
-            ;
-
-          # To prevent builds on hydra
-          hydraPlatforms = [ ];
-          # prefer wrapper over the package
-          priority = (neovim-unwrapped.meta.priority or lib.meta.defaultPriority) - 1;
-        };
-      }
-    );
-in
-lib.makeOverridable wrapper
diff --git a/pkgs/by-name/ne/neovim/build-neovim-plugin.nix b/pkgs/by-name/ne/neovim/build-neovim-plugin.nix
new file mode 100644
index 000000000000..e2b05fa36353
--- /dev/null
+++ b/pkgs/by-name/ne/neovim/build-neovim-plugin.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  lua,
+  lua5_1,
+  toVimPlugin,
+}:
+let
+  lua = lua5_1;
+  # sanitizeDerivationName
+  normalizeName = lib.replaceStrings [ "." ] [ "-" ];
+in
+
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
+
+  luaDrv = originalLuaDrv.overrideAttrs (old: {
+    version = attrs.version or old.version;
+    __intentionallyOverridingVersion = true;
+    rockspecVersion = old.rockspecVersion;
+    luarocksConfig = (old.luarocksConfig or { }) // {
+      # to create a flat hierarchy
+      lua_modules_path = "lua";
+      # neovim expects C modules to also be in the lua directory
+      lib_modules_path = "lua";
+    };
+  });
+
+  finalDrv = toVimPlugin (
+    luaDrv.overrideAttrs (
+      old:
+      attrs
+      // {
+        nativeBuildInputs = old.nativeBuildInputs or [ ] ++ [
+          lua.pkgs.luarocksMoveDataFolder
+        ];
+        version =
+          if attrs ? version then
+            "${originalLuaDrv.version}-unstable-${attrs.version}"
+          else
+            originalLuaDrv.version;
+        __intentionallyOverridingVersion = true;
+      }
+    )
+  );
+in
+finalDrv
diff --git a/pkgs/by-name/ne/neovim/package.nix b/pkgs/by-name/ne/neovim/package.nix
new file mode 100644
index 000000000000..f57006183fa4
--- /dev/null
+++ b/pkgs/by-name/ne/neovim/package.nix
@@ -0,0 +1,6 @@
+{
+  wrapNeovim,
+  neovim-unwrapped,
+}:
+
+wrapNeovim neovim-unwrapped { }
diff --git a/pkgs/by-name/ne/neovim/plugin-submodule.nix b/pkgs/by-name/ne/neovim/plugin-submodule.nix
new file mode 100644
index 000000000000..7fe1df4a2970
--- /dev/null
+++ b/pkgs/by-name/ne/neovim/plugin-submodule.nix
@@ -0,0 +1,165 @@
+{ config, lib, ... }:
+let
+  /*
+    transform all plugins into an attrset
+    { optional = bool; plugin = package; }
+  */
+  normalizePlugins =
+    plugins:
+    let
+      defaultPlugin = {
+        plugin = null;
+        config = null;
+        optional = false;
+        type = "viml";
+      };
+    in
+    map (x: defaultPlugin // (if x ? plugin then x else { plugin = x; })) plugins;
+
+  pluginWithConfigType =
+    with lib;
+    types.submodule {
+      options = {
+        config = mkOption {
+          type = types.nullOr types.lines;
+          description = "Configuration associated with this plugin. Use the 'type' plugin option to set the language (viml by default).";
+          default = null;
+          example = "set title";
+        };
+
+        type = lib.mkOption {
+          type = lib.types.either (lib.types.enum [
+            "lua"
+            "viml"
+          ]) lib.types.str;
+          description = "Language used in config. Configurations are aggregated per-language.";
+          default = "viml";
+        };
+
+        optional = mkEnableOption "optional" // {
+          description = "Don't load automatically on startup (load with :packadd)";
+        };
+
+        plugin = mkOption {
+          type = types.package;
+          example = lib.literalExpression "vimPlugins.vim-fugitive";
+          description = "vim plugin";
+        };
+      };
+    };
+
+in
+{
+  options = {
+    plugins = lib.mkOption {
+      type = with lib.types; listOf (either package pluginWithConfigType);
+      default = [ ];
+      apply = normalizePlugins;
+      example = lib.literalExpression ''
+        with pkgs.vimPlugins; [
+          yankring
+          vim-nix
+          { plugin = vim-startify;
+            config = "let g:startify_change_to_vcs_root = 0";
+          }
+        ]
+      '';
+      description = ''
+        List of vim plugins to install optionally associated with
+        configuration to be placed in init.vim.
+      '';
+    };
+
+    runtimeDeps = lib.mkOption {
+      readOnly = true;
+      type = with lib.types; listOf package;
+      description = ''
+        List of derivations required at runtime
+      '';
+    };
+
+    pluginAdvisedLua = lib.mkOption {
+      readOnly = true;
+      type = lib.types.listOf lib.types.lines;
+      description = ''
+        Recommended configuration set in vim plugins via ".passthru.initLua".
+      '';
+    };
+
+    userPluginViml = lib.mkOption {
+      readOnly = true;
+      type = lib.types.nullOr lib.types.lines;
+      description = ''
+        The viml config set by the user.
+      '';
+    };
+
+    userPluginConfigs = lib.mkOption {
+      readOnly = true;
+      type = lib.types.attrsOf lib.types.lines;
+      description = ''
+        The user configurations (viml, lua, ...) set by the user.
+      '';
+    };
+
+    pluginPython3Packages = lib.mkOption {
+      readOnly = true;
+      type = lib.types.listOf (lib.types.functionTo (lib.types.listOf lib.types.package));
+      example = lib.literalExpression "[ (ps: [ ps.python-language-server ]) ]";
+      description = ''
+        Packages required by the plugins to work with the python3 provider.
+      '';
+    };
+
+    luaDependencies = lib.mkOption {
+      readOnly = true;
+      type = lib.types.listOf (lib.types.nullOr lib.types.package);
+      example = lib.literalExpression "[ (lp: [ lp.mpack ]) ]";
+      description = ''
+        Lua dependencies required by the plugins.
+      '';
+    };
+  };
+
+  config =
+    let
+      pluginsNormalized = config.plugins;
+
+      userPluginConfigs =
+        let
+          grouped = lib.groupBy (x: x.type) pluginsNormalized;
+          configsOnly = lib.foldl (acc: p: if p.config != null then acc ++ [ p.config ] else acc) [ ];
+        in
+        lib.mapAttrs (_name: vals: lib.concatStringsSep "\n" (configsOnly vals)) grouped;
+    in
+    {
+      pluginAdvisedLua =
+        let
+          op =
+            acc: normalizedPlugin:
+            acc
+            ++ lib.optional (
+              normalizedPlugin.plugin.passthru ? initLua
+            ) normalizedPlugin.plugin.passthru.initLua;
+        in
+        lib.foldl' op [ ] pluginsNormalized;
+
+      runtimeDeps =
+        let
+          op = acc: normalizedPlugin: acc ++ normalizedPlugin.plugin.runtimeDeps or [ ];
+        in
+        lib.foldl' op [ ] pluginsNormalized;
+
+      userPluginViml = userPluginConfigs.viml or null;
+
+      inherit userPluginConfigs;
+
+      pluginPython3Packages = map (plugin: plugin.python3Dependencies or (_: [ ])) pluginsNormalized;
+
+      luaDependencies =
+        let
+          op = acc: p: acc ++ (p.plugin.requiredLuaModules or [ ]);
+        in
+        lib.foldl' op [ ] pluginsNormalized;
+    };
+}
diff --git a/pkgs/by-name/ne/neovim/ruby_provider/Gemfile b/pkgs/by-name/ne/neovim/ruby_provider/Gemfile
new file mode 100644
index 000000000000..e59d0636aacc
--- /dev/null
+++ b/pkgs/by-name/ne/neovim/ruby_provider/Gemfile
@@ -0,0 +1,4 @@
+source 'https://rubygems.org'
+
+gem 'neovim'
+gem 'logger'
diff --git a/pkgs/by-name/ne/neovim/ruby_provider/Gemfile.lock b/pkgs/by-name/ne/neovim/ruby_provider/Gemfile.lock
new file mode 100644
index 000000000000..ad005030b00e
--- /dev/null
+++ b/pkgs/by-name/ne/neovim/ruby_provider/Gemfile.lock
@@ -0,0 +1,19 @@
+GEM
+  remote: https://rubygems.org/
+  specs:
+    logger (1.6.1)
+    msgpack (1.7.5)
+    multi_json (1.15.0)
+    neovim (0.10.0)
+      msgpack (~> 1.1)
+      multi_json (~> 1.0)
+
+PLATFORMS
+  ruby
+
+DEPENDENCIES
+  logger
+  neovim
+
+BUNDLED WITH
+   2.5.16
diff --git a/pkgs/by-name/ne/neovim/ruby_provider/gemset.nix b/pkgs/by-name/ne/neovim/ruby_provider/gemset.nix
new file mode 100644
index 000000000000..f19ac51e9d55
--- /dev/null
+++ b/pkgs/by-name/ne/neovim/ruby_provider/gemset.nix
@@ -0,0 +1,46 @@
+{
+  logger = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0lwncq2rf8gm79g2rcnnyzs26ma1f4wnfjm6gs4zf2wlsdz5in9s";
+      type = "gem";
+    };
+    version = "1.6.1";
+  };
+  msgpack = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "1a5fsgchkpcca4wf3pipbb2jbj523l7fbaq37j10cr0yymwlkc7z";
+      type = "gem";
+    };
+    version = "1.7.5";
+  };
+  multi_json = {
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "sha256-H9BBOLbkqQAX6NG4BMA5AxOZhm/z+6u3girqNnx4YV0=";
+      type = "gem";
+    };
+    version = "1.15.0";
+  };
+  neovim = {
+    dependencies = [
+      "msgpack"
+      "multi_json"
+    ];
+    groups = [ "default" ];
+    platforms = [ ];
+    source = {
+      remotes = [ "https://rubygems.org" ];
+      sha256 = "0gl34rriwwmj6p1s6ms0b311wmqaqiyc510svq31283jk0kp0qcd";
+      type = "gem";
+    };
+    version = "0.10.0";
+  };
+}
diff --git a/pkgs/by-name/ne/neovim/tests/default.nix b/pkgs/by-name/ne/neovim/tests/default.nix
new file mode 100644
index 000000000000..d867a4d87985
--- /dev/null
+++ b/pkgs/by-name/ne/neovim/tests/default.nix
@@ -0,0 +1,582 @@
+/*
+  run tests with `nix-build -A neovim.tests`
+
+  The attrset exposes both the wrapped neovim and the associated test for easier debugging
+
+  Here are some common neovim flags used in the tests:
+  -e runs neovim in `:h Ex-mode` which returns an exit code != 0 when hitting an error
+  -i NONE  gets rid of shada warnings
+*/
+{
+  vimUtils,
+  neovimUtils,
+  writeText,
+  neovim,
+  vimPlugins,
+  wrapNeovimUnstable,
+  neovim-unwrapped,
+  fetchFromGitLab,
+  runCommandLocal,
+  testers,
+  pkgs,
+}:
+let
+  plugins = with vimPlugins; [
+    {
+      plugin = vim-obsession;
+      config = ''
+        map <Leader>$ <Cmd>Obsession<CR>
+      '';
+    }
+    {
+      plugin = vim-obsession;
+      type = "lua";
+      config = ''
+        -- this is a comment
+        vim.g.nixpkgs_test_value = 42
+      '';
+    }
+  ];
+
+  packagesWithSingleLineConfigs = with vimPlugins; [
+    {
+      plugin = vim-obsession;
+      config = "map <Leader>$ <Cmd>Obsession<CR>";
+    }
+    {
+      plugin = trouble-nvim;
+      config = ''" placeholder config'';
+    }
+  ];
+
+  nvim-with-luasnip = wrapNeovim2 "-with-luasnip" {
+    plugins = [
+      {
+        plugin = vimPlugins.luasnip;
+      }
+    ];
+  };
+
+  # build should fail with a wrong
+  nvim-run-failing-check =
+    (wrapNeovimUnstable neovim-unwrapped {
+      luaRcContent = "this is an invalid lua statement to break the build";
+    }).overrideAttrs
+      {
+        doCheck = true;
+      };
+
+  wrapNeovim2 =
+    suffix: config:
+    wrapNeovimUnstable neovim-unwrapped (
+      config
+      // {
+        extraName = suffix;
+      }
+    );
+
+  nmt = fetchFromGitLab {
+    owner = "rycee";
+    repo = "nmt";
+    rev = "d2cc8c1042b1c2511f68f40e2790a8c0e29eeb42";
+    hash = "sha256-bGpNixbWoLSPIMOLxE6MaEX5Jn/XrnlMwA1agbrfbPo=";
+  };
+
+  /*
+    neovim-drv must be a wrapped neovim
+    - exposes lua config in $luarcGeneric
+    - exposes vim config in $vimrcGeneric
+  */
+
+  runTest =
+    neovim-drv: buildCommand:
+    runCommandLocal "test-${neovim-drv.name}"
+      {
+        meta.platforms = neovim-drv.meta.platforms;
+      }
+      (
+        ''
+          export PATH="${neovim-drv}/bin:$PATH"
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
+
+  nvim_with_rocks_nvim = (
+    wrapNeovimUnstable neovim-unwrapped {
+      extraName = "with-rocks-nvim";
+      wrapperArgs = "--set NVIM_APPNAME test-rocks-nvim";
+      plugins = [ vimPlugins.rocks-nvim ];
+    }
+  );
+in
+pkgs.lib.recurseIntoAttrs rec {
+
+  inherit nmt;
+
+  failed_check = testers.testBuildFailure nvim-run-failing-check;
+
+  vim_empty_config = vimUtils.vimrcFile {
+    beforePlugins = "";
+    customRC = "";
+  };
+
+  ### neovim tests
+  ##################
+  nvim_with_plugins = wrapNeovim2 "-with-plugins" {
+    inherit plugins;
+    neovimRcContent = ''
+      " just a comment
+    '';
+  };
+
+  nvim_singlelines = wrapNeovim2 "-single-lines" {
+    plugins = packagesWithSingleLineConfigs;
+    neovimRcContent = ''
+      " just a comment
+    '';
+  };
+
+  # test that passthru.initRc hasn't changed
+  passthruInitRc = runTest nvim_singlelines ''
+    INITRC=${
+      pkgs.writeTextFile {
+        name = "initrc";
+        text = nvim_singlelines.passthru.initRc;
+      }
+    }
+    assertFileContent \
+      $INITRC \
+      "${./init-single-lines.vim}"
+  '';
+
+  # test single line concatenation
+  singlelinesconfig = runTest nvim_singlelines ''
+    assertFileContains \
+      "$luarcGeneric" \
+      "vim.cmd.source \"/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-init.vim"
+    assertFileContent \
+      "$vimrcGeneric" \
+      "${./init-single-lines.vim}"
+  '';
+
+  nvim_via_override = neovim.override {
+    extraName = "-via-override";
+    configure = {
+      packages.foo.start = [ vimPlugins.ale ];
+      customRC = ''
+        :help ale
+      '';
+    };
+  };
+
+  nvim_with_aliases = neovim.override {
+    extraName = "-with-aliases";
+    vimAlias = true;
+    viAlias = true;
+  };
+
+  # test it still works with vim-plug
+  nvim_with_plug = neovim.override {
+    extraName = "-with-plug";
+    configure.packages.plugins = with pkgs.vimPlugins; {
+      start = [
+        (base16-vim.overrideAttrs (old: {
+          pname = old.pname + "-unique-for-tests-please-dont-use";
+        }))
+      ];
+    };
+    configure.customRC = ''
+      color base16-tomorrow-night
+      set background=dark
+    '';
+  };
+
+  run_nvim_with_plug = runTest nvim_with_plug ''
+    ${nvim_with_plug}/bin/nvim -V3log.txt -i NONE -c 'color base16-tomorrow-night'  +quit! -e
+  '';
+
+  nvim_with_autoconfigure = pkgs.neovim.override {
+    configure = {
+      packages.myPlugins.start = [
+        vimPlugins.unicode-vim
+        vimPlugins.fzf-hoogle-vim
+      ];
+    };
+    autoconfigure = true;
+  };
+
+  nvim_with_runtimeDeps = pkgs.neovim.override {
+    configure = {
+      packages.myPlugins.start = [
+        pkgs.vimPlugins.hex-nvim
+      ];
+    };
+    autowrapRuntimeDeps = true;
+  };
+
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
+    in
+
+    neovim.override {
+      extraName = "-with-ftplugin";
+      configure.packages.plugins = {
+        start = [
+          texFtplugin
+        ];
+      };
+    };
+
+  nvim_with_no_pname_plugin = neovim.override {
+    extraName = "-with-no-pname-plugin";
+    configure.packages.plugins = {
+      start = [
+        vimPlugins.corePlugins
+      ];
+    };
+  };
+
+  # regression test that ftplugin files from plugins are loaded before the ftplugin
+  # files from $VIMRUNTIME
+  run_nvim_with_ftplugin = runTest nvim_with_ftplugin ''
+    echo '\documentclass{article}' > main.tex
+
+    ${nvim_with_ftplugin}/bin/nvim -i NONE -V3log.txt main.tex -c "set ft?" -c quit
+    ls -l $TMPDIR
+    # check the saved value b:did_ftplugin then our plugin has been loaded instead of neovim's
+    result="$(cat plugin_was_loaded_too_late)"
+    echo $result
+    [ "$result" = 0 ]
+  '';
+
+  run_nvim_with_no_pname_plugin = runTest nvim_with_no_pname_plugin ''
+    ${nvim_with_no_pname_plugin}/bin/nvim -i NONE -e --headless +quit
+  '';
+
+  # Generate a neovim wrapper with only a init.lua and no init.vim file
+  nvim_with_only_init_lua = wrapNeovim2 "-only-lua-init-file" {
+    luaRcContent = "-- some text";
+  };
+
+  # check that we do not generate an init.vim file if it is not needed
+  no_init_vim_file = runTest nvim_with_only_init_lua ''
+    ${nvim_with_only_init_lua}/bin/nvim -i NONE -e --headless -c 'if len(getscriptinfo({"name":"init.vim"})) == 0 | quit | else | cquit | fi'
+    # This does now work because the lua file is sourced via loadfile() which
+    # does not add the file name to :scriptnames and getscriptinfo().
+    #${nvim_with_only_init_lua}/bin/nvim -i NONE -e --headless -c 'if len(getscriptinfo({"name":"init.lua"})) == 1 | quit | else | cquit | fi'
+
+    assertFileRegex ${nvim_with_only_init_lua}/bin/nvim 'VIMINIT=.*init.lua'
+  '';
+
+  # check that the vim-doc hook correctly generates the tag
+  # we know for a fact packer has a doc folder
+  checkForTags = vimPlugins.packer-nvim.overrideAttrs (oldAttrs: {
+    doInstallCheck = true;
+    installCheckPhase = ''
+      [ -f $out/doc/tags ]
+    '';
+  });
+
+  # check that the vim-doc hook correctly generates the tag
+  # for neovim packages from luaPackages
+  # we know for a fact gitsigns-nvim has a doc folder and comes from luaPackages
+  checkForTagsLuaPackages = vimPlugins.gitsigns-nvim.overrideAttrs (oldAttrs: {
+    doInstallCheck = true;
+    installCheckPhase = ''
+      [ -f $out/doc/tags ]
+    '';
+  });
+
+  nvim_with_gitsigns_plugin = neovim.override {
+    extraName = "-with-gitsigns-plugin";
+    configure.packages.plugins = {
+      start = [
+        vimPlugins.gitsigns-nvim
+      ];
+    };
+  };
+
+  checkHelpLuaPackages = runTest nvim_with_gitsigns_plugin ''
+    ${nvim_with_gitsigns_plugin}/bin/nvim -i NONE -c 'help gitsigns' +quitall! -e
+  '';
+
+  # nixpkgs should detect that no wrapping is necessary
+  nvimShouldntWrap = wrapNeovim2 "-should-not-wrap" { };
+
+  # this will generate a neovimRc content but we disable wrapping
+  nvimDontWrap = wrapNeovim2 "-forced-nowrap" {
+    wrapRc = false;
+    neovimRcContent = ''
+      " this shouldn't trigger the creation of an init.vim
+    '';
+  };
+
+  force-nowrap = runTest nvimDontWrap ''
+    ! grep -F -- ' -u' ${nvimDontWrap}/bin/nvim
+  '';
+
+  nvim_via_override-test = runTest nvim_via_override ''
+    assertFileContent \
+      "$vimrcGeneric" \
+      "${./init-override.vim}"
+  '';
+
+  checkAliases = runTest nvim_with_aliases ''
+    folder=${nvim_with_aliases}/bin
+    assertFileIsExecutable "$folder/vi"
+    assertFileIsExecutable "$folder/vim"
+  '';
+
+  # having no RC generated should autodisable init.vim wrapping
+  nvim_autowrap = runTest nvim_via_override ''
+    ! grep ${nvimShouldntWrap}/bin/nvim
+  '';
+
+  # system remote plugin manifest should be generated, deoplete should be usable
+  # without the user having to do `UpdateRemotePlugins`. To test, launch neovim
+  # and do `:call deoplete#enable()`. It will print an error if the remote
+  # plugin is not registered.
+  test_nvim_with_remote_plugin = neovim.override {
+    extraName = "-remote";
+    configure.packages.foo.start = with vimPlugins; [ deoplete-nvim ];
+  };
+
+  nvimWithLuaPackages = wrapNeovim2 "-with-lua-packages" {
+    extraLuaPackages = ps: [ ps.mpack ];
+    luaRcContent = ''
+      require("mpack")
+    '';
+  };
+
+  nvim_with_lua_packages = runTest nvimWithLuaPackages ''
+    ${nvimWithLuaPackages}/bin/nvim -V3log.txt -i NONE --noplugin +quitall! -e
+  '';
+
+  # nixpkgs should install optional packages in the opt folder
+  nvim_with_opt_plugin = neovim.override {
+    extraName = "-with-opt-plugin";
+    configure.packages.opt-plugins = with pkgs.vimPlugins; {
+      opt = [
+        (dashboard-nvim.overrideAttrs (old: {
+          pname = old.pname + "-unique-for-tests-please-dont-use-opt";
+        }))
+      ];
+    };
+    configure.customRC = ''
+      " Load all autoloaded plugins
+      packloadall
+
+      " Try to run Dashboard, and throw if it succeeds
+      try
+        Dashboard
+        echo "Dashboard found, throwing error"
+        cquit 1
+      catch /^Vim\%((\a\+)\)\=:E492/
+        echo "Dashboard not found"
+      endtry
+
+      " Load Dashboard as an optional
+      packadd dashboard-nvim-unique-for-tests-please-dont-use-opt
+
+      " Try to run Dashboard again, and throw if it fails
+      let res = exists(':Dashboard')
+      if res == 0
+        echo "Dashboard not found, throwing error"
+        cquit 1
+      endif
+      cquit 0
+    '';
+  };
+
+  run_nvim_with_opt_plugin = runTest nvim_with_opt_plugin ''
+    ${nvim_with_opt_plugin}/bin/nvim -i NONE +quit! -e
+  '';
+
+  autoconfigure = runTest nvim_with_autoconfigure ''
+    assertFileContains \
+      "$luarc" \
+      '${vimPlugins.unicode-vim.passthru.initLua}'
+  '';
+
+  autowrap_runtime_deps = runTest nvim_with_runtimeDeps ''
+    assertFileContains \
+      "${nvim_with_runtimeDeps}/bin/nvim" \
+      '${pkgs.xxd}/bin'
+  '';
+
+  inherit nvim-with-luasnip;
+  # check that bringing in one plugin with lua deps makes those deps visible from wrapper
+  # for instance luasnip has a dependency on jsregexp
+  can_require_transitive_deps = runTest nvim-with-luasnip ''
+    nvim --headless -i NONE -c "lua require'jsregexp'" -e +quitall!
+  '';
+
+  inherit nvim_with_rocks_nvim;
+  rocks_install_plenary = runTest nvim_with_rocks_nvim ''
+    nvim -V3rocks-log.txt -i NONE +'Rocks install plenary.nvim' +quit! -e
+  '';
+
+  can_load_lua_config = runTest nvim_with_plugins ''
+    if ! nvim --headless -V3lua-config-log.txt -i NONE -c 'lua if vim.g.nixpkgs_test_value ~= 42 then os.exit(42) end' +quit! -e; then
+      echo "Failed to find plugin config"
+      exit 1
+    fi
+  '';
+
+  inherit (vimPlugins) corePlugins;
+
+  nvim_require_check_lua_module =
+    let
+      inherit (neovim-unwrapped.lua.pkgs) luaexpat luassert;
+    in
+    vimUtils.buildVimPlugin {
+      pname = "neovim-require-check-lua-module-test";
+      version = "0";
+      src = runCommandLocal "neovim-require-check-lua-module-src" { } ''
+        mkdir -p "$out/lua/require-check-luamods"
+        mkdir -p "$out/plugin"
+        cat > "$out/plugin/require-check-luamods.vim" <<'EOF'
+        let g:require_check_luamods_plugin_loaded = 1
+        EOF
+        cat > "$out/lua/require-check-luamods/init.lua" <<'EOF'
+        if vim.g.require_check_luamods_plugin_loaded ~= 1 then
+          error("plugin script was not sourced")
+        end
+        -- lxp: direct C dependency from luaexpat (package.cpath)
+        require("lxp")
+        -- say: transitive dependency of luassert (package.path closure)
+        require("say")
+        return {}
+        EOF
+      '';
+      requiredLuaModules = [
+        luaexpat
+        luassert
+      ];
+    };
+
+  nvim_require_check_passthru_lua_module =
+    let
+      inherit (neovim-unwrapped.lua.pkgs) luassert;
+    in
+    vimUtils.buildVimPlugin {
+      pname = "neovim-require-check-passthru-lua-module-test";
+      version = "0";
+      src = runCommandLocal "neovim-require-check-passthru-lua-module-src" { } ''
+        mkdir -p "$out/lua/require-check-passthru-luamods"
+        cat > "$out/lua/require-check-passthru-luamods/init.lua" <<'EOF'
+        require("say")
+        return {}
+        EOF
+      '';
+      passthru.requiredLuaModules = [ luassert ];
+    };
+
+  nvim_require_check_neovim_plugin =
+    let
+      luaPkg = neovim-unwrapped.lua.pkgs.buildLuarocksPackage {
+        pname = "neovim-require-check-fails";
+        version = "0.0.1-1";
+        src = runCommandLocal "neovim-require-check-fails-src" { } ''
+          mkdir -p "$out"
+          cat > "$out/neovim-require-check-fails-0.0.1-1.rockspec" <<'EOF'
+          package = "neovim-require-check-fails"
+          version = "0.0.1-1"
+          source = {
+            url = "."
+          }
+          build = {
+            type = "none"
+          }
+          EOF
+        '';
+      };
+    in
+    testers.testBuildFailure (
+      neovimUtils.buildNeovimPlugin {
+        luaAttr = luaPkg;
+        doCheck = true;
+        postInstall = ''
+          mkdir -p "$out/lua"
+          cat > "$out/lua/require_check_fails.lua" <<'EOF'
+          error("neovimRequireCheckHook required installed module")
+          EOF
+        '';
+      }
+    );
+
+  nvim_require_check_ignores_test_modules = vimUtils.buildVimPlugin {
+    pname = "neovim-require-check-ignores-test-modules";
+    version = "0";
+    src = runCommandLocal "neovim-require-check-ignores-test-modules-src" { } ''
+      mkdir -p \
+        "$out/lua/require-check-ignores"/{debug,script,scripts,test,tests,spec,_meta} \
+        "$out/lua/require-check-ignores"
+      cat > "$out/lua/require-check-ignores/init.lua" <<'EOF'
+      return {}
+      EOF
+      for dir in debug script scripts test tests spec _meta; do
+        cat > "$out/lua/require-check-ignores/$dir/failing.lua" <<EOF
+      error("excluded $dir directory was required")
+      EOF
+      done
+      cat > "$out/lua/require-check-ignores/failing_meta.lua" <<'EOF'
+      error("excluded _meta module was required")
+      EOF
+      cat > "$out/lua/require-check-ignores/failing_spec.lua" <<'EOF'
+      error("excluded _spec module was required")
+      EOF
+      cat > "$out/lua/require-check-ignores/failing.spec.lua" <<'EOF'
+      error("excluded .spec module was required")
+      EOF
+      cat > "$out/lua/require-check-ignores/failing.test.lua" <<'EOF'
+      error("excluded .test module was required")
+      EOF
+      cat > "$out/lua/require-check-ignores/meta.lua" <<'EOF'
+      error("excluded meta module was required")
+      EOF
+    '';
+  };
+
+  nvim_require_check_rtp_no_duplicate = vimUtils.buildVimPlugin {
+    pname = "neovim-require-check-rtp-no-duplicate-test";
+    version = "0";
+    src = runCommandLocal "neovim-require-check-rtp-no-duplicate-src" { } ''
+      mkdir -p "$out/lua/require-check-rtp-dedup"
+      cat > "$out/lua/require-check-rtp-dedup/init.lua" <<'EOF'
+      local target = "lua/require-check-rtp-dedup/init.lua"
+      local matches = vim.api.nvim_get_runtime_file(target, true)
+      if #matches ~= 1 then
+        error(
+          ("expected plugin on runtimepath exactly once, found %d:\n%s"):format(
+            #matches,
+            table.concat(matches, "\n")
+          )
+        )
+      end
+      return {}
+      EOF
+    '';
+  };
+}
diff --git a/pkgs/by-name/ne/neovim/tests/init-override.vim b/pkgs/by-name/ne/neovim/tests/init-override.vim
new file mode 100644
index 000000000000..04ee66760185
--- /dev/null
+++ b/pkgs/by-name/ne/neovim/tests/init-override.vim
@@ -0,0 +1 @@
+:help ale
diff --git a/pkgs/by-name/ne/neovim/tests/init-single-lines.vim b/pkgs/by-name/ne/neovim/tests/init-single-lines.vim
new file mode 100644
index 000000000000..7b4df7787614
--- /dev/null
+++ b/pkgs/by-name/ne/neovim/tests/init-single-lines.vim
@@ -0,0 +1,3 @@
+map <Leader>$ <Cmd>Obsession<CR>
+" placeholder config
+" just a comment
diff --git a/pkgs/by-name/ne/neovim/to-nvim-treesitter-grammar.sh b/pkgs/by-name/ne/neovim/to-nvim-treesitter-grammar.sh
new file mode 100644
index 000000000000..abe16c805309
--- /dev/null
+++ b/pkgs/by-name/ne/neovim/to-nvim-treesitter-grammar.sh
@@ -0,0 +1,40 @@
+echo "Sourcing to-nvim-treesitter-grammar.sh"
+
+toNvimTreesitterGrammar() {
+    echo "Executing toNvimTreesitterGrammar"
+
+    mkdir -p "$out/parser"
+    if [ -e "$origGrammar/parser.wasm" ]; then
+        ln -s "$origGrammar/parser.wasm" "$out/parser/$grammarName.wasm"
+    else
+        ln -s "$origGrammar/parser" "$out/parser/$grammarName.so"
+    fi
+
+    if [ "$installQueries" != 1 ]; then
+        echo "Installing queries is disabled: installQueries=$installQueries"
+        return
+    fi
+
+    echo "Installing queries for $grammarName"
+
+    mkdir -p "$out/queries/$grammarName"
+    if [ -d "$origGrammar/queries/$grammarName" ]; then
+        echo "Moving queries from neovim queries dir"
+        for file in "$origGrammar/queries/$grammarName/"*; do
+            ln -s "$file" "$out/queries/$grammarName/$(basename "$file")"
+        done
+    else
+        if [ -d "$origGrammar/queries" ]; then
+            echo "Moving queries from standard queries dir"
+
+            for file in "$origGrammar/queries/"*; do
+                ln -s "$file" "$out/queries/$grammarName/$(basename "$file")"
+            done
+        else
+            echo "Missing queries for $grammarName"
+        fi
+    fi
+}
+
+echo "Using toNvimTreesitterGrammar"
+preDistPhases+=" toNvimTreesitterGrammar"
diff --git a/pkgs/by-name/ne/neovim/utils.nix b/pkgs/by-name/ne/neovim/utils.nix
new file mode 100644
index 000000000000..8b60e8267f75
--- /dev/null
+++ b/pkgs/by-name/ne/neovim/utils.nix
@@ -0,0 +1,384 @@
+{
+  lib,
+  stdenv,
+  makeSetupHook,
+  callPackage,
+  config,
+  vimUtils,
+  vimPlugins,
+  neovim-unwrapped,
+  lua5_1,
+  wrapNeovimUnstable,
+}:
+let
+  lua = lua5_1;
+
+  inherit (vimUtils) toVimPlugin;
+
+  /*
+    transform all plugins into an attrset
+    { optional = bool; plugin = package; }
+  */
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
+
+  /**
+    accepts a list of normalized plugins and convert them into a vim package
+
+    # Type
+
+    ```
+    normalizedPluginsToVimPackage :: [AttrSet] -> AttrSet
+    ```
+
+    # Examples
+    :::{.example}
+
+    ```nix
+    normalizedPluginsToVimPackage [ { plugin = vim-fugitive; optional = false'} ]
+    => { start = [ vim-fugitive ]; opt = []; }
+    :::
+  */
+  normalizedPluginsToVimPackage =
+    normalizedPlugins:
+    let
+      pluginsPartitioned = lib.partition (x: x.optional == true) normalizedPlugins;
+    in
+    {
+      start = map (x: x.plugin) pluginsPartitioned.wrong;
+      opt = map (x: x.plugin) pluginsPartitioned.right;
+    };
+
+  /**
+    * Builds a vim package (see ':h packages') with additional info:
+    - the user lua configuration (specified by user)
+    - the advised and advised by nixpkgs in passthru.initLua)
+    - runtime dependencies (specified in plugins' "runtimeDeps")
+    - plugin dependencies (vim plugins, python deps)
+  */
+  makeVimPackageInfo =
+    # a list of neovim plugin derivations, for instance
+    #  [
+    #     {
+    #       plugin   = vimPlugins.grug-far-nvim;
+    #       config   = "let g:grug_far = { 'startInInsertMode': v:false }";
+    #       optional = false;
+    #     }
+    #     {
+    #       plugin = vimPlugins.far-vim;
+    #       type   = "lua";
+    #       config = "vim.g['far#source'] = 'rg'";
+    #     }
+    #     vimPlugins.vim-fugitive
+    #  ]
+    plugins:
+
+    let
+      neovimConfig =
+        structuredConfigure:
+        let
+          module = import ./plugin-submodule.nix;
+          # Generate init.vim configuration
+          cfg = (
+            lib.evalModules {
+              modules = [
+                module
+                structuredConfigure
+              ];
+            }
+          );
+        in
+        cfg.config;
+
+      checked_cfg = neovimConfig {
+        inherit plugins;
+        _file = "pkgs/applications/editors/neovim/plugin-submodule.nix";
+      };
+
+      pluginsNormalized = checked_cfg.plugins;
+
+      vimPackage = normalizedPluginsToVimPackage pluginsNormalized;
+
+    in
+    {
+
+      # viml config set by the user along with the plugin
+      inherit (checked_cfg)
+        userPluginViml # redefine via userPluginConfigs
+        runtimeDeps
+        pluginAdvisedLua
+        pluginPython3Packages
+        luaDependencies
+        userPluginConfigs
+        ;
+
+      # A Vim "package", see ':h packages'
+      # You most likely want to use vimPackage as follows:
+      #     packpathDirs.myNeovimPackages = vimPackage;
+      #     finalPackdir = neovimUtils.packDir packpathDirs;
+      inherit vimPackage;
+
+    };
+
+  /*
+    returns everything needed for the caller to wrap its own neovim:
+    - the generated content of the future init.vim
+    - the arguments to wrap neovim with
+    The caller is responsible for writing the init.vim and adding it to the wrapped
+    arguments (["-u" writeText "init.vim" GENERATEDRC)]).
+    This makes it possible to write the config anywhere: on a per-project basis
+    .nvimrc or in $XDG_CONFIG_HOME/nvim/init.vim to avoid sideeffects.
+    Indeed, note that wrapping with `-u init.vim` has sideeffects like .nvimrc won't be loaded
+    anymore, $MYVIMRC won't be set etc
+  */
+  makeNeovimConfig =
+    {
+      customRC ? "",
+      customLuaRC ? "",
+      # the function you would have passed to lua.withPackages
+      extraLuaPackages ? (_: [ ]),
+      ...
+    }@attrs:
+    let
+      luaEnv = neovim-unwrapped.lua.withPackages extraLuaPackages;
+    in
+    lib.warn
+      "neovimUtils.makeNeovimConfig is deprecated. Use wrapNeovim or wrapNeovimUnstable directly."
+      (
+        attrs
+        // {
+          neovimRcContent = customRC;
+          luaRcContent =
+            if attrs ? luaRcContent then
+              lib.warn "makeNeovimConfig: luaRcContent parameter is deprecated. Please use customLuaRC instead." attrs.luaRcContent
+            else
+              customLuaRC;
+          wrapperArgs = lib.optionals (luaEnv != null) [
+            "--prefix"
+            "LUA_PATH"
+            ";"
+            (neovim-unwrapped.lua.pkgs.luaLib.genLuaPathAbsStr luaEnv)
+            "--prefix"
+            "LUA_CPATH"
+            ";"
+            (neovim-unwrapped.lua.pkgs.luaLib.genLuaCPathAbsStr luaEnv)
+          ];
+        }
+      );
+
+  # to keep backwards compatibility for people using neovim.override
+  legacyWrapper =
+    neovim:
+    {
+      extraMakeWrapperArgs ? "",
+      configure ? { },
+      ...
+    }@attrs:
+    let
+
+      # we convert from the old configure.format to
+      plugins =
+        if builtins.hasAttr "plug" configure then
+          throw "The neovim legacy wrapper doesn't support configure.plug anymore, please setup your plugins via 'configure.packages' instead"
+        else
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
+
+    in
+    wrapNeovimUnstable neovim (
+      attrs
+      // {
+        neovimRcContent = configure.customRC or "";
+        luaRcContent = configure.customLuaRC or "";
+        inherit plugins;
+
+        wrapperArgs = lib.escapeShellArgs (attrs.wrapperArgs or [ ]) + " " + extraMakeWrapperArgs;
+
+        wrapRc = configure != { };
+        legacyWrapper = true;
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
+      withPython3 ? false,
+      withNodeJs ? false,
+      withRuby ? false,
+      # Perl is problematic https://github.com/NixOS/nixpkgs/issues/132368
+      withPerl ? false,
+
+      # so that we can pass the full neovim config while ignoring it
+      ...
+    }:
+    let
+      hostprog_check_table = {
+        node = withNodeJs;
+        python = false;
+        python3 = withPython3;
+        ruby = withRuby;
+        perl = withPerl;
+      };
+
+      genProviderCommand =
+        prog: withProg:
+        if withProg then
+          "vim.g.${prog}_host_prog='${placeholder "out"}/bin/nvim-${prog}'"
+        else
+          "vim.g.loaded_${prog}_provider=0";
+
+      hostProviderLua = lib.mapAttrsToList genProviderCommand hostprog_check_table;
+    in
+    lib.concatStringsSep ";" hostProviderLua;
+
+  /*
+    Converts a lua package into a neovim plugin.
+    Does so by installing the lua package with a flat hierarchy of folders
+  */
+  buildNeovimPlugin = callPackage ./build-neovim-plugin.nix {
+    inherit (vimUtils) toVimPlugin;
+    inherit lua;
+  };
+
+  toGrammarName = lib.flip lib.pipe [
+    lib.getName
+
+    # added in buildGrammar
+    (lib.removeSuffix "-grammar")
+
+    # grammars from tree-sitter.builtGrammars
+    (lib.removePrefix "tree-sitter-")
+    (lib.replaceStrings [ "-" ] [ "_" ])
+  ];
+
+  nvimGrammars = lib.mapAttrsToList (
+    name: value:
+    value.origGrammar
+      or (throw "additions to `pkgs.vimPlugins.nvim-treesitter.grammarPlugins` set should be passed through `pkgs.neovimUtils.grammarToPlugin` first")
+  ) vimPlugins.nvim-treesitter.grammarPlugins;
+
+  isNvimGrammar = x: builtins.elem x nvimGrammars;
+
+  toNvimTreesitterGrammar = makeSetupHook {
+    name = "to-nvim-treesitter-grammar";
+    meta.license = lib.licenses.mit;
+  } ./to-nvim-treesitter-grammar.sh;
+
+  grammarToPlugin =
+    grammar:
+    # If the grammar has already been processed by this function, return it as-is.
+    # This makes the function idempotent and prevents double-wrapping which mangles
+    # the names of the generated parser files.
+    if grammar ? origGrammar then
+      grammar
+    else
+      let
+        name = toGrammarName grammar;
+      in
+
+      (toVimPlugin (
+        stdenv.mkDerivation (finalAttrs: {
+          pname = "nvim-treesitter-grammar-${name}";
+          inherit (grammar) version;
+
+          origGrammar = grammar;
+          grammarName = name;
+
+          # Queries for nvim-treesitter's (not just tree-sitter's) officially
+          # supported languages are bundled with nvim-treesitter
+          # Queries from repositories for such languages are incompatible
+          # with nvim's implementation of treesitter.
+          #
+          # We try our best effort to only include queries for niche languages
+          # (there are grammars for them in nixpkgs, but they're in
+          # `tree-sitter-grammars.tree-sitter-*`; `vimPlugins.nvim-treesitter-parsers.*`
+          # only includes officially supported languages)
+          #
+          # To use grammar for a niche language, users usually do:
+          #   packages.all.start = with final.vimPlugins; [
+          #     (pkgs.neovimUtils.grammarToPlugin pkgs.tree-sitter-grammars.tree-sitter-LANG)
+          #   ]
+          #
+          # See also https://github.com/NixOS/nixpkgs/pull/344849#issuecomment-2381447839
+          installQueries = !isNvimGrammar grammar;
+
+          dontUnpack = true;
+          __structuredAttrs = true;
+
+          nativeBuildInputs = [ toNvimTreesitterGrammar ];
+
+          passthru = grammar.passthru or { } // {
+            isTreesitterGrammar = true;
+          };
+
+          meta = {
+            platforms = lib.platforms.all;
+          }
+          // grammar.meta;
+        })
+      ));
+
+  /*
+    Fork of vimUtils.packDir that additionally generates a propagated-build-inputs-file that
+    can be used by the lua hooks to generate a proper LUA_PATH
+
+    Generates a packpath folder as expected by vim
+       Example:
+       packDir ( {myVimPackage = { start = [ vimPlugins.vim-fugitive ]; opt = []; }; })
+       => "/nix/store/xxxxx-pack-dir"
+  */
+  packDir =
+    packages:
+    let
+      rawPackDir = vimUtils.packDir packages;
+    in
+    rawPackDir.override {
+      postBuild = ''
+        mkdir $out/nix-support
+        for i in $(find -L $out -name propagated-build-inputs ); do
+          cat "$i" >> $out/nix-support/propagated-build-inputs
+        done
+      '';
+    };
+
+in
+{
+  inherit makeNeovimConfig;
+  inherit makeVimPackageInfo;
+  inherit generateProviderRc;
+  inherit legacyWrapper;
+  inherit grammarToPlugin;
+  inherit packDir;
+  inherit normalizePlugins normalizedPluginsToVimPackage;
+
+  inherit buildNeovimPlugin;
+}
+// lib.optionalAttrs config.allowAliases {
+  buildNeovimPluginFrom2Nix = throw "buildNeovimPluginFrom2Nix was renamed to buildNeovimPlugin" buildNeovimPlugin; # converted to throw on 2025-12-30
+}
diff --git a/pkgs/by-name/ne/neovim/wrapper.nix b/pkgs/by-name/ne/neovim/wrapper.nix
new file mode 100644
index 000000000000..9c66c701a6f3
--- /dev/null
+++ b/pkgs/by-name/ne/neovim/wrapper.nix
@@ -0,0 +1,487 @@
+{
+  stdenv,
+  lib,
+  wayland,
+  makeWrapper,
+  bundlerEnv,
+  wl-clipboard,
+  ruby,
+  nodejs,
+  writeText,
+  neovim-node-client,
+  python3,
+  callPackage,
+  neovimUtils,
+  perl,
+  lndir,
+  runCommand,
+}:
+
+neovim-unwrapped:
+
+let
+  # inherit interpreter from neovim
+  lua = neovim-unwrapped.lua;
+
+  /**
+    Build a wrapped Neovim with built-in configuration.
+
+    This is a lower-level alternative to wrapNeovim conceived to handle more
+    usecases when wrapping neovim. The interface is being actively worked on so
+    expect breakage. use `wrapNeovim` instead if you want a stable alternative
+
+    # Inputs
+    `attrs`
+    : Configuration for the wrapped Neovim application. See properties below.
+
+    # Configuration Properties
+    `extraName` (defaults to `""`)
+
+    `autoconfigure` (defaults to `true`)
+    : Certain plugins need a custom configuration (available in passthru.initLua) to work with nix. If true, the wrapper automatically appends those snippets when necessary
+
+    `autowrapRuntimeDeps` (defaults to `true`)
+    : Append to PATH runtime deps of plugins
+
+    `wrapperArgs` (defaults to `[ ]`)
+    : Should contain all args but the binary. Can be either a string or list
+
+    `withPython2` (defaults to `false`)
+
+    `withPython3` (defaults to `false`)
+
+    `extraPython3Packages` (defaults to `(_: [ ])`)
+    : The function you would have passed to python3.withPackages
+
+    `waylandSupport` (defaults to `lib.meta.availableOn stdenv.hostPlatform wayland`)
+
+    `withNodeJs` (defaults to `false`)
+
+    `withPerl` (defaults to `false`)
+
+    `withRuby` (defaults to `false`)
+
+    `vimAlias` (defaults to `false`)
+    : Whether to create symlinks in $out/bin/vi(m) -> $out/bin/nvim
+
+    `viAlias` (defaults to `false`)
+
+    `wrapRc` (defaults to `true`)
+    : It sets the VIMINIT environment variable to "lua dofile('${customRc}')"
+      set to false if you want to control where to save the generated config
+      (e.g., in ~/.config/init.vim or project/.nvimrc)
+
+    `neovimRcContent` (defaults to `null`)
+    : `vimL` code that should be sourced as part of the generated init.lua file
+
+    `luaRcContent` (defaults to `""`)
+    : `lua` code to put into the generated init.lua file
+
+    `packpathDirs` (defaults to `null`)
+    : DEPRECATED: entry to load in packpath
+      use 'plugins' instead
+
+    `plugins` (defaults to `[ ]`)
+    : A list of neovim plugin derivations. See example below.
+
+    `extraLuaPackages` (defaults to `(_: [ ])`)
+    : The function you would have passed to lua.withPackages
+
+    # Examples
+    :::{.example #example-neovim-plugins}
+    ## `plugins` usage example
+    ```nix
+    {
+      plugins = [
+        {
+          plugin   = vimPlugins.grug-far-nvim;
+          config   = "let g:grug_far = { 'startInInsertMode': v:false }";
+          optional = false;
+        }
+        {
+          plugin = vimPlugins.far-vim;
+          type   = "lua";
+          config = "vim.g['far#source'] = 'rg'";
+        }
+        vimPlugins.vim-fugitive
+      ]
+    }
+    ```
+    :::
+  */
+  wrapper =
+    {
+      extraName ? "",
+      # certain plugins need a custom configuration (available in passthru.initLua)
+      # to work with nix.
+      # if true, the wrapper automatically appends those snippets when necessary
+      autoconfigure ? true,
+
+      # append to PATH runtime deps of plugins
+      autowrapRuntimeDeps ? true,
+
+      # should contain all args but the binary. Can be either a string or list
+      wrapperArgs ? [ ],
+      withPython2 ? false,
+      withPython3 ? false,
+      # the function you would have passed to python3.withPackages
+      extraPython3Packages ? (_: [ ]),
+
+      waylandSupport ? lib.meta.availableOn stdenv.hostPlatform wayland,
+      withNodeJs ? false,
+      withPerl ? false,
+      withRuby ? false,
+
+      # whether to create symlinks in $out/bin/vi(m) -> $out/bin/nvim
+      vimAlias ? false,
+      viAlias ? false,
+
+      # it sets the VIMINIT environment variable to "lua dofile('${customRc}')"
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
+      #    {
+      #      plugin   = vimPlugins.grug-far-nvim;
+      #      config   = "let g:grug_far = { 'startInInsertMode': v:false }";
+      #      optional = false;
+      #    }
+      #    {
+      #      plugin = vimPlugins.far-vim;
+      #      type   = "lua";
+      #      config = "vim.g['far#source'] = 'rg'";
+      #    }
+      #    vimPlugins.vim-fugitive
+      #  ]
+      plugins ? [ ],
+      # the function you would have passed to lua.withPackages
+      extraLuaPackages ? (_: [ ]),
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
+
+        rubyEnv = bundlerEnv {
+          name = "neovim-ruby-env";
+          gemdir = ./ruby_provider;
+          postBuild = ''
+            ln -sf ${ruby}/bin/* $out/bin
+          '';
+        };
+
+        # a limited RC script used only to generate the manifest for remote plugins
+        manifestRc = "";
+
+        # plugin-related information
+        vimPackageInfo = neovimUtils.makeVimPackageInfo finalAttrs.plugins;
+
+        # we call vimrcContent without 'packages' to avoid the init.vim generation
+        neovimRcContent' = lib.concatStringsSep "\n" (
+          lib.optional (vimPackageInfo.userPluginConfigs.viml or "" != "") (
+            vimPackageInfo.userPluginConfigs.viml
+          )
+          ++ (lib.optional (neovimRcContent != null) neovimRcContent)
+        );
+
+        packpathDirs.myNeovimPackages = vimPackageInfo.vimPackage;
+        finalPackdir = neovimUtils.packDir packpathDirs;
+
+        luaDeps = extraLuaPackages lua.pkgs ++ vimPackageInfo.luaDependencies;
+
+        luaPathLuaRc =
+          let
+            luaEnv = lua.withPackages (_: luaDeps);
+
+            # getLuaPath / getLuaCPath are not interpreter dependant at the moment and might thus cause
+            # errors between luajit/Puc lua
+            generatedLuaPath = lua.pkgs.getLuaPath luaEnv;
+            generatedLuaCPath = lua.pkgs.getLuaCPath luaEnv;
+          in
+          ''
+            package.path = "${generatedLuaPath}".. ";" .. package.path
+            package.cpath = "${generatedLuaCPath}".. ";" .. package.cpath
+          '';
+
+        rcContent = lib.concatStringsSep "\n" (
+          lib.optional (luaDeps != [ ]) luaPathLuaRc
+          ++ [ providerLuaRc ]
+          ++ lib.optional (luaRcContent != "") luaRcContent
+          ++ lib.optional (
+            vimPackageInfo.userPluginConfigs.lua or "" != ""
+          ) vimPackageInfo.userPluginConfigs.lua
+          ++ lib.optional (neovimRcContent' != "") ''
+            vim.cmd.source "${writeText "init.vim" neovimRcContent'}"
+          ''
+          ++ lib.optionals autoconfigure vimPackageInfo.pluginAdvisedLua
+        );
+
+        python3Env =
+          lib.warnIf (attrs ? python3Env)
+            "Pass your python packages via the `extraPython3Packages`, e.g., `extraPython3Packages = ps: [ ps.pandas ]`"
+            python3.pkgs.python.withPackages
+            (
+              ps:
+              [ ps.pynvim ]
+              ++ (extraPython3Packages ps)
+              ++ (lib.concatMap (f: f ps) vimPackageInfo.pluginPython3Packages)
+            );
+
+        wrapperArgsStr = if lib.isString wrapperArgs then wrapperArgs else lib.escapeShellArgs wrapperArgs;
+
+        generatedWrapperArgs =
+
+          # neovimUtils.legacyWrapper adds a `legacyWrapper` attribute to let us know we run in "legacy" mode
+          lib.optionals (attrs ? legacyWrapper) [
+            # vim accepts a limited number of commands so we join all the provider ones
+            "--add-flags"
+            ''--cmd "lua ${providerLuaRc}"''
+          ]
+          ++
+            lib.optionals
+              (
+                finalAttrs.packpathDirs.myNeovimPackages.start != [ ]
+                || finalAttrs.packpathDirs.myNeovimPackages.opt != [ ]
+              )
+              [
+                "--add-flags"
+                ''--cmd "set packpath^=${finalPackdir}"''
+                "--add-flags"
+                ''--cmd "set rtp^=${finalPackdir}"''
+              ]
+          ++ lib.optionals finalAttrs.withRuby [
+            "--set"
+            "GEM_HOME"
+            "${rubyEnv}/${rubyEnv.ruby.gemPath}"
+          ]
+          ++ lib.optionals (finalAttrs.runtimeDeps != [ ]) [
+            "--suffix"
+            "PATH"
+            ":"
+            (lib.makeBinPath finalAttrs.runtimeDeps)
+          ];
+
+        providerLuaRc =
+          let
+            hostPython3 =
+              runCommand "nvim-host-${python3Env.name}"
+                {
+                  nativeBuildInputs = [
+                    makeWrapper
+                  ];
+                }
+                ''
+                  makeWrapper ${python3Env.interpreter} $out/bin/nvim-python3 --unset PYTHONPATH --unset PYTHONSAFEPATH
+                '';
+
+            genProviderCommand =
+              prog: withProg: exec:
+              if withProg then
+                "vim.g.${prog}_host_prog='${exec}'"
+              else
+                # speeds up neovim by bypassing provider discovery
+                "vim.g.loaded_${prog}_provider=0";
+          in
+          lib.concatStringsSep ";" [
+            (genProviderCommand "node" finalAttrs.withNodeJs "${neovim-node-client}/bin/neovim-node-host")
+            (genProviderCommand "perl" finalAttrs.withPerl "${perlEnv}/bin/perl")
+            (genProviderCommand "ruby" finalAttrs.withRuby "${finalAttrs.rubyEnv}/bin/neovim-ruby-host")
+            (genProviderCommand "python3" finalAttrs.withPython3 "${hostPython3}/bin/nvim-python3")
+          ];
+
+        # If `configure` != {}, we can't generate the rplugin.vim file with e.g
+        # NVIM_SYSTEM_RPLUGIN_MANIFEST *and* NVIM_RPLUGIN_MANIFEST env vars set in
+        # the wrapper. That's why only when `configure` != {} (tested both here and
+        # when `postBuild` is evaluated), we call makeWrapper once to generate a
+        # wrapper with most arguments we need, excluding those that cause problems to
+        # generate rplugin.vim, but still required for the final wrapper.
+        finalMakeWrapperArgs = [
+          "${neovim-unwrapped}/bin/nvim"
+          "${placeholder "out"}/bin/nvim"
+        ]
+        ++ [
+          "--set"
+          "NVIM_SYSTEM_RPLUGIN_MANIFEST"
+          "${placeholder "out"}/rplugin.vim"
+        ]
+        ++ lib.optionals finalAttrs.wrapRc [
+          "--set-default"
+          "VIMINIT"
+          "lua dofile('${writeText "init.lua" finalAttrs.luaRcContent}')"
+        ]
+        ++ finalAttrs.generatedWrapperArgs;
+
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
+        strictDeps = true;
+
+        __structuredAttrs = true;
+        dontUnpack = true;
+        inherit
+          viAlias
+          vimAlias
+          waylandSupport
+          withNodeJs
+          withPython3
+          withPerl
+          withRuby
+          ;
+        inherit
+          autoconfigure
+          autowrapRuntimeDeps
+          wrapRc
+          providerLuaRc
+          packpathDirs
+          ;
+        inherit python3Env rubyEnv;
+        inherit wrapperArgs generatedWrapperArgs;
+
+        runtimeDeps =
+          lib.optionals finalAttrs.waylandSupport [ wl-clipboard ]
+          ++ lib.optional finalAttrs.withRuby rubyEnv
+          ++ lib.optional finalAttrs.withNodeJs nodejs
+          ++ lib.optionals finalAttrs.autowrapRuntimeDeps vimPackageInfo.runtimeDeps;
+
+        luaRcContent = rcContent;
+        # Remove the symlinks created by symlinkJoin which we need to perform
+        # extra actions upon
+        postBuild =
+          lib.optionalString stdenv.hostPlatform.isLinux ''
+            rm $out/share/applications/org.neovim.nvim.desktop
+            substitute ${neovim-unwrapped}/share/applications/org.neovim.nvim.desktop $out/share/applications/org.neovim.nvim.desktop \
+              --replace-warn 'Name=Neovim' 'Name=Neovim wrapper'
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
+              ]
+              ++ finalAttrs.generatedWrapperArgs;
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
+            makeWrapper ${lib.escapeShellArgs finalMakeWrapperArgs} ${wrapperArgsStr}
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
+        vimPackage = vimPackageInfo.vimPackage;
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
+          tests = callPackage ./tests { };
+        };
+
+        meta = {
+          inherit (neovim-unwrapped.meta)
+            description
+            longDescription
+            homepage
+            mainProgram
+            license
+            teams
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
+in
+lib.makeOverridable wrapper
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a700efc3be2a..2240933c13bd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8556,13 +8556,10 @@ with pkgs;
   # this is a lower-level alternative to wrapNeovim conceived to handle
   # more usecases when wrapping neovim. The interface is being actively worked on
   # so expect breakage. use wrapNeovim instead if you want a stable alternative
-  wrapNeovimUnstable = callPackage ../applications/editors/neovim/wrapper.nix { };
+  wrapNeovimUnstable = callPackage ../by-name/ne/neovim/wrapper.nix { };
   wrapNeovim = neovim-unwrapped: lib.makeOverridable (neovimUtils.legacyWrapper neovim-unwrapped);
 
-  neovimUtils = callPackage ../applications/editors/neovim/utils.nix {
-    lua = lua5_1;
-  };
-  neovim = wrapNeovim neovim-unwrapped { };
+  neovimUtils = callPackage ../by-name/ne/neovim/utils.nix { };
 
   virtualboxKvm = lowPrio (
     virtualbox.override {
