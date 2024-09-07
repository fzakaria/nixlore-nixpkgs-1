From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.nvim-treesitter: workaround for duplicate grammars
Date: Sat, 07 Sep 2024 13:59:44 +0000
Message-ID: <339589.c2335196069@nixpkgs.nixlore.dev>
In-Reply-To: <339589@nixpkgs.nixlore.dev>
References: <339589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/339589#issuecomment-2335196069
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started getting this error messages when starting neovim after the last update:
```
Error detected while processing BufReadPost Autocommands for "*":
Error executing lua callback: ...-neovim-unwrapped-0.10.1/share/nvim/runtime/filetype.lua:35: Error executing lua: ...-neovim-unwrapped-0.10.1/share/nvim/runtime/filetype.lua:36: BufReadPost
 Autocommands for "*"..FileType Autocommands for "*": Vim(append):Error executing lua callback: ....10.1/share/nvim/runtime/lua/vim/treesitter/language.lua:112: Failed to load parser for lan
guage 'nix': uv_dlopen: no error
stack traceback:
        [C]: in function '_ts_add_language'
        ....10.1/share/nvim/runtime/lua/vim/treesitter/language.lua:112: in function 'add'
        ...1/share/nvim/runtime/lua/vim/treesitter/languagetree.lua:111: in function 'new'
        ...wrapped-0.10.1/share/nvim/runtime/lua/vim/treesitter.lua:41: in function '_create_parser'
        ...wrapped-0.10.1/share/nvim/runtime/lua/vim/treesitter.lua:108: in function 'get_parser'
        ...wrapped-0.10.1/share/nvim/runtime/lua/vim/treesitter.lua:416: in function 'start'
        .../start/nvim-treesitter/lua/nvim-treesitter/highlight.lua:20: in function 'attach'
        ...es/start/nvim-treesitter/lua/nvim-treesitter/configs.lua:509: in function 'attach_module'
        ...es/start/nvim-treesitter/lua/nvim-treesitter/configs.lua:532: in function 'reattach_module'
        ...es/start/nvim-treesitter/lua/nvim-treesitter/configs.lua:133: in function <...es/start/nvim-treesitter/lua/nvim-treesitter/configs.lua:132>
        [C]: in function 'nvim_cmd'
        ...-neovim-unwrapped-0.10.1/share/nvim/runtime/filetype.lua:36: in function <...-neovim-unwrapped-0.10.1/share/nvim/runtime/filetype.lua:35>
        [C]: in function 'nvim_buf_call'
        ...-neovim-unwrapped-0.10.1/share/nvim/runtime/filetype.lua:35: in function <...-neovim-unwrapped-0.10.1/share/nvim/runtime/filetype.lua:10>
stack traceback:
        [C]: in function 'nvim_cmd'
        ...-neovim-unwrapped-0.10.1/share/nvim/runtime/filetype.lua:36: in function <...-neovim-unwrapped-0.10.1/share/nvim/runtime/filetype.lua:35>
        [C]: in function 'nvim_buf_call'
        ...-neovim-unwrapped-0.10.1/share/nvim/runtime/filetype.lua:35: in function <...-neovim-unwrapped-0.10.1/share/nvim/runtime/filetype.lua:10>
stack traceback:
        [C]: in function 'nvim_buf_call'
        ...-neovim-unwrapped-0.10.1/share/nvim/runtime/filetype.lua:35: in function <...-neovim-unwrapped-0.10.1/share/nvim/runtime/filetype.lua:10>
```
Could this be related?
