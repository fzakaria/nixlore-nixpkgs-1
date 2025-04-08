From: "k1ng440" <k1ng440@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] neovimUtils.wrapNeovimUnstable: support vim.o.exrc
Date: Tue, 08 Apr 2025 01:12:59 +0000
Message-ID: <395991.c2784985547@nixpkgs.nixlore.dev>
In-Reply-To: <395991@nixpkgs.nixlore.dev>
References: <395991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/395991#issuecomment-2784985547
X-GitHub-Login: k1ng440
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is PR is useful because I can use `.nvim.lua` to configure the nixd and other LSP for the project. 

```lua
local project_root = vim.fs.root(0, {
    ".git",
})

vim.lsp.config["nixd"] = {
    cmd = { 'nixd' },
    single_file_support = true,
    filetypes = { 'nix' },

    settings = {
        nixpkgs = {
           expr = 'import (builtins.getFlake "' .. project_root .. '").inputs.nixpkgs { }   '
        },
        formatting = {
            command = { "nix", "fmt" },
        },
        options = {
            nixos = {
                expr = '(builtins.getFlake "' .. project_root .. '").nixosConfigurations.xenomorph.options',
            },
            flake_parts = {
                expr = '(builtins.getFlake "' .. project_root .. '").debug.options',
            },
            flake_parts2 = {
                expr = '(builtins.getFlake "' .. project_root .. '").currentSystem.options',
            },
            home_manager = {
                expr = '(builtins.getFlake "' .. project_root .. '").homeConfigurations."k1ng@xenomorph".options',
            },
        },
    },
}

vim.cmd [[
  set makeprg=nix\ flake\ check\ --show-trace
]]
```
