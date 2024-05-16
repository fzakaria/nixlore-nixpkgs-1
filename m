From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neovim: 0.9.5 -> 0.10.0
Date: Thu, 16 May 2024 21:57:50 +0000
Message-ID: <311047.c2116272660@nixpkgs.nixlore.dev>
In-Reply-To: <311047@nixpkgs.nixlore.dev>
References: <311047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/311047#issuecomment-2116272660
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, trying to play with it using:
`nix run github:nixos/nixpkgs#neovim` and then typing `:h commenting` I get the following error:
```
Error in decoration provider treesitter/highlighter.win:
Error executing lua: ...d-0.10.0/share/nvim/runtime/lua/vim/treesitter/query.lua:252: Query error at 58:2. Invalid node type
 "modeline":
(modeline) @keyword.directive
 ^

stack traceback:
        [C]: in function '_ts_parse_query'
        ...d-0.10.0/share/nvim/runtime/lua/vim/treesitter/query.lua:252: in function 'fn'
        ...pped-0.10.0/share/nvim/runtime/lua/vim/func/_memoize.lua:58: in function 'fn'
        ...pped-0.10.0/share/nvim/runtime/lua/vim/func/_memoize.lua:58: in function 'get'
        ....0/share/nvim/runtime/lua/vim/treesitter/highlighter.lua:28: in function 'new'
        ....0/share/nvim/runtime/lua/vim/treesitter/highlighter.lua:240: in function 'get_query'
        ....0/share/nvim/runtime/lua/vim/treesitter/highlighter.lua:188: in function 'fn'
        ...0/share/nvim/runtime/lua/vim/treesitter/languagetree.lua:491: in function 'for_each_tree'
        ....0/share/nvim/runtime/lua/vim/treesitter/highlighter.lua:175: in function 'prepare_highlight_states'
        ....0/share/nvim/runtime/lua/vim/treesi
Press ENTER or type command to continue
```
And pressing ENTER and anything gives that same error repeatedly 🤔

Edit: 👉 The tree-sitter-query parser should be updated to 0.3.0, see:
https://github.com/neovim/neovim/blob/06135cc21571b2707121e31176f544a0e0901e1d/cmake.deps/deps.txt#L52
Other parsers should be updated as well 😬

I'm gonna make a PR to update the treesitter parsers
