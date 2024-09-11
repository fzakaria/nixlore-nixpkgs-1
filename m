From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] vimPlugins: truly resolve github repository redirects
Date: Wed, 11 Sep 2024 04:43:27 +0000
Message-ID: <341146.patch.395d9b67e322@nixpkgs.nixlore.dev>
In-Reply-To: <341146@nixpkgs.nixlore.dev>
References: <341146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341146/commits/395d9b67e322688a61c291b22057f16ee99b9bec
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the update script, there was a bug where some deprecations in
`deprecated.json` were not deleted from the index file. And everything
the script did was updating deprecation dates.

This commit properly updates deprecated plugins and modifies dates to
actual ones.
---
 .../editors/vim/plugins/deprecated.json       | 14 ++---
 .../editors/vim/plugins/vim-plugin-names      | 58 +++++++++----------
 2 files changed, 36 insertions(+), 36 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/deprecated.json b/pkgs/applications/editors/vim/plugins/deprecated.json
index c637246c92ad..1c794d394080 100644
--- a/pkgs/applications/editors/vim/plugins/deprecated.json
+++ b/pkgs/applications/editors/vim/plugins/deprecated.json
@@ -1,10 +1,10 @@
 {
     "TrueZen-nvim": {
-        "date": "2022-09-02",
+        "date": "2022-07-27",
         "new": "true-zen-nvim"
     },
     "compe-tmux": {
-        "date": "2021-12-21",
+        "date": "2021-12-07",
         "new": "cmp-tmux"
     },
     "taskwarrior": {
@@ -12,11 +12,11 @@
         "new": "taskwarrior3 or taskwarrior2"
     },
     "fern-vim": {
-        "date": "2024-05-28",
+        "date": "2024-05-12",
         "new": "vim-fern"
     },
     "gina-vim": {
-        "date": "2024-08-05",
+        "date": "2024-05-12",
         "new": "vim-gina"
     },
     "gist-vim": {
@@ -28,7 +28,7 @@
         "new": "lspsaga-nvim"
     },
     "lua-dev-nvim": {
-        "date": "2022-10-20",
+        "date": "2022-10-14",
         "new": "neodev-nvim"
     },
     "nvchad-extensions": {
@@ -36,7 +36,7 @@
         "new": "nvchad-ui"
     },
     "nvim-base16": {
-        "date": "2024-03-16",
+        "date": "2024-02-15",
         "new": "base16-nvim"
     },
     "nvim-bufferline-lua": {
@@ -64,7 +64,7 @@
         "new": "vim-suda"
     },
     "vim-fsharp": {
-        "date": "2024-08-05",
+        "date": "2024-03-16",
         "new": "zarchive-vim-fsharp"
     },
     "vim-jade": {
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 291c03b6f4ff..6d945652455d 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -111,7 +111,7 @@ https://github.com/jlanzarotta/bufexplorer/,,
 https://github.com/AndrewRadev/bufferize.vim/,HEAD,
 https://github.com/akinsho/bufferline.nvim/,,
 https://github.com/kwkarlwang/bufjump.nvim/,HEAD,
-https://github.com/dkarter/bullets.vim/,,
+https://github.com/bullets-vim/bullets.vim/,,
 https://github.com/mattn/calendar-vim/,,mattn-calendar-vim
 https://github.com/itchyny/calendar.vim/,,
 https://github.com/bkad/camelcasemotion/,,
@@ -243,7 +243,7 @@ https://github.com/scottmckendry/cyberdream.nvim/,,
 https://github.com/ptdewey/darkearth-nvim/,HEAD,
 https://github.com/dart-lang/dart-vim-plugin/,,
 https://github.com/rizzatti/dash.vim/,HEAD,
-https://github.com/glepnir/dashboard-nvim/,,
+https://github.com/nvimdev/dashboard-nvim/,,
 https://github.com/Shougo/ddc-filter-matcher_head/,HEAD,
 https://github.com/Shougo/ddc-filter-sorter_rank/,HEAD,
 https://github.com/Shougo/ddc-source-lsp/,HEAD,
@@ -353,7 +353,6 @@ https://github.com/jsfaint/gen_tags.vim/,,
 https://github.com/gentoo/gentoo-syntax/,,
 https://github.com/ndmitchell/ghcid/,,
 https://github.com/eagletmt/ghcmod-vim/,,
-https://github.com/lambdalisue/gina.vim/,,
 https://github.com/f-person/git-blame.nvim/,,
 https://github.com/akinsho/git-conflict.nvim/,HEAD,
 https://github.com/rhysd/git-messenger.vim/,,
@@ -485,7 +484,7 @@ https://github.com/ggandor/lightspeed.nvim/,,
 https://github.com/junegunn/limelight.vim/,,
 https://github.com/lf-lang/lingua-franca.vim/,,
 https://github.com/tamago324/lir.nvim/,,
-https://github.com/tami5/lispdocs.nvim/,,
+https://github.com/kkharji/lispdocs.nvim/,,
 https://github.com/ldelossa/litee-calltree.nvim/,,
 https://github.com/ldelossa/litee-filetree.nvim/,,
 https://github.com/ldelossa/litee-symboltree.nvim/,,
@@ -503,7 +502,7 @@ https://github.com/nvim-lua/lsp_extensions.nvim/,,
 https://git.sr.ht/~whynothugo/lsp_lines.nvim,,
 https://github.com/ray-x/lsp_signature.nvim/,,
 https://github.com/lspcontainers/lspcontainers.nvim/,,
-https://github.com/onsails/lspkind-nvim/,,
+https://github.com/onsails/lspkind.nvim/,,
 https://github.com/nvimdev/lspsaga.nvim/,,
 https://github.com/barreiroleo/ltex_extra.nvim/,HEAD,
 https://github.com/arkav/lualine-lsp-progress/,,
@@ -516,7 +515,6 @@ https://github.com/Bilal2453/luvit-meta/,HEAD,
 https://github.com/WhiteBlackGoose/magma-nvim-goose/,HEAD,
 https://github.com/winston0410/mark-radar.nvim/,HEAD,
 https://github.com/iamcco/markdown-preview.nvim/,,
-https://github.com/MeanderingProgrammer/markdown.nvim/,,render-markdown
 https://github.com/tadmccorkle/markdown.nvim/,HEAD,
 https://github.com/David-Kunz/markid/,HEAD,
 https://github.com/chentoast/marks.nvim/,,
@@ -533,7 +531,7 @@ https://github.com/savq/melange-nvim/,,
 https://github.com/lsig/messenger.nvim/,HEAD,
 https://github.com/xero/miasma.nvim/,,
 https://github.com/dasupradyumna/midnight.nvim/,,
-https://github.com/phaazon/mind.nvim/,HEAD,
+https://github.com/hadronized/mind.nvim/,HEAD,
 https://github.com/echasnovski/mini.nvim/,,
 https://github.com/wfxr/minimap.vim/,,
 https://github.com/jghauser/mkdir.nvim/,main,
@@ -602,7 +600,7 @@ https://github.com/weilbith/neotest-gradle/,HEAD,
 https://github.com/alfaix/neotest-gtest/,HEAD,
 https://github.com/MrcJkb/neotest-haskell/,HEAD,
 https://github.com/rcasia/neotest-java/,HEAD,
-https://github.com/haydenmeade/neotest-jest/,HEAD,
+https://github.com/nvim-neotest/neotest-jest/,HEAD,
 https://github.com/zidhuss/neotest-minitest/,HEAD,
 https://github.com/theutz/neotest-pest/,HEAD,
 https://github.com/olimorris/neotest-phpunit/,HEAD,
@@ -662,7 +660,7 @@ https://github.com/ojroques/nvim-bufdel/,,
 https://github.com/roxma/nvim-cm-racer/,,
 https://github.com/hrsh7th/nvim-cmp/,,
 https://github.com/weilbith/nvim-code-action-menu/,,
-https://github.com/noib3/nvim-cokeline/,HEAD,
+https://github.com/willothy/nvim-cokeline/,HEAD,
 https://github.com/nvchad/nvim-colorizer.lua/,,
 https://github.com/terrortylor/nvim-comment/,,
 https://github.com/hrsh7th/nvim-compe/,,
@@ -732,7 +730,7 @@ https://github.com/kylechui/nvim-surround/,main,
 https://github.com/svermeulen/nvim-teal-maker/,HEAD,
 https://github.com/norcalli/nvim-terminal.lua/,,
 https://github.com/klen/nvim-test/,,
-https://github.com/kyazdani42/nvim-tree.lua/,,
+https://github.com/nvim-tree/nvim-tree.lua/,,
 https://github.com/nvim-treesitter/nvim-treesitter/,,
 https://github.com/nvim-treesitter/nvim-treesitter-context/,,
 https://github.com/RRethy/nvim-treesitter-endwise/,HEAD,
@@ -745,15 +743,15 @@ https://github.com/joosepalviste/nvim-ts-context-commentstring/,,
 https://github.com/kevinhwang91/nvim-ufo/,HEAD,
 https://github.com/samjwill/nvim-unception/,HEAD,
 https://github.com/chrisgrieser/nvim-various-textobjs/,HEAD,
-https://github.com/kyazdani42/nvim-web-devicons/,,
+https://github.com/nvim-tree/nvim-web-devicons/,,
 https://github.com/AckslD/nvim-whichkey-setup.lua/,,
 https://github.com/s1n7ax/nvim-window-picker/,HEAD,
 https://github.com/roxma/nvim-yarp/,,
-https://github.com/haringsrob/nvim_context_vt/,,
+https://github.com/andersevenrud/nvim_context_vt/,,
 https://github.com/neovim/nvimdev.nvim/,,
-https://github.com/nvchad/nvterm/,HEAD,
+https://github.com/zbirenbaum/nvterm/,HEAD,
 https://github.com/epwalsh/obsidian.nvim/,HEAD,
-https://github.com/glepnir/oceanic-material/,,
+https://github.com/nvimdev/oceanic-material/,,
 https://github.com/mhartington/oceanic-next/,,
 https://github.com/pwntester/octo.nvim/,,
 https://github.com/stevearc/oil.nvim/,HEAD,
@@ -832,6 +830,7 @@ https://github.com/theprimeagen/refactoring.nvim/,,
 https://github.com/tversteeg/registers.nvim/,,
 https://github.com/vladdoster/remember.nvim/,,
 https://github.com/filipdutescu/renamer.nvim/,,
+https://github.com/MeanderingProgrammer/render-markdown.nvim/,,render-markdown
 https://github.com/gabrielpoca/replacer.nvim/,HEAD,
 https://github.com/NTBBloodbath/rest.nvim/,,
 https://github.com/vim-scripts/restore_view.vim/,HEAD,restore-view-vim
@@ -857,7 +856,7 @@ https://github.com/megaannum/self/,,
 https://github.com/jaxbot/semantic-highlight.vim/,,
 https://github.com/numirias/semshi/,,
 https://github.com/junegunn/seoul256.vim/,,
-https://github.com/tjdevries/sg.nvim/,HEAD,
+https://github.com/sourcegraph/sg.nvim/,HEAD,
 https://github.com/osyo-manga/shabadou.vim/,,
 https://github.com/AndrewRadev/sideways.vim/,,
 https://github.com/lotabout/skim.vim/,,
@@ -883,7 +882,7 @@ https://github.com/stsewd/sphinx.nvim/,,
 https://github.com/sjl/splice.vim/,,
 https://github.com/vimlab/split-term.vim/,,
 https://github.com/AndrewRadev/splitjoin.vim/,,
-https://github.com/tami5/sqlite.lua/,,
+https://github.com/kkharji/sqlite.lua/,,
 https://github.com/srcery-colors/srcery-vim/,,
 https://github.com/chr4/sslsecure.vim/,,
 https://github.com/cshuaimin/ssr.nvim/,HEAD,
@@ -892,7 +891,7 @@ https://github.com/tamton-aquib/staline.nvim/,main,
 https://github.com/eigenfoo/stan-vim/,,
 https://github.com/josegamez82/starrynight/,HEAD,
 https://github.com/darfink/starsearch.vim/,,
-https://github.com/startup-nvim/startup.nvim/,HEAD,
+https://github.com/max397574/startup.nvim/,HEAD,
 https://github.com/luukvbaal/statuscol.nvim/,,
 https://github.com/arnamak/stay-centered.nvim/,HEAD,
 https://github.com/folke/styler.nvim/,,
@@ -923,7 +922,7 @@ https://github.com/themaxmarchuk/tailwindcss-colors.nvim/,HEAD,
 https://github.com/wellle/targets.vim/,,
 https://github.com/tools-life/taskwiki/,,
 https://github.com/tomtom/tcomment_vim/,,
-https://github.com/renerocksai/telekasten.nvim/,,
+https://github.com/nvim-telekasten/telekasten.nvim/,,
 https://github.com/GustavoKatel/telescope-asynctasks.nvim/,,
 https://github.com/nvim-telescope/telescope-cheat.nvim/,,
 https://github.com/fannheyward/telescope-coc.nvim/,,
@@ -1146,14 +1145,14 @@ https://github.com/dcharbon/vim-flatbuffers/,,
 https://github.com/voldikss/vim-floaterm/,,
 https://github.com/rbong/vim-flog/,,
 https://github.com/thosakwe/vim-flutter/,,
-https://github.com/fsharp/vim-fsharp/,,
 https://github.com/thinca/vim-ft-diff_fold/,,
 https://github.com/tommcdo/vim-fubitive/,,
 https://github.com/tpope/vim-fugitive/,,
 https://github.com/maxjacobson/vim-fzf-coauthorship/,,
-https://github.com/Shirk/vim-gas/,,
+https://github.com/HealsCodes/vim-gas/,,
 https://github.com/ruanyl/vim-gh-line/,,
 https://github.com/raghur/vim-ghost/,,
+https://github.com/lambdalisue/vim-gina/,,
 https://github.com/mattn/vim-gist/,,
 https://github.com/lambdalisue/vim-gista/,,
 https://github.com/tpope/vim-git/,,
@@ -1192,7 +1191,7 @@ https://github.com/w0ng/vim-hybrid/,,
 https://github.com/kristijanhusak/vim-hybrid-material/,,
 https://github.com/noc7c9/vim-iced-coffee-script/,,
 https://github.com/RRethy/vim-illuminate/,,
-https://github.com/nathanaelkane/vim-indent-guides/,,
+https://github.com/preservim/vim-indent-guides/,,
 https://github.com/michaeljsmith/vim-indent-object/,,
 https://github.com/jeetsukumaran/vim-indentwise/,,
 https://github.com/henrik/vim-indexed-search/,,
@@ -1222,7 +1221,7 @@ https://github.com/ludovicchabant/vim-lawrencium/,,
 https://github.com/hecal3/vim-leader-guide/,,
 https://github.com/mk12/vim-lean/,,
 https://github.com/ledger/vim-ledger/,,
-https://github.com/reedes/vim-lexical/,HEAD,
+https://github.com/preservim/vim-lexical/,HEAD,
 https://github.com/lfe-support/vim-lfe/,,
 https://github.com/josa42/vim-lightline-coc/,,
 https://github.com/tommcdo/vim-lion/,,
@@ -1293,7 +1292,7 @@ https://github.com/vim-pandoc/vim-pandoc-after/,,
 https://github.com/vim-pandoc/vim-pandoc-syntax/,,
 https://github.com/yorickpeterse/vim-paper/,HEAD,
 https://github.com/bhurlow/vim-parinfer/,,
-https://github.com/sickill/vim-pasta/,,
+https://github.com/ku1ik/vim-pasta/,,
 https://github.com/tpope/vim-pathogen/,,
 https://github.com/junegunn/vim-peekaboo/,,
 https://github.com/preservim/vim-pencil/,,
@@ -1308,7 +1307,7 @@ https://github.com/haya14busa/vim-poweryank/,,
 https://github.com/prettier/vim-prettier/,,
 https://github.com/thinca/vim-prettyprint/,,
 https://github.com/meain/vim-printer/,HEAD,
-https://github.com/pantharshit00/vim-prisma/,,
+https://github.com/prisma/vim-prisma/,,
 https://github.com/tpope/vim-projectionist/,,
 https://github.com/dhruvasagar/vim-prosession/,,
 https://github.com/uarun/vim-protobuf/,,
@@ -1369,7 +1368,7 @@ https://github.com/dstein64/vim-startuptime/,,
 https://github.com/axelf4/vim-strip-trailing-whitespace/,,
 https://github.com/nbouscal/vim-stylish-haskell/,,
 https://github.com/alx741/vim-stylishask/,,
-https://github.com/arzg/vim-substrata/,HEAD,
+https://github.com/lunacookies/vim-substrata/,HEAD,
 https://github.com/svermeulen/vim-subversive/,,
 https://github.com/lambdalisue/vim-suda/,,
 https://github.com/tpope/vim-surround/,,
@@ -1429,7 +1428,7 @@ https://github.com/joonty/vim-xdebug/,,
 https://github.com/lyokha/vim-xkbswitch/,,
 https://github.com/mg979/vim-xtabline/,,
 https://github.com/stephpy/vim-yaml/,,
-https://github.com/mindriot101/vim-yapf/,,
+https://github.com/simonrw/vim-yapf/,,
 https://github.com/michal-h21/vim-zettel/,HEAD,
 https://github.com/dag/vim2hs/,,
 https://github.com/monkoose/vim9-stargate/,HEAD,
@@ -1479,16 +1478,17 @@ https://github.com/HerringtonDarkholme/yats.vim/,,
 https://github.com/mikavilpas/yazi.nvim/,HEAD,
 https://github.com/lucasew/yescapsquit.vim/,HEAD,
 https://github.com/elkowar/yuck.vim/,HEAD,
+https://github.com/fsharp/zarchive-vim-fsharp/,,
 https://github.com/KabbAmine/zeavim.vim/,,
 https://github.com/swaits/zellij-nav.nvim/,HEAD,
 https://github.com/Lilja/zellij.nvim/,HEAD,
 https://github.com/folke/zen-mode.nvim/,,
-https://github.com/mcchrish/zenbones.nvim/,HEAD,
+https://github.com/zenbones-theme/zenbones.nvim/,HEAD,
 https://github.com/jnurmine/zenburn/,,
 https://github.com/phha/zenburn.nvim/,,phha-zenburn
-https://github.com/glepnir/zephyr-nvim/,,
+https://github.com/nvimdev/zephyr-nvim/,,
 https://github.com/ziglang/zig.vim/,,
-https://github.com/mickael-menu/zk-nvim/,HEAD,
+https://github.com/zk-org/zk-nvim/,HEAD,
 https://github.com/troydm/zoomwintab.vim/,,
 https://github.com/nanotee/zoxide.vim/,,
 https://github.com/joerdav/templ.vim,HEAD,
