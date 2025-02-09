From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vimPluginsUpdater: rewrite to use nupd
Date: Sun, 09 Feb 2025 18:17:26 +0000
Message-ID: <380691.patch.2f2d097fb63c@nixpkgs.nixlore.dev>
In-Reply-To: <380691@nixpkgs.nixlore.dev>
References: <380691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/380691/commits/2f2d097fb63cba948558a9995176d914726150af
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/default.nix           |   8 +-
 .../vim/plugins/utils/parse-generated.nix     |  38 ++
 .../editors/vim/plugins/utils/update.py       | 360 +++++++++++-------
 .../editors/vim/plugins/utils/updater.nix     |  62 +--
 pkgs/top-level/all-packages.nix               |   2 +-
 5 files changed, 265 insertions(+), 205 deletions(-)
 create mode 100644 pkgs/applications/editors/vim/plugins/utils/parse-generated.nix

diff --git a/pkgs/applications/editors/vim/plugins/default.nix b/pkgs/applications/editors/vim/plugins/default.nix
index b2d7e051a8ad..f64f9f6b24d8 100644
--- a/pkgs/applications/editors/vim/plugins/default.nix
+++ b/pkgs/applications/editors/vim/plugins/default.nix
@@ -43,9 +43,11 @@ let
       (builtins.mapAttrs (name: _: call name))
     ];
 
-  plugins = callPackage ./generated.nix {
-    inherit buildVimPlugin;
-  };
+  plugins =
+    self: super:
+    callPackage ./utils/parse-generated.nix {
+      inherit buildVimPlugin;
+    };
 
   corePlugins = callPackage ./corePlugins.nix { };
 
diff --git a/pkgs/applications/editors/vim/plugins/utils/parse-generated.nix b/pkgs/applications/editors/vim/plugins/utils/parse-generated.nix
new file mode 100644
index 000000000000..3e2957241197
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/utils/parse-generated.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildVimPlugin,
+  fetchFromGitHub,
+  luaPackages,
+}:
+let
+  parseLicense =
+    license:
+    # NOASSERTION means unknown license
+    if license == null || license == "NOASSERTION" then
+      { }
+    else if license == "AGPL-3.0" then
+      { license = lib.licenses.agpl3Only; }
+    else
+      { license = lib.licensesSpdx.${license}; };
+in
+builtins.mapAttrs (
+  pname: plugin:
+  assert lib.assertMsg (!(luaPackages ? ${pname})) ''
+    This package is already packaged in luaPackages, please use it instead.
+    (just add the package name to luaPackagePlugins.nix)
+  '';
+  buildVimPlugin {
+    inherit pname;
+    inherit (plugin) version;
+
+    src =
+      assert plugin.nurl_result.fetcher == "fetchFromGitHub";
+      fetchFromGitHub plugin.nurl_result.args;
+    meta = {
+      hydraPlatforms = [ ];
+    }
+    // lib.optionalAttrs (plugin.description != null) { inherit (plugin) description; }
+    // lib.optionalAttrs (plugin.homepage != null) { inherit (plugin) homepage; }
+    // parseLicense plugin.license;
+  }
+) (lib.importJSON ../generated.json)
diff --git a/pkgs/applications/editors/vim/plugins/utils/update.py b/pkgs/applications/editors/vim/plugins/utils/update.py
index 3590a0f1c3cd..1522c924dcb8 100755
--- a/pkgs/applications/editors/vim/plugins/utils/update.py
+++ b/pkgs/applications/editors/vim/plugins/utils/update.py
@@ -1,169 +1,241 @@
-#!/usr/bin/env python
-
+#!/usr/bin/env nix-shell
+#!nix-shell -i python3 -p 'python3.withPackages (ps: [ ps.nixpkgs-updaters-library ])'
 # run with:
 # $ nix run .\#vimPluginsUpdater
-# format:
-# $ nix run nixpkgs#python3Packages.ruff -- update.py
-# type-check:
-# $ nix run nixpkgs#python3Packages.mypy -- update.py
-# linted:
-# $ nix run nixpkgs#python3Packages.flake8 -- --ignore E501,E265,E402 update.py
-
-# If you see `HTTP Error 429: too many requests` errors while running this
-# script, refer to:
-#
-# https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/vim.section.md#updating-plugins-in-nixpkgs-updating-plugins-in-nixpkgs
-#
-# (or the equivalent file /doc/languages-frameworks/vim.section.md
-# from Nixpkgs master tree).
+# docs: https://nixos.org/manual/nixpkgs/unstable/#adding-new-plugins-to-nixpkgs
 #
+# Note that this updater does not support anything but GitHub, because we want
+# to support metadata fetching and it is problematic to do automatically for all
+# platforms. If you want to package a non-GitHub plugin - place it to non-generated folder
 
-import inspect
-import logging
+from __future__ import annotations
+
+import dataclasses
 import os
-import textwrap
+import sys
+import typing as t
 from pathlib import Path
-from typing import List, Tuple
-
-log = logging.getLogger("vim-updater")
 
-ROOT = Path(os.path.dirname(os.path.abspath(inspect.getfile(inspect.currentframe()))))
-import importlib
+from loguru import logger
+from nupd import utils
+from nupd.base import ABCBase
+from nupd.cli import app
+from nupd.fetchers import nurl
+from nupd.fetchers.github import (
+    GHRepository,
+    github_fetch_graphql,
+    github_fetch_rest,
+)
+from nupd.inputs.csv import CsvInput
+from nupd.models import Entry, EntryInfo, ImplClasses, MiniEntry, NupdModel
 
-import nixpkgs_plugin_update
-from nixpkgs_plugin_update import PluginDesc, run_nix_expr
+if t.TYPE_CHECKING:
+    import collections.abc as c
 
-treesitter = importlib.import_module("nvim-treesitter.update")
+ROOT = Path("pkgs/applications/editors/vim/plugins")
 
 
-HEADER = (
-    "# GENERATED by ./pkgs/applications/editors/vim/plugins/utils/update.py. Do not edit!"
-)
+class GHRepoInfo(NupdModel, frozen=True):
+    """GitHub repository information container."""
 
-NIXPKGS_NVIMTREESITTER_FOLDER = "pkgs/applications/editors/vim/plugins/nvim-treesitter"
+    owner: str
+    """GitHub repository owner/organization name"""
+    name: str
+    """Repository name"""
 
+    @classmethod
+    def parse(cls, input: str) -> t.Self:  # noqa: A002
+        """Parse a GitHub URL into owner and repository name.
 
-class VimEditor(nixpkgs_plugin_update.Editor):
-    nvim_treesitter_updated = False
+        Raises:
+            ValueError: If URL is not a valid GitHub repository URL.
+        """
+        if not input.startswith("https://github.com/"):
+            raise ValueError(
+                "At this point, automatic updater for Vim plugins supports only"
+                " GitHub. Instead, please package the plugin in question manually"
+            )
 
-    def generate_nix(
-        self, plugins: List[Tuple[PluginDesc, nixpkgs_plugin_update.Plugin]], outfile: str
-    ):
-        log.info("Generating nix code")
-        log.debug("Loading nvim-treesitter revision from nix...")
-        nvim_treesitter_rev = nixpkgs_plugin_update.run_nix_expr(
-            "(import <localpkgs> { }).vimPlugins.nvim-treesitter.src.rev",
-            self.nixpkgs,
-            timeout=10,
+        input = (  # noqa: A001
+            input.removeprefix("https://github.com/")
+            .removesuffix(".git")
+            .removesuffix("/")
         )
+        owner, name = input.split("/")
+        return cls(owner=owner, name=name)
+
+    @property
+    def url(self) -> str:
+        return f"https://github.com/{self.owner}/{self.name}/"
+
+
+class VimEntryInfo(EntryInfo, frozen=True):
+    """Information about a Vim plugin entry (not yet prefetched)."""
+
+    repo: GHRepoInfo
+    branch: str | None
+    alias: str | None
 
-        GET_PLUGINS_LUA = """
-        with import <localpkgs> {};
-        lib.attrNames lua51Packages"""
-        log.debug("Loading list of lua plugins...")
-        luaPlugins = run_nix_expr(GET_PLUGINS_LUA, self.nixpkgs, timeout=30)
-
-        def _isNeovimPlugin(plug: nixpkgs_plugin_update.Plugin) -> bool:
-            """
-            Whether it's a neovim-only plugin
-            We can check if it's available in lua packages
-            """
-            if plug.normalized_name in luaPlugins:
-                log.debug("%s is a neovim plugin", plug)
-                return True
-            return False
-
-        with open(outfile, "w+") as f:
-            log.debug("Writing to %s", outfile)
-            f.write(HEADER)
-            f.write(
-                textwrap.dedent(
-                    """
-                {
-                  lib,
-                  buildVimPlugin,
-                  fetchFromGitHub,
-                  fetchgit,
-                }:
-
-                final: prev: {
-                """
-                )
+    @property
+    @t.override
+    def id(self) -> str:
+        id = self.alias or self.repo.name  # noqa: A001
+        return id.strip().replace(".", "-")
+
+    @t.override
+    async def fetch(self) -> VimEntry:
+        """Fetch plugin information from GitHub.
+
+        Returns:
+            VimEntry containing fetched repository and prefetch information
+        """
+        logger.debug(f"Fetching from GitHub {self.repo.owner}/{self.repo.name}")
+        github_token = os.environ.get("GITHUB_TOKEN")
+
+        if github_token is not None:
+            result = await github_fetch_graphql(
+                self.repo.owner, self.repo.name, github_token
             )
-            for pdesc, plugin in plugins:
-                content = self.plugin2nix(pdesc, plugin, _isNeovimPlugin(plugin))
-                f.write(content)
-                if (
-                    plugin.name == "nvim-treesitter"
-                    and plugin.commit != nvim_treesitter_rev
-                ):
-                    self.nvim_treesitter_updated = True
-            f.write("}\n")
-        print(f"updated {outfile}")
-
-    def plugin2nix(
-        self, pdesc: PluginDesc, plugin: nixpkgs_plugin_update.Plugin, isNeovim: bool
-    ) -> str:
-        if isNeovim:
-            raise RuntimeError(f"Plugin {plugin.name} is already packaged in `luaPackages`, please use that")
-        repo = pdesc.repo
-
-        content = f"  {plugin.normalized_name} = "
-        src_nix = repo.as_nix(plugin)
-        content += """{buildFn} {{
-    pname = "{plugin.name}";
-    version = "{plugin.version}";
-    src = {src_nix};
-    meta.homepage = "{repo.uri}";
-    meta.hydraPlatforms = [ ];
-  }};
-
-""".format(
-            buildFn="buildNeovimPlugin" if isNeovim else "buildVimPlugin",
-            plugin=plugin,
-            src_nix=src_nix,
-            repo=repo,
+        else:
+            result = await github_fetch_rest(
+                self.repo.owner, self.repo.name, github_token=None
+            )
+
+        if self.branch is not None:
+            result = utils.replace(result, branch=self.branch, commit=None)
+
+        # TODO: We could also handle redirects like this
+        if (self.repo.owner, self.repo.name) != (result.owner, result.repo):
+            ...
+
+        result = await result.prefetch_commit(github_token=github_token)
+        assert result.has_submodules is not None
+        prefetched = await nurl.nurl(
+            result.url,
+            revision=result.commit.id if result.commit is not None else None,
+            submodules=result.has_submodules,
+        )
+        return VimEntry(info=self, fetched=result, nurl_result=prefetched)
+
+
+class VimMiniEntry(MiniEntry[VimEntryInfo], frozen=True):
+    version: str
+    nurl_result: nurl.NurlResult
+    description: str | None
+    homepage: str | None
+    license: str | None
+
+
+class VimEntry(Entry[EntryInfo, VimMiniEntry], frozen=True):
+    """Represents a Vim plugin entry with fetched information.
+
+    Attributes:
+        info: The entry info instance, it was fetched from.
+    """
+
+    info: VimEntryInfo
+    fetched: GHRepository
+    nurl_result: nurl.NurlResult
+
+    @t.override
+    def minify(self) -> VimMiniEntry:
+        assert self.fetched.commit is not None, "This plugin was not prefetched!"
+
+        return VimMiniEntry(
+            info=self.info,
+            version=f"0-unstable-{self.fetched.commit.date.strftime('%Y-%m-%d')}",
+            nurl_result=self.nurl_result,
+            description=self.fetched.meta.description,
+            homepage=self.fetched.meta.homepage or self.fetched.url,
+            license=self.fetched.meta.license,
         )
-        log.debug(content)
-        return content
-
-    def update(self, args):
-        nixpkgs_plugin_update.update_plugins(self, args)
-
-        # TODO this should probably be skipped when running outside a nixpkgs checkout
-        if self.nvim_treesitter_updated:
-            print("updating nvim-treesitter grammars")
-            generated = treesitter.update_grammars()
-            treesitter_generated_nix_path = os.path.join(
-                NIXPKGS_NVIMTREESITTER_FOLDER, "generated.nix"
+
+
+@dataclasses.dataclass
+class VimImpl(ABCBase[VimEntry, VimEntryInfo]):
+    """Implementation for managing Vim plugin entries.
+
+    Handles reading/writing plugin information from CSV files and updating plugin data.
+    """
+
+    _default_input_file: os.PathLike[str] = dataclasses.field(
+        init=False,
+        default=utils.NIXPKGS_PLACEHOLDER / ROOT / "vim-plugin-names.csv",
+    )
+    _default_output_file: os.PathLike[str] = dataclasses.field(
+        init=False,
+        default=utils.NIXPKGS_PLACEHOLDER / ROOT / "generated.json",
+    )
+
+    @t.override
+    async def get_all_entries(self) -> c.Iterable[VimEntryInfo]:
+        """Read all plugin entries from the input CSV file."""
+
+        def init_entry(args: c.Mapping[str, str]) -> VimEntryInfo:
+            repo_url, branch, alias = (
+                args["repo"],
+                args["branch"] or None,
+                args["alias"] or None,
             )
-            open(os.path.join(args.nixpkgs, treesitter_generated_nix_path), "w").write(
-                generated
+
+            return VimEntryInfo(
+                repo=GHRepoInfo.parse(repo_url),
+                branch=branch,
+                alias=alias,
             )
 
-            if self.nixpkgs_repo:
-                index = self.nixpkgs_repo.index
-                for diff in index.diff(None):
-                    if diff.a_path == treesitter_generated_nix_path:
-                        msg = "vimPlugins.nvim-treesitter: update grammars"
-                        print(f"committing to nixpkgs: {msg}")
-                        index.add([treesitter_generated_nix_path])
-                        index.commit(msg)
-                        return
-                print("no updates to nvim-treesitter grammars")
-
-
-def main():
-    global luaPlugins
-
-    log.debug(f"Loading from {ROOT}/get-plugins.nix")
-    with open(f"{ROOT}/get-plugins.nix") as f:
-        GET_PLUGINS = f.read()
-    editor = VimEditor(
-        "vim", Path("pkgs/applications/editors/vim/plugins"), GET_PLUGINS
-    )
-    editor.run()
+        return CsvInput[VimEntryInfo](self.input_file).read(init_entry)
+
+    @t.override
+    def write_entries_info(self, entries_info: c.Iterable[VimEntryInfo]) -> None:
+        """Write plugin entries to the CSV file."""
+
+        def serialize(entry_info: VimEntryInfo) -> c.Mapping[str, str]:
+            res = entry_info.model_dump(mode="json")
+            res["repo"] = entry_info.repo.url
+            return res
+
+        CsvInput[VimEntryInfo](self.input_file, kwargs={"lineterminator": "\n"}).write(
+            entries_info,
+            serialize=serialize,
+        )
+
+    @t.override
+    def parse_entry_id(self, to_parse: str) -> VimEntryInfo:
+        """Parse a plugin entry identifier string.
+
+        Format: "url[@branch] [as alias]"
+        """
+        url, branch, alias = to_parse, None, None
+
+        if " as " in url:
+            url, alias = url.split(" as ")
+            alias = alias.strip()
+        if "@" in url:
+            url, branch = url.split("@")
+            branch = branch.strip()
+
+        return VimEntryInfo(
+            repo=GHRepoInfo.parse(url.strip()),
+            branch=branch,
+            alias=alias,
+        )
 
 
 if __name__ == "__main__":
-    main()
+    if os.environ.get("GITHUB_TOKEN") is None and "update" in sys.argv:
+        logger.warning(
+            "Please provide GITHUB_TOKEN env variable to avoid rate limits, it"
+            " is mandatory to run updates for all packages (or else you will be"
+            " rate limited)"
+        )
+
+    assert isinstance(app.info.context_settings, dict)
+    app.info.context_settings["obj"] = ImplClasses(
+        base=VimImpl,
+        mini_entry=VimMiniEntry,
+        entry=VimEntry,
+        entry_info=VimEntryInfo,
+    )
+
+    app()
diff --git a/pkgs/applications/editors/vim/plugins/utils/updater.nix b/pkgs/applications/editors/vim/plugins/utils/updater.nix
index de950ab70b48..f314d77d6c27 100644
--- a/pkgs/applications/editors/vim/plugins/utils/updater.nix
+++ b/pkgs/applications/editors/vim/plugins/utils/updater.nix
@@ -1,60 +1,8 @@
 {
-  lib,
-  buildPythonApplication,
-  makeWrapper,
-  nix,
-  nix-prefetch-git,
-  nurl,
+  writers,
   python3Packages,
-  vimPluginsUpdater,
-  writeShellScript,
-
-  # optional
-  neovim-unwrapped,
 }:
-buildPythonApplication {
-  pname = "vim-plugins-updater";
-  version = "0.1";
-
-  pyproject = false;
-
-  nativeBuildInputs = [
-    makeWrapper
-    python3Packages.wrapPython
-  ];
-
-  pythonPath = [
-    python3Packages.requests
-    python3Packages.nixpkgs-plugin-update
-  ];
-
-  dontUnpack = true;
-
-  installPhase = ''
-    mkdir -p $out/bin $out/lib
-    cp ${./update.py} $out/bin/vim-plugins-updater
-    cp ${./get-plugins.nix} $out/bin/get-plugins.nix
-
-    # wrap python scripts
-    makeWrapperArgs+=( --prefix PATH : "${
-      lib.makeBinPath [
-        nix
-        nix-prefetch-git
-        neovim-unwrapped
-        nurl
-      ]
-    }" --prefix PYTHONPATH : "${./.}" )
-    wrapPythonPrograms
-  '';
-
-  shellHook = ''
-    export PYTHONPATH=pkgs/applications/editors/vim/plugins:$PYTHONPATH
-  '';
-
-  passthru.updateScript = writeShellScript "updateScript" ''
-    # don't saturate the update bot connection
-    ${lib.getExe vimPluginsUpdater} --proc 2 update
-  '';
-
-  meta.mainProgram = "vim-plugins-updater";
-}
+writers.writePython3Bin "vim-plugins-updater" {
+  libraries = [ python3Packages.nixpkgs-updaters-library ];
+  doCheck = false;
+} (builtins.readFile ./update.py)
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9dc57cde36a5..4e1c80db8b4c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -129,7 +129,7 @@ with pkgs;
   common-updater-scripts = callPackage ../common-updater/scripts.nix { };
 
   vimPluginsUpdater = callPackage ../applications/editors/vim/plugins/utils/updater.nix {
-    inherit (python3Packages) buildPythonApplication;
+    inherit writers python3Packages;
   };
 
   genericUpdater = callPackage ../common-updater/generic-updater.nix { };
