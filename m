From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] vimPlugins/overrides: add nvimRequireChecks
Date: Wed, 09 Oct 2024 03:43:32 +0000
Message-ID: <347398.patch.556deb0d0724@nixpkgs.nixlore.dev>
In-Reply-To: <347398@nixpkgs.nixlore.dev>
References: <347398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347398/commits/556deb0d07247e579a5047f55737570d9d4470e9
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vim/plugins/nvim-treesitter/overrides.nix |   1 +
 .../editors/vim/plugins/overrides.nix         | 157 +++++++++++++++++-
 2 files changed, 149 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
index 137d364e5472..987e1755d3de 100644
--- a/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/nvim-treesitter/overrides.nix
@@ -90,4 +90,5 @@ in
     license = licenses.asl20;
     maintainers = with maintainers; [ figsoda ];
   };
+  nvimRequireCheck = "nvim-treesitter";
 }
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index 2ec6302fbfd2..e8bacf559230 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -149,6 +149,8 @@ in
       vim-fugitive
       vim-rhubarb
     ];
+    # TODO: enable after https://github.com/NixOS/nixpkgs/pull/342240 merged
+    # nvimRequireCheck = "advanced_git_search.utils";
   };
 
   animation-nvim = super.animation-nvim.overrideAttrs {
@@ -158,6 +160,7 @@ in
 
   autosave-nvim = super.autosave-nvim.overrideAttrs {
     dependencies = with super; [ plenary-nvim ];
+    nvimRequireCheck = "autosave";
   };
 
   avante-nvim = (callPackage ./avante-nvim { }).overrideAttrs {
@@ -180,6 +183,7 @@ in
       license = lib.licenses.mit;
       maintainers = with lib.maintainers; [ lightquantum ];
     };
+    nvimRequireCheck = "barbecue";
   };
 
   # The GitHub repository returns 404, which breaks the update script
@@ -226,6 +230,8 @@ in
       plenary-nvim
       telescope-nvim
     ];
+    # TODO: enable after https://github.com/NixOS/nixpkgs/pull/342240 merged
+    # nvimRequireCheck = "chatgpt";
   };
 
   clang_complete = super.clang_complete.overrideAttrs {
@@ -258,10 +264,12 @@ in
     postPatch = ''
       sed -i -e 's/require "health"/vim.health/' lua/clipboard-image/health.lua
     '';
+    nvimRequireCheck = "clipboard-image";
   };
 
   cmake-tools-nvim = super.cmake-tools-nvim.overrideAttrs {
     dependencies = with self; [ plenary-nvim ];
+    nvimRequireCheck = "cmake-tools";
   };
 
   cmp-ai = super.cmp-ai.overrideAttrs {
@@ -269,6 +277,7 @@ in
       nvim-cmp
       plenary-nvim
     ];
+    nvimRequireCheck = "cmp_ai";
   };
 
   cmp-clippy = super.cmp-clippy.overrideAttrs {
@@ -276,6 +285,7 @@ in
       nvim-cmp
       plenary-nvim
     ];
+    nvimRequireCheck = "cmp_clippy";
   };
 
   cmp-copilot = super.cmp-copilot.overrideAttrs {
@@ -283,10 +293,12 @@ in
       nvim-cmp
       copilot-vim
     ];
+    nvimRequireCheck = "cmp_copilot";
   };
 
   cmp-ctags = super.cmp-ctags.overrideAttrs {
     dependencies = with self; [ nvim-cmp ];
+    nvimRequireCheck = "cmp_ctags";
   };
 
   cmp-dap = super.cmp-dap.overrideAttrs {
@@ -294,18 +306,22 @@ in
       nvim-cmp
       nvim-dap
     ];
+    nvimRequireCheck = "cmp_dap";
   };
 
   cmp-dictionary = super.cmp-dictionary.overrideAttrs {
     dependencies = with self; [ nvim-cmp ];
+    nvimRequireCheck = "cmp_dictionary";
   };
 
   cmp-digraphs = super.cmp-digraphs.overrideAttrs {
     dependencies = with self; [ nvim-cmp ];
+    nvimRequireCheck = "cmp_digraphs";
   };
 
   cmp-fish = super.cmp-fish.overrideAttrs {
     dependencies = with self; [ nvim-cmp ];
+    nvimRequireCheck = "cmp_fish";
   };
 
   cmp-fuzzy-buffer = super.cmp-fuzzy-buffer.overrideAttrs {
@@ -313,6 +329,7 @@ in
       nvim-cmp
       fuzzy-nvim
     ];
+    nvimRequireCheck = "cmp_fuzzy_buffer";
   };
 
   cmp-fuzzy-path = super.cmp-fuzzy-path.overrideAttrs {
@@ -320,6 +337,7 @@ in
       nvim-cmp
       fuzzy-nvim
     ];
+    nvimRequireCheck = "cmp_fuzzy_path";
   };
 
   cmp-git = super.cmp-git.overrideAttrs {
@@ -327,14 +345,17 @@ in
       nvim-cmp
       plenary-nvim
     ];
+    nvimRequireCheck = "cmp_git";
   };
 
   cmp-greek = super.cmp-greek.overrideAttrs {
     dependencies = with self; [ nvim-cmp ];
+    nvimRequireCheck = "cmp_greek";
   };
 
   cmp-look = super.cmp-look.overrideAttrs {
     dependencies = with self; [ nvim-cmp ];
+    nvimRequireCheck = "cmp_look";
   };
 
   cmp-neosnippet = super.cmp-neosnippet.overrideAttrs {
@@ -342,6 +363,7 @@ in
       nvim-cmp
       neosnippet-vim
     ];
+    nvimRequireCheck = "cmp_neosnippet";
   };
 
   cmp-npm = super.cmp-npm.overrideAttrs {
@@ -349,14 +371,17 @@ in
       nvim-cmp
       plenary-nvim
     ];
+    nvimRequireCheck = "cmp-npm";
   };
 
   cmp-nvim-lsp-signature-help = super.cmp-nvim-lsp-signature-help.overrideAttrs {
     dependencies = with self; [ nvim-cmp ];
+    nvimRequireCheck = "cmp_nvim_lsp_signature_help";
   };
 
   cmp-nvim-tags = super.cmp-nvim-tags.overrideAttrs {
     dependencies = with self; [ nvim-cmp ];
+    nvimRequireCheck = "cmp_nvim_tags";
   };
 
   cmp-pandoc-nvim = super.cmp-pandoc-nvim.overrideAttrs {
@@ -364,10 +389,12 @@ in
       nvim-cmp
       plenary-nvim
     ];
+    nvimRequireCheck = "cmp_pandoc";
   };
 
   cmp-rg = super.cmp-rg.overrideAttrs {
     dependencies = with self; [ nvim-cmp ];
+    nvimRequireCheck = "cmp-rg";
   };
 
   cmp-snippy = super.cmp-snippy.overrideAttrs {
@@ -375,10 +402,12 @@ in
       nvim-cmp
       nvim-snippy
     ];
+    nvimRequireCheck = "cmp_snippy";
   };
 
   cmp-tabby = super.cmp-tabby.overrideAttrs {
     dependencies = with self; [ nvim-cmp ];
+    nvimRequireCheck = "cmp_tabby";
   };
 
   cmp-tabnine = super.cmp-tabnine.overrideAttrs {
@@ -395,6 +424,7 @@ in
       nvim-cmp
       tmux
     ];
+    nvimRequireCheck = "cmp_tmux";
   };
 
   cmp-vim-lsp = super.cmp-vim-lsp.overrideAttrs {
@@ -409,6 +439,7 @@ in
       nvim-cmp
       vimwiki
     ];
+    nvimRequireCheck = "cmp_vimwiki_tags";
   };
 
   cmp-zsh = super.cmp-zsh.overrideAttrs {
@@ -416,6 +447,7 @@ in
       nvim-cmp
       zsh
     ];
+    nvimRequireCheck = "cmp_zsh";
   };
 
   coc-clangd = buildVimPlugin {
@@ -521,6 +553,7 @@ in
 
         runHook postCheck
       '';
+      nvimRequireCheck = "codeium";
     };
 
   codesnap-nvim =
@@ -592,6 +625,7 @@ in
       make build
       rm ruby/command-t/ext/command-t/*.o
     '';
+    nvimRequireCheck = "wincent.commandt";
   };
 
   competitest-nvim = super.competitest-nvim.overrideAttrs {
@@ -612,6 +646,7 @@ in
 
   compiler-explorer-nvim = super.compiler-explorer-nvim.overrideAttrs {
     dependencies = with self; [ plenary-nvim ];
+    nvimRequireCheck = "compiler-explorer";
   };
 
   compiler-nvim = super.compiler-nvim.overrideAttrs {
@@ -621,6 +656,7 @@ in
 
   completion-buffers = super.completion-buffers.overrideAttrs {
     dependencies = with self; [ completion-nvim ];
+    nvimRequireCheck = "completion_buffers";
   };
 
   completion-tabnine = super.completion-tabnine.overrideAttrs {
@@ -644,6 +680,7 @@ in
       copilot-lua
       plenary-nvim
     ];
+    nvimRequireCheck = "CopilotChat";
   };
 
   copilot-lualine = super.copilot-lualine.overrideAttrs {
@@ -677,6 +714,7 @@ in
 
     # We need some patches so it stops complaining about not being in a venv
     patches = [ ./patches/coq_nvim/emulate-venv.patch ];
+    nvimRequireCheck = "coq";
   };
 
   cord-nvim =
@@ -756,6 +794,7 @@ in
 
   crates-nvim = super.crates-nvim.overrideAttrs {
     dependencies = with self; [ plenary-nvim ];
+    nvimRequireCheck = "crates";
   };
 
   ctrlp-cmatcher = super.ctrlp-cmatcher.overrideAttrs {
@@ -789,6 +828,7 @@ in
 
   ddc-source-lsp = super.ddc-source-lsp.overrideAttrs {
     dependencies = with self; [ ddc-vim ];
+    nvimRequireCheck = "ddc_source_lsp";
   };
 
   ddc-vim = super.ddc-vim.overrideAttrs {
@@ -851,6 +891,7 @@ in
 
   diagram-nvim = super.diagram-nvim.overrideAttrs {
     dependencies = with self; [ image-nvim ];
+    nvimRequireCheck = "diagram";
   };
 
   diffview-nvim = super.diffview-nvim.overrideAttrs {
@@ -878,6 +919,7 @@ in
 
   executor-nvim = super.executor-nvim.overrideAttrs {
     dependencies = with self; [ nui-nvim ];
+    nvimRequireCheck = "executor";
   };
 
   fcitx-vim = super.fcitx-vim.overrideAttrs {
@@ -890,6 +932,7 @@ in
 
   flit-nvim = super.flit-nvim.overrideAttrs {
     dependencies = with self; [ leap-nvim ];
+    nvimRequireCheck = "flit";
   };
 
   forms = super.forms.overrideAttrs {
@@ -933,6 +976,7 @@ in
 
   fuzzy-nvim = super.fuzzy-nvim.overrideAttrs {
     dependencies = with self; [ telescope-fzf-native-nvim ];
+    nvimRequireCheck = "fuzzy_nvim";
   };
 
   fzf-checkout-vim = super.fzf-checkout-vim.overrideAttrs {
@@ -960,6 +1004,8 @@ in
 
   fzf-lua = super.fzf-lua.overrideAttrs {
     propagatedBuildInputs = [ fzf ];
+    # FIXME: address already in use
+    # nvimRequireCheck = "fzf-lua";
   };
 
   fzf-vim = super.fzf-vim.overrideAttrs {
@@ -983,18 +1029,22 @@ in
 
   gitlinker-nvim = super.gitlinker-nvim.overrideAttrs {
     dependencies = with self; [ plenary-nvim ];
+    nvimRequireCheck = "gitlinker";
   };
 
   gitsigns-nvim = super.gitsigns-nvim.overrideAttrs {
     dependencies = with self; [ plenary-nvim ];
+    nvimRequireCheck = "gitsigns";
   };
 
   git-worktree-nvim = super.git-worktree-nvim.overrideAttrs {
     dependencies = with super; [ plenary-nvim ];
+    nvimRequireCheck = "git-worktree";
   };
 
   guard-nvim = super.guard-nvim.overrideAttrs {
     dependencies = with self; [ guard-collection ];
+    nvimRequireCheck = "guard";
   };
 
   hardhat-nvim = super.hardhat-nvim.overrideAttrs {
@@ -1009,26 +1059,34 @@ in
 
   harpoon = super.harpoon.overrideAttrs {
     dependencies = with self; [ plenary-nvim ];
+    nvimRequireCheck = "harpoon";
   };
 
   harpoon2 = super.harpoon2.overrideAttrs {
     dependencies = with self; [ plenary-nvim ];
+    nvimRequireCheck = "harpoon";
   };
 
   haskell-snippets-nvim = super.haskell-snippets-nvim.overrideAttrs {
     dependencies = [ self.luasnip ];
+    nvimRequireCheck = "haskell-snippets";
   };
 
   haskell-scope-highlighting-nvim = super.haskell-scope-highlighting-nvim.overrideAttrs {
     dependencies = with self; [ nvim-treesitter ];
+    nvimRequireCheck = "haskell-scope-highlighting";
   };
 
-  haskell-tools-nvim = neovimUtils.buildNeovimPlugin { luaAttr = luaPackages.haskell-tools-nvim; };
+  haskell-tools-nvim = neovimUtils.buildNeovimPlugin {
+    luaAttr = luaPackages.haskell-tools-nvim;
+    nvimRequireCheck = "haskell-tools";
+  };
 
   hex-nvim = super.hex-nvim.overrideAttrs {
     postPatch = ''
       substituteInPlace lua/hex.lua --replace xxd ${xxd}/bin/xxd
     '';
+    nvimRequireCheck = "hex";
   };
 
   himalaya-vim = super.himalaya-vim.overrideAttrs {
@@ -1093,6 +1151,7 @@ in
 
   jupytext-nvim = super.jupytext-nvim.overrideAttrs {
     passthru.python3Dependencies = ps: [ ps.jupytext ];
+    nvimRequireCheck = "jupytext";
   };
 
   kulala-nvim = super.kulala-nvim.overrideAttrs {
@@ -1105,6 +1164,7 @@ in
       substituteInPlace lua/kulala/config/init.lua \
         --replace 'curl_path = "curl"' 'curl_path = "${lib.getExe curl}"'
     '';
+    nvimRequireCheck = "kulala";
   };
 
   LanguageClient-neovim =
@@ -1146,10 +1206,12 @@ in
 
   lazy-lsp-nvim = super.lazy-lsp-nvim.overrideAttrs {
     dependencies = with self; [ nvim-lspconfig ];
+    nvimRequireCheck = "lazy-lsp";
   };
 
   lazy-nvim = super.lazy-nvim.overrideAttrs {
     patches = [ ./patches/lazy-nvim/no-helptags.patch ];
+    nvimRequireCheck = "lazy";
   };
 
   lean-nvim = super.lean-nvim.overrideAttrs {
@@ -1157,6 +1219,7 @@ in
       nvim-lspconfig
       plenary-nvim
     ];
+    nvimRequireCheck = "lean";
   };
 
   leap-ast-nvim = super.leap-ast-nvim.overrideAttrs {
@@ -1164,6 +1227,7 @@ in
       leap-nvim
       nvim-treesitter
     ];
+    nvimRequireCheck = "leap-ast";
   };
 
   lens-vim = super.lens-vim.overrideAttrs {
@@ -1184,6 +1248,7 @@ in
 
   lir-nvim = super.lir-nvim.overrideAttrs {
     dependencies = with self; [ plenary-nvim ];
+    nvimRequireCheck = "lir";
   };
 
   lsp-progress-nvim = neovimUtils.buildNeovimPlugin {
@@ -1192,14 +1257,24 @@ in
   };
 
   luasnip = super.luasnip.overrideAttrs {
-    dependencies = with self; [ luaPackages.jsregexp ];
+    dependencies = [ luaPackages.jsregexp ];
+    nvimRequireCheck = "luasnip";
   };
 
-  lz-n = neovimUtils.buildNeovimPlugin { luaAttr = luaPackages.lz-n; };
+  lz-n = neovimUtils.buildNeovimPlugin {
+    luaAttr = luaPackages.lz-n;
+    nvimRequireCheck = "lz.n";
+  };
 
-  lze = neovimUtils.buildNeovimPlugin { luaAttr = luaPackages.lze; };
+  lze = neovimUtils.buildNeovimPlugin {
+    luaAttr = luaPackages.lze;
+    nvimRequireCheck = "lze";
+  };
 
-  lzn-auto-require = neovimUtils.buildNeovimPlugin { luaAttr = luaPackages.lzn-auto-require; };
+  lzn-auto-require = neovimUtils.buildNeovimPlugin {
+    luaAttr = luaPackages.lzn-auto-require;
+    nvimRequireCheck = "lzn-auto-require.loader";
+  };
 
   magma-nvim-goose = buildVimPlugin {
     pname = "magma-nvim-goose";
@@ -1261,10 +1336,12 @@ in
       mason-nvim
       nvim-lspconfig
     ];
+    nvimRequireCheck = "mason-lspconfig";
   };
 
   mason-tool-installer-nvim = super.mason-tool-installer-nvim.overrideAttrs {
     dependencies = with self; [ mason-nvim ];
+    nvimRequireCheck = "mason-tool-installer";
   };
 
   meson = buildVimPlugin {
@@ -1330,6 +1407,7 @@ in
         license = lib.licenses.mit;
         maintainers = with lib.maintainers; [ redxtech ];
       };
+      nvimRequireCheck = "moveline";
     };
 
   multicursors-nvim = super.multicursors-nvim.overrideAttrs {
@@ -1337,10 +1415,12 @@ in
       nvim-treesitter
       hydra-nvim
     ];
+    nvimRequireCheck = "multicursors";
   };
 
   ncm2 = super.ncm2.overrideAttrs {
     dependencies = with self; [ nvim-yarp ];
+    nvimRequireCheck = "ncm2";
   };
 
   ncm2-jedi = super.ncm2-jedi.overrideAttrs {
@@ -1369,6 +1449,7 @@ in
 
   neogit = super.neogit.overrideAttrs {
     dependencies = with self; [ plenary-nvim ];
+    nvimRequireCheck = "neogit";
   };
 
   neorg = neovimUtils.buildNeovimPlugin {
@@ -1383,22 +1464,27 @@ in
       nvim-nio
       plenary-nvim
     ];
+    nvimRequirecheck = "neotest";
   };
 
   neotest-gradle = super.neotest-gradle.overrideAttrs {
     dependencies = with self; [ plenary-nvim ];
+    nvimRequirecheck = "neotest-gradle";
   };
 
   neotest-gtest = super.neotest-gtest.overrideAttrs {
     dependencies = [ self.plenary-nvim ];
+    nvimRequirecheck = "neotest-gtest";
   };
 
   neotest-playwright = super.neotest-playwright.overrideAttrs {
     dependencies = [ self.telescope-nvim ];
+    nvimRequirecheck = "neotest-playwright";
   };
 
   neotest-golang = super.neotest-golang.overrideAttrs {
     dependencies = [ self.nvim-dap-go ];
+    nvimRequirecheck = "neotest-golang";
   };
 
   neo-tree-nvim = super.neo-tree-nvim.overrideAttrs {
@@ -1406,30 +1492,37 @@ in
       plenary-nvim
       nui-nvim
     ];
+    nvimRequirecheck = "neo-tree";
   };
 
   noice-nvim = super.noice-nvim.overrideAttrs {
     dependencies = with self; [ nui-nvim ];
+    nvimRequirecheck = "noice";
   };
 
   none-ls-nvim = super.none-ls-nvim.overrideAttrs {
     dependencies = [ self.plenary-nvim ];
+    nvimRequireCheck = "null-ls";
   };
 
   null-ls-nvim = super.null-ls-nvim.overrideAttrs {
     dependencies = with self; [ plenary-nvim ];
+    nvimRequireCheck = "null-ls";
   };
 
   nvim-coverage = super.nvim-coverage.overrideAttrs {
     dependencies = with self; [ plenary-nvim ];
+    nvimRequireCheck = "coverage";
   };
 
   nvim-dap-python = super.nvim-dap-python.overrideAttrs {
     dependencies = with self; [ nvim-dap ];
+    nvimRequireCheck = "dap-python";
   };
 
   nvim-dap-rego = super.nvim-dap-rego.overrideAttrs {
     dependencies = with self; [ nvim-dap ];
+    nvimRequireCheck = "dap-rego";
   };
 
   nvim-dap-ui = super.nvim-dap-ui.overrideAttrs {
@@ -1444,6 +1537,7 @@ in
 
   nvim-dap-rr = super.nvim-dap-rr.overrideAttrs {
     dependencies = [ self.nvim-dap ];
+    nvimRequireCheck = "nvim-dap-rr";
   };
 
   nvim-genghis = super.nvim-genghis.overrideAttrs {
@@ -1455,6 +1549,7 @@ in
 
   nvim-lsputils = super.nvim-lsputils.overrideAttrs {
     dependencies = with self; [ popfix ];
+    nvimRequireCheck = "lsputil.codeAction";
   };
 
   nvim-metals = super.nvim-metals.overrideAttrs {
@@ -1467,6 +1562,8 @@ in
       nvim-lspconfig
       nvim-navic
     ];
+    # TODO: enable after https://github.com/NixOS/nixpkgs/pull/342240 merged
+    # nvimRequireCheck = "nvim-navbuddy";
   };
 
   vim-mediawiki-editor = super.vim-mediawiki-editor.overrideAttrs {
@@ -1501,11 +1598,13 @@ in
       '';
 
       meta.platforms = lib.platforms.linux;
+      nvimRequireCheck = "dbee";
     }
   );
 
   nvim-navic = super.nvim-navic.overrideAttrs {
     dependencies = [ self.nvim-lspconfig ];
+    nvimRequireCheck = "nvim-navic";
   };
 
   nvim-spectre = super.nvim-spectre.overrideAttrs (
@@ -1533,6 +1632,7 @@ in
       postInstall = ''
         ln -s ${spectre_oxi}/lib/libspectre_oxi.* $out/lua/spectre_oxi.so
       '';
+      nvimRequireCheck = "spectre";
     }
   );
 
@@ -1547,14 +1647,17 @@ in
   nvim-treesitter = super.nvim-treesitter.overrideAttrs (
     callPackage ./nvim-treesitter/overrides.nix { } self super
   );
+
   nvim-treesitter-parsers = lib.recurseIntoAttrs self.nvim-treesitter.grammarPlugins;
 
   nvim-ufo = super.nvim-ufo.overrideAttrs {
     dependencies = with self; [ promise-async ];
+    nvimRequireCheck = "ufo";
   };
 
   obsidian-nvim = super.obsidian-nvim.overrideAttrs {
     dependencies = with self; [ plenary-nvim ];
+    nvimRequireCheck = "obsidian";
   };
 
   octo-nvim = super.octo-nvim.overrideAttrs {
@@ -1562,10 +1665,12 @@ in
       telescope-nvim
       plenary-nvim
     ];
+    nvimRequireCheck = "octo";
   };
 
   ollama-nvim = super.ollama-nvim.overrideAttrs {
     dependencies = [ self.plenary-nvim ];
+    nvimRequireCheck = "ollama";
   };
 
   onehalf = super.onehalf.overrideAttrs {
@@ -1581,6 +1686,8 @@ in
       openscad
     ];
 
+    # FIXME: cant find plugin root dir
+    # nvimRequireCheck = "openscad";
     patches = [
       (substituteAll {
         src = ./patches/openscad.nvim/program_paths.patch;
@@ -1593,10 +1700,12 @@ in
 
   orgmode = super.orgmode.overrideAttrs {
     dependencies = with self; [ (nvim-treesitter.withPlugins (p: [ p.org ])) ];
+    nvimRequireCheck = "orgmode";
   };
 
   otter-nvim = super.otter-nvim.overrideAttrs {
     dependencies = [ self.nvim-lspconfig ];
+    nvimRequirecheck = "otter";
   };
 
   overseer-nvim = super.overseer-nvim.overrideAttrs {
@@ -1612,6 +1721,7 @@ in
 
       runHook postCheck
     '';
+    nvimRequireCheck = "overseer";
   };
 
   inherit parinfer-rust;
@@ -1634,6 +1744,7 @@ in
       # we need the 'query' grammer to make
       (nvim-treesitter.withPlugins (p: [ p.query ]))
     ];
+    nvimRequireCheck = "nvim-treesitter-playground";
   };
 
   plenary-nvim = super.plenary-nvim.overrideAttrs {
@@ -1657,6 +1768,7 @@ in
 
   range-highlight-nvim = super.range-highlight-nvim.overrideAttrs {
     dependencies = with self; [ cmd-parser-nvim ];
+    nvimRequireCheck = "range-highlight";
   };
 
   ranger-nvim = super.ranger-nvim.overrideAttrs {
@@ -1665,6 +1777,7 @@ in
     postPatch = ''
       substituteInPlace lua/ranger-nvim.lua --replace '@ranger@' ${ranger}/bin/ranger
     '';
+    nvimRequireCheck = "ranger-nvim";
   };
 
   aider-nvim = super.aider-nvim.overrideAttrs {
@@ -1674,6 +1787,7 @@ in
       substituteInPlace lua/aider.lua --replace '@aider@' ${aider-chat}/bin/aider
       substituteInPlace lua/helpers.lua --replace '@aider@' ${aider-chat}/bin/aider
     '';
+    nvimRequireCheck = "aider";
   };
 
   refactoring-nvim = super.refactoring-nvim.overrideAttrs {
@@ -1681,6 +1795,7 @@ in
       nvim-treesitter
       plenary-nvim
     ];
+    nvimRequireCheck = "refactoring";
   };
 
   # needs  "http" and "json" treesitter grammars too
@@ -1692,19 +1807,33 @@ in
         p.json
       ]))
     ];
+    nvimRequireCheck = "rest-nvim";
   };
 
-  rocks-nvim = neovimUtils.buildNeovimPlugin { luaAttr = luaPackages.rocks-nvim; };
+  rocks-nvim = neovimUtils.buildNeovimPlugin {
+    luaAttr = luaPackages.rocks-nvim;
+    nvimRequireCheck = "rocks";
+  };
 
-  rocks-config-nvim = neovimUtils.buildNeovimPlugin { luaAttr = luaPackages.rocks-config-nvim; };
+  rocks-config-nvim = neovimUtils.buildNeovimPlugin {
+    luaAttr = luaPackages.rocks-config-nvim;
+    nvimRequireCheck = "rocks-config";
+  };
 
   roslyn-nvim = super.roslyn-nvim.overrideAttrs {
     dependencies = with self; [ nvim-lspconfig ];
+    nvimRequireCheck = "roslyn";
   };
 
-  rtp-nvim = neovimUtils.buildNeovimPlugin { luaAttr = luaPackages.rtp-nvim; };
+  rtp-nvim = neovimUtils.buildNeovimPlugin {
+    luaAttr = luaPackages.rtp-nvim;
+    nvimRequireCheck = "rtp_nvim";
+  };
 
-  rustaceanvim = neovimUtils.buildNeovimPlugin { luaAttr = luaPackages.rustaceanvim; };
+  rustaceanvim = neovimUtils.buildNeovimPlugin {
+    luaAttr = luaPackages.rustaceanvim;
+    nvimRequireCheck = "rustaceanvim";
+  };
 
   sg-nvim = super.sg-nvim.overrideAttrs (
     old:
@@ -1742,6 +1871,7 @@ in
         mkdir -p $out/target/debug
         ln -s ${sg-nvim-rust}/{bin,lib}/* $out/target/debug
       '';
+      nvimRequireCheck = "sg";
     }
   );
 
@@ -1816,6 +1946,7 @@ in
         changelog = "https://github.com/michaelb/sniprun/blob/v${version}/CHANGELOG.md";
         maintainers = with lib.maintainers; [ GaetanLepage ];
       };
+      nvimRequireCheck = "sniprun";
     };
 
   # The GitHub repository returns 404, which breaks the update script
@@ -1848,10 +1979,12 @@ in
 
   ssr = super.ssr-nvim.overrideAttrs {
     dependencies = with self; [ nvim-treesitter ];
+    nvimRequireCheck = "ssr";
   };
 
   startup-nvim = super.startup-nvim.overrideAttrs {
     dependencies = with super; [ plenary-nvim ];
+    nvimRequireCheck = "startup";
   };
 
   statix = buildVimPlugin rec {
@@ -1874,6 +2007,7 @@ in
       substituteInPlace lua/stylish/components/menu.lua --replace xdotool ${xdotool}/bin/xdotool
       substituteInPlace lua/stylish/components/menu.lua --replace xwininfo ${xorg.xwininfo}/bin/xwininfo
     '';
+    nvimRequireCheck = "stylish";
   };
 
   sved =
@@ -1925,6 +2059,7 @@ in
   syntax-tree-surfer = super.syntax-tree-surfer.overrideAttrs {
     dependencies = with self; [ nvim-treesitter ];
     meta.maintainers = with lib.maintainers; [ callumio ];
+    nvimRequireCheck = "syntax-tree-surfer";
   };
 
   taskwarrior3 = buildVimPlugin {
@@ -2027,6 +2162,7 @@ in
 
   tssorter-nvim = super.tssorter-nvim.overrideAttrs {
     dependencies = with self; [ nvim-treesitter ];
+    nvimRequireCheck = "tssorter";
   };
 
   tup =
@@ -2052,6 +2188,7 @@ in
       nvim-lspconfig
       plenary-nvim
     ];
+    nvimRequireCheck = "typescript-tools";
   };
 
   unicode-vim =
@@ -2479,6 +2616,7 @@ in
 
   wtf-nvim = super.wtf-nvim.overrideAttrs {
     dependencies = with self; [ nui-nvim ];
+    nvimRequireCheck = "wtf";
   };
 
   YankRing-vim = super.YankRing-vim.overrideAttrs {
@@ -2487,6 +2625,7 @@ in
 
   yazi-nvim = super.yazi-nvim.overrideAttrs {
     dependencies = with self; [ plenary-nvim ];
+    nvimRequireCheck = "yazi";
   };
 
   YouCompleteMe = super.YouCompleteMe.overrideAttrs {
