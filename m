From: "nvimtor" <nvimtor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.leetcode-nvim: init at 2024-06-27
Date: Mon, 14 Oct 2024 07:40:55 +0000
Message-ID: <340378.c2410302053@nixpkgs.nixlore.dev>
In-Reply-To: <340378@nixpkgs.nixlore.dev>
References: <340378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/340378#issuecomment-2410302053
X-GitHub-Login: nvimtor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@GaetanLepage Great, it does fail without `plenary.nvim`: 

```
error: builder for '/nix/store/xl6s5s6ahy5ih6bw1cpnnznplrh31scc-vimplugin-leetcode.nvim-2024-06-27.drv' failed with exit code 1;
       last 30 log lines:
       > Executing vimCommandCheckHook
       > Running phase: neovimRequireCheckHook
       > Executing neovimRequireCheckHook
       > Check whether the following module can be imported: leetcode
       > Error detected while processing pre-vimrc command line:
       > E5108: Error executing lua ...in-leetcode.nvim-2024-06-27/lua/leetcode/config/init.lua:2: module 'plenary.path' not found:
       >  no field package.preload['plenary.path']
       >       no file './plenary/path.lua'
       >   no file '/nix/store/m8nihfxqggb2zgvvd7nd7rmd8rb3y52h-luajit-2.1.1713773202/share/luajit-2.1/plenary/path.lua'
       >  no file '/usr/local/share/lua/5.1/plenary/path.lua'
       >    no file '/usr/local/share/lua/5.1/plenary/path/init.lua'
       >       no file '/nix/store/m8nihfxqggb2zgvvd7nd7rmd8rb3y52h-luajit-2.1.1713773202/share/lua/5.1/plenary/path.lua'
       >     no file '/nix/store/m8nihfxqggb2zgvvd7nd7rmd8rb3y52h-luajit-2.1.1713773202/share/lua/5.1/plenary/path/init.lua'
       >        no file './plenary/path.so'
       >    no file '/usr/local/lib/lua/5.1/plenary/path.so'
       >       no file '/nix/store/m8nihfxqggb2zgvvd7nd7rmd8rb3y52h-luajit-2.1.1713773202/lib/lua/5.1/plenary/path.so'
       >        no file '/usr/local/lib/lua/5.1/loadall.so'
       >    no file './plenary.so'
       >         no file '/usr/local/lib/lua/5.1/plenary.so'
       >    no file '/nix/store/m8nihfxqggb2zgvvd7nd7rmd8rb3y52h-luajit-2.1.1713773202/lib/lua/5.1/plenary.so'
       >     no file '/usr/local/lib/lua/5.1/loadall.so'
       > stack traceback:
       >  [C]: in function 'require'
       >     ...in-leetcode.nvim-2024-06-27/lua/leetcode/config/init.lua:2: in main chunk
       >   [C]: in function 'require'
       >     ...ffvi-vimplugin-leetcode.nvim-2024-06-27/lua/leetcode.lua:1: in main chunk
       >   [C]: in function 'require'
       >     [string ":lua"]:1: in main chunk
       > Entering Ex mode.  Type "visual" to go to Normal mode.
       > :
       For full logs, run 'nix log /nix/store/xl6s5s6ahy5ih6bw1cpnnznplrh31scc-vimplugin-leetcode.nvim-2024-06-27.drv'.
error: 1 dependencies of derivation '/nix/store/6jir5jw9w1j6xnzf8sjhnkg5zliblabs-neovim-0.10.2.drv' failed to build
```
