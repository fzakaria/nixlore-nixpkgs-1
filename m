From: "PerchunPak" <git@perchun.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.ranger-nvim: init at 2024-02-09
Date: Sun, 21 Apr 2024 13:23:30 +0000
Message-ID: <305738.patch.46ba1beea6c7@nixpkgs.nixlore.dev>
In-Reply-To: <305738@nixpkgs.nixlore.dev>
References: <305738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/305738/commits/46ba1beea6c7e771447c2e0626d857a3898c9ecc
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/generated.nix         | 12 ++++++++++
 .../editors/vim/plugins/overrides.nix         |  9 ++++++++
 .../patches/ranger.nvim/fix-paths.patch       | 22 +++++++++++++++++++
 .../editors/vim/plugins/vim-plugin-names      |  1 +
 4 files changed, 44 insertions(+)
 create mode 100644 pkgs/applications/editors/vim/plugins/patches/ranger.nvim/fix-paths.patch

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index c466fa55354e..9a7a06afaead 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -9653,6 +9653,18 @@ final: prev:
     meta.homepage = "https://github.com/winston0410/range-highlight.nvim/";
   };
 
+  ranger-nvim = buildVimPlugin {
+    pname = "ranger.nvim";
+    version = "2024-02-09";
+    src = fetchFromGitHub {
+      owner = "kelly-lin";
+      repo = "ranger.nvim";
+      rev = "d3b032feee6b3b0cf923222f260523e2bd7f3ad3";
+      sha256 = "07c0rri7v0z9hjdj3vqsqjms43y2a9kqqac2s5is7ksz2hqi5yzj";
+    };
+    meta.homepage = "https://github.com/kelly-lin/ranger.nvim/";
+  };
+
   ranger-vim = buildVimPlugin {
     pname = "ranger.vim";
     version = "2021-12-13";
diff --git a/pkgs/applications/editors/vim/plugins/overrides.nix b/pkgs/applications/editors/vim/plugins/overrides.nix
index fb98d04ee0e7..34dab6d4605f 100644
--- a/pkgs/applications/editors/vim/plugins/overrides.nix
+++ b/pkgs/applications/editors/vim/plugins/overrides.nix
@@ -40,6 +40,7 @@
 , pandoc
 , parinfer-rust
 , phpactor
+, ranger
 , ripgrep
 , skim
 , sqlite
@@ -1381,6 +1382,14 @@
     dependencies = with self; [ cmd-parser-nvim ];
   };
 
+  ranger-nvim = super.ranger-nvim.overrideAttrs {
+    patches = [ ./patches/ranger.nvim/fix-paths.patch ];
+
+    postPatch = ''
+      substituteInPlace lua/ranger-nvim.lua --replace '@ranger@' ${ranger}
+    '';
+  };
+
   refactoring-nvim = super.refactoring-nvim.overrideAttrs {
     dependencies = with self; [ nvim-treesitter plenary-nvim ];
   };
diff --git a/pkgs/applications/editors/vim/plugins/patches/ranger.nvim/fix-paths.patch b/pkgs/applications/editors/vim/plugins/patches/ranger.nvim/fix-paths.patch
new file mode 100644
index 000000000000..496df312b4c7
--- /dev/null
+++ b/pkgs/applications/editors/vim/plugins/patches/ranger.nvim/fix-paths.patch
@@ -0,0 +1,22 @@
+diff --git a/lua/ranger-nvim.lua b/lua/ranger-nvim.lua
+index 3b18880..78eb9db 100644
+--- a/lua/ranger-nvim.lua
++++ b/lua/ranger-nvim.lua
+@@ -109,7 +109,7 @@ local function build_ranger_cmd(select_current_file)
+ 	end
+ 	local selectfile_flag = select_current_file and " --selectfile=" .. selected_file or ""
+ 	return string.format(
+-		"ranger --choosefiles=%s %s %s",
++		"@ranger@ --choosefiles=%s %s %s",
+ 		SELECTED_FILEPATH,
+ 		selectfile_flag,
+ 		create_ranger_cmd_flags(create_cmd_values(opts.keybinds))
+@@ -182,7 +182,7 @@ end
+ ---Opens ranger and open selected files on exit.
+ ---@param select_current_file boolean|nil open ranger and select the current file. Defaults to true.
+ function M.open(select_current_file)
+-	if vim.fn.executable("ranger") ~= 1 then
++	if vim.fn.executable("@ranger@") ~= 1 then
+ 		vim.api.nvim_err_write(
+ 			"ranger executable not found, please check that ranger is installed and is in your path\n"
+ 		)
diff --git a/pkgs/applications/editors/vim/plugins/vim-plugin-names b/pkgs/applications/editors/vim/plugins/vim-plugin-names
index 696152328e1f..f50dec18ed24 100644
--- a/pkgs/applications/editors/vim/plugins/vim-plugin-names
+++ b/pkgs/applications/editors/vim/plugins/vim-plugin-names
@@ -811,6 +811,7 @@ https://gitlab.com/HiPhish/rainbow-delimiters.nvim,HEAD,
 https://github.com/kien/rainbow_parentheses.vim/,,
 https://github.com/vim-scripts/random.vim/,,
 https://github.com/winston0410/range-highlight.nvim/,,
+https://github.com/kelly-lin/ranger.nvim/,,
 https://github.com/rafaqz/ranger.vim/,,
 https://github.com/vim-scripts/rcshell.vim/,,
 https://github.com/ryvnf/readline.vim/,,
