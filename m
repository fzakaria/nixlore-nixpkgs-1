From: "Matthieu C." <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] renamed to nix_luarocks_updater
Date: Wed, 18 Sep 2024 21:24:08 +0000
Message-ID: <342884.patch.0cc6c74cb137@nixpkgs.nixlore.dev>
In-Reply-To: <342884@nixpkgs.nixlore.dev>
References: <342884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/342884/commits/0cc6c74cb137e50b4943ae20e8e342468b5e0891
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wip

wip

fixed the luarocks updater: next is neovim's

fixed neovim updater
---
 .../scripts/pluginupdate-py/pluginupdate.py   |   2 +
 .../editors/neovim/build-neovim-plugin.nix    |   4 +-
 .../editors/vim/plugins/default.nix           |  11 +-
 .../vim/plugins/neovim-luarocks-plugins.csv   |   1 -
 .../nix_luarocks_updater.py                   | 123 +++++++++---------
 .../ne/neovim-plugins-updater/pyproject.toml  |   4 +
 .../ne/neovim-plugins-updater/updater.py      |  34 ++++-
 .../interpreters/lua-5/default.nix            |   1 +
 8 files changed, 116 insertions(+), 64 deletions(-)

diff --git a/maintainers/scripts/pluginupdate-py/pluginupdate.py b/maintainers/scripts/pluginupdate-py/pluginupdate.py
index 858ab9eb8686..ae92c1e1078b 100644
--- a/maintainers/scripts/pluginupdate-py/pluginupdate.py
+++ b/maintainers/scripts/pluginupdate-py/pluginupdate.py
@@ -426,6 +426,8 @@ class Editor:
         raise NotImplementedError()
 
     def get_update(self, input_file: str, outfile: str, config: FetchConfig):
+        log.debug("Calling get update")
+
         cache: Cache = Cache(self.get_current_plugins(self.nixpkgs), self.cache_file)
         _prefetch = functools.partial(prefetch, cache=cache)
 
diff --git a/pkgs/applications/editors/neovim/build-neovim-plugin.nix b/pkgs/applications/editors/neovim/build-neovim-plugin.nix
index 6f9bda5b108b..07976b448881 100644
--- a/pkgs/applications/editors/neovim/build-neovim-plugin.nix
+++ b/pkgs/applications/editors/neovim/build-neovim-plugin.nix
@@ -29,13 +29,15 @@ in
           -- to create a flat hierarchy
           lua_modules_path = "lua"
         '';
+
+        passthru = { rawLuaDrv = rawLuaDrv; } // oa.passthru;
       });
 
       finalDrv = toVimPlugin (luaDrv.overrideAttrs(oa: attrs // {
           nativeBuildInputs = oa.nativeBuildInputs or [] ++ [
             lua.pkgs.luarocksMoveDataFolder
           ];
-          version = "${originalLuaDrv.version}-unstable-${oa.version}";
+          version = "${rawLuaDrv.version}-unstable-${oa.version}";
         }));
     in
       finalDrv
diff --git a/pkgs/applications/editors/vim/plugins/default.nix b/pkgs/applications/editors/vim/plugins/default.nix
index 9970fdacf83e..039666219a44 100644
--- a/pkgs/applications/editors/vim/plugins/default.nix
+++ b/pkgs/applications/editors/vim/plugins/default.nix
@@ -2,6 +2,8 @@
 { callPackage, config, lib, vimUtils, vim, darwin, llvmPackages
 , neovim-unwrapped
 , neovimUtils
+, neovim
+, luaPackages
 }:
 
 let
@@ -20,8 +22,10 @@ let
 
   # neovim plugins that are generated via the
   # pkgs/applications/editors/neovim/generated-plugins.nix
-  neovimPlugins =  callPackage ../../teto/neovim/generated-plugins.nix {
+  neovimPlugins =  callPackage ../../neovim/generated-plugins.nix {
     inherit buildVimPlugin;
+    # callPackage = neovim.lua.pkgs.callPackage;
+    callPackage = neovim.passthru.unwrapped.lua.pkgs.callPackage;
     inherit (neovimUtils) buildNeovimPlugin;
   };
 
@@ -42,7 +46,10 @@ let
   extensible-self = lib.makeExtensible
     (extends aliases
       (extends overrides
-        (extends plugins initialPackages)
+        # plugins
+        (extends neovimPlugins
+          (extends plugins initialPackages)
+        )
       )
     );
 in
diff --git a/pkgs/applications/editors/vim/plugins/neovim-luarocks-plugins.csv b/pkgs/applications/editors/vim/plugins/neovim-luarocks-plugins.csv
index ce3083ff41cd..1911052179a9 100644
--- a/pkgs/applications/editors/vim/plugins/neovim-luarocks-plugins.csv
+++ b/pkgs/applications/editors/vim/plugins/neovim-luarocks-plugins.csv
@@ -1,4 +1,3 @@
 name,rockspec,ref,server,version,luaversion,maintainers
 gitsigns.nvim,https://raw.githubusercontent.com/lewis6991/gitsigns.nvim/main/gitsigns.nvim-scm-1.rockspec,,,,5.1,
 haskell-tools.nvim,,,,,,mrcjkb
-
diff --git a/pkgs/by-name/lu/luarocks-packages-updater/nix_luarocks_updater.py b/pkgs/by-name/lu/luarocks-packages-updater/nix_luarocks_updater.py
index 91194879b875..d11b4a9729d6 100755
--- a/pkgs/by-name/lu/luarocks-packages-updater/nix_luarocks_updater.py
+++ b/pkgs/by-name/lu/luarocks-packages-updater/nix_luarocks_updater.py
@@ -35,6 +35,10 @@ HEADER = """/* {GENERATED_NIXFILE} is an auto-generated file -- DO NOT EDIT!
 Regenerate it with: nix run nixpkgs#luarocks-packages-updater
 You can customize the generated packages in pkgs/development/lua-modules/overrides.nix
 */
+{{ stdenv, lib, fetchurl, fetchgit, callPackage, ... }}:
+final: prev:
+{{
+
 """.format(
     GENERATED_NIXFILE=GENERATED_NIXFILE
 )
@@ -72,14 +76,23 @@ class LuaPlugin:
 # rename Editor to LangUpdate/ EcosystemUpdater
 class LuaEditor(pluginupdate.Editor):
 
+    # @property
+    def __init__(self, *args, **kwargs):
+        self.header = HEADER
+        super().__init__(*args, **kwargs)
+        print("name")
+        print(self.name)
+
     def create_parser(self):
         parser = super().create_parser()
         parser.set_defaults(proc=1)
         return parser
 
-    def get_current_plugins(self):
+    def get_current_plugins(self, nixpkgs):
         return []
 
+    # config: FetchConfig,
+    # _,
     def load_plugin_spec(self, input_file) -> List[LuaPlugin]:
         luaPackages = []
         csvfilename = input_file
@@ -100,15 +113,9 @@ class LuaEditor(pluginupdate.Editor):
 
     def generate_nix(self, results: List[Tuple[LuaPlugin, str]], outfilename: str):
         with tempfile.NamedTemporaryFile("w+") as f:
-            f.write(HEADER)
-            header2 = textwrap.dedent(
-                """
-                { stdenv, lib, fetchurl, fetchgit, callPackage, ... }:
-                final: prev:
-                {
-            """
-            )
-            f.write(header2)
+            f.write(self.header)
+            print("RESULTS")
+            print(results)
             for plugin, nix_expr in results:
                 f.write(f"{plugin.normalized_name} = {nix_expr}")
             f.write(FOOTER)
@@ -124,16 +131,60 @@ class LuaEditor(pluginupdate.Editor):
     def attr_path(self):
         return "luaPackages"
 
+    def generate_pkg_nix(plug: LuaPlugin) -> Tuple[LuaPlugin, str]:
+        """
+        Generate nix expression for a luarocks package
+        Our cache key associates "p.name-p.version" to its rockspec
+        """
+        log.debug("Generating nix expression for %s", plug.name)
+
+        cmd = ["luarocks", "nix"]
+
+        if plug.maintainers:
+            cmd.append(f"--maintainers={plug.maintainers}")
+
+        if plug.rockspec != "":
+            if plug.ref or plug.version:
+                msg = (
+                    "'version' and 'ref' will be ignored as the rockspec is hardcoded for package %s"
+                    % plug.name
+                )
+                log.warning(msg)
+
+            log.debug("Updating from rockspec %s", plug.rockspec)
+            cmd.append(plug.rockspec)
+
+        # update the plugin from luarocks
+        else:
+            cmd.append(plug.name)
+            if plug.version and plug.version != "src":
+                cmd.append(plug.version)
+
+        if plug.server != "src" and plug.server:
+            cmd.append(f"--only-server={plug.server}")
+
+        if plug.luaversion:
+            cmd.append(f"--lua-version={plug.luaversion}")
+            luaver = plug.luaversion.replace('.', '')
+            if luaver := os.getenv(f"LUA_{luaver}"):
+                cmd.append(f"--lua-dir={luaver}")
+
+        log.debug("running %s", " ".join(cmd))
+
+        output = subprocess.check_output(cmd, text=True)
+        output = "callPackage(" + output.strip() + ") {};\n\n"
+        return (plug, output)
+
     def get_update(self, input_file: str, outfile: str, config: FetchConfig):
-        _prefetch = generate_pkg_nix
+        # _prefetch = self.generate_pkg_nix
 
-        def update() -> dict:
+        def _update() -> dict:
             plugin_specs = self.load_plugin_spec(input_file)
             sorted_plugin_specs = sorted(plugin_specs, key=lambda v: v.name.lower())
 
             try:
                 pool = Pool(processes=config.proc)
-                results = pool.map(_prefetch, sorted_plugin_specs)
+                results = pool.map(self.generate_pkg_nix, sorted_plugin_specs)
             finally:
                 pass
 
@@ -142,7 +193,7 @@ class LuaEditor(pluginupdate.Editor):
             redirects = {}
             return redirects
 
-        return update
+        return _update
 
     def rewrite_input(self, input_file: str, *args, **kwargs):
         # vim plugin reads the file before update but that shouldn't be our case
@@ -159,50 +210,6 @@ class LuaEditor(pluginupdate.Editor):
         pass
 
 
-def generate_pkg_nix(plug: LuaPlugin):
-    """
-    Generate nix expression for a luarocks package
-    Our cache key associates "p.name-p.version" to its rockspec
-    """
-    log.debug("Generating nix expression for %s", plug.name)
-
-    cmd = ["luarocks", "nix"]
-
-    if plug.maintainers:
-        cmd.append(f"--maintainers={plug.maintainers}")
-
-    if plug.rockspec != "":
-        if plug.ref or plug.version:
-            msg = (
-                "'version' and 'ref' will be ignored as the rockspec is hardcoded for package %s"
-                % plug.name
-            )
-            log.warning(msg)
-
-        log.debug("Updating from rockspec %s", plug.rockspec)
-        cmd.append(plug.rockspec)
-
-    # update the plugin from luarocks
-    else:
-        cmd.append(plug.name)
-        if plug.version and plug.version != "src":
-            cmd.append(plug.version)
-
-    if plug.server != "src" and plug.server:
-        cmd.append(f"--only-server={plug.server}")
-
-    if plug.luaversion:
-        cmd.append(f"--lua-version={plug.luaversion}")
-        luaver = plug.luaversion.replace('.', '')
-        if luaver := os.getenv(f"LUA_{luaver}"):
-            cmd.append(f"--lua-dir={luaver}")
-
-    log.debug("running %s", " ".join(cmd))
-
-    output = subprocess.check_output(cmd, text=True)
-    output = "callPackage(" + output.strip() + ") {};\n\n"
-    return (plug, output)
-
 
 def main():
     editor = LuaEditor(
diff --git a/pkgs/by-name/ne/neovim-plugins-updater/pyproject.toml b/pkgs/by-name/ne/neovim-plugins-updater/pyproject.toml
index 0e350a2df01e..6f7ad655606f 100644
--- a/pkgs/by-name/ne/neovim-plugins-updater/pyproject.toml
+++ b/pkgs/by-name/ne/neovim-plugins-updater/pyproject.toml
@@ -7,6 +7,10 @@ name = "neovim-plugins-updater"
 version = "0.0.1"
 description = """Module to update luarocks-based neovim plugins"""
 
+dependencies = [
+ "luarocks-packages-updater"
+]
+
 [project.urls]
 Homepage = "https://github.com/NixOS/nixpkgs/tree/master/pkgs/by-name/lu/neovim-plugins-updater"
 
diff --git a/pkgs/by-name/ne/neovim-plugins-updater/updater.py b/pkgs/by-name/ne/neovim-plugins-updater/updater.py
index bc5534194c34..b4d60ebcb094 100755
--- a/pkgs/by-name/ne/neovim-plugins-updater/updater.py
+++ b/pkgs/by-name/ne/neovim-plugins-updater/updater.py
@@ -1,6 +1,6 @@
 #!/usr/bin/env python3
 
-import updater
+import nix_luarocks_updater
 import inspect
 
 import os
@@ -15,15 +15,45 @@ GENERATED_NIXFILE = "pkgs/applications/editors/neovim/generated-plugins.nix"
 
 ROOT = Path(os.path.dirname(os.path.abspath(inspect.getfile(inspect.currentframe())))).parent.parent  # type: ignore
 
+HEADER = """/* {GENERATED_NIXFILE} is an auto-generated file -- DO NOT EDIT!
+Regenerate it with: nix run nixpkgs#neovim-plugins-updater
+You can customize the generated packages in
+pkgs/applications/editors/vim/plugins/overrides.nix
+*/
+{{ stdenv, lib, fetchurl, fetchgit, callPackage, buildNeovimPlugin, ... }}:
+final: prev:
+{{
+
+""".format(
+    GENERATED_NIXFILE=GENERATED_NIXFILE
+)
+
 
 def main():
-    editor = LuaEditor(
+    editor = nix_luarocks_updater.LuaEditor(
         "neovim",
         ROOT,
         "",
         default_in=INPUT_FILENAME,
         default_out=GENERATED_NIXFILE,
     )
+    editor.header = HEADER
+
+    def generate_neovim_nix_pkg(plug: nix_luarocks_updater.LuaPlugin) -> str:
+        nix_expr = """
+            let
+                luaPkg = {luaPkg}
+            in
+                buildNeovimPlugin {{ rawLuaDrv = luaPkg; }};
+
+        """.format(
+                # TODO would be better to have a .to_nix() member
+            luaPkg = nix_luarocks_updater.LuaEditor.generate_pkg_nix(plug)[1]
+            )
+        return (plug, nix_expr)
+
+    editor.generate_pkg_nix = generate_neovim_nix_pkg
+
 
     editor.run()
 
diff --git a/pkgs/development/interpreters/lua-5/default.nix b/pkgs/development/interpreters/lua-5/default.nix
index 7f1e5ccb7313..73d8bcb32e8c 100644
--- a/pkgs/development/interpreters/lua-5/default.nix
+++ b/pkgs/development/interpreters/lua-5/default.nix
@@ -27,6 +27,7 @@ let
           luaPackagesFun = callPackage ../../../top-level/lua-packages.nix {
             lua = self;
           };
+          # TODO remove pathExists, wont work in pure mode
           generatedPackages = if (builtins.pathExists ../../lua-modules/generated-packages.nix) then
             (final: prev: callPackage ../../lua-modules/generated-packages.nix { inherit (final) callPackage; } final prev)
           else (final: prev: {});
