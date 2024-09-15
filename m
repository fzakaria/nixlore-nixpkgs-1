From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.avante-nvim: init at 2024-09-14
Date: Sun, 15 Sep 2024 12:55:00 +0000
Message-ID: <341927.c2351581753@nixpkgs.nixlore.dev>
In-Reply-To: <341927@nixpkgs.nixlore.dev>
References: <341927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/341927#issuecomment-2351581753
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The require check is failing:
```
Check whether the following module can be imported: avante
Error detected while processing pre-vimrc command line:
E518: Unknown option: /nix/store/vk7s8q1m0f0vl2ilcyv06vyna33qnzk0-vimplugin-lua5.1-plenary.nvim-scm-1-unstable-2024-05-20
E5108: Error executing lua ...1phk2md7-vimplugin-avante.nvim-0.0.2/lua/avante/path.lua:3: module 'plenary.path' not found:
        no field package.preload['plenary.path']
        no file './plenary/path.lua'
        no file '/nix/store/48vxxhagdr2llpibwswk88cwlzvp3909-luajit-2.1.1713773202/share/luajit-2.1/plenary/path.lua'
        no file '/usr/local/share/lua/5.1/plenary/path.lua'
        no file '/usr/local/share/lua/5.1/plenary/path/init.lua'
        no file '/nix/store/48vxxhagdr2llpibwswk88cwlzvp3909-luajit-2.1.1713773202/share/lua/5.1/plenary/path.lua'
        no file '/nix/store/48vxxhagdr2llpibwswk88cwlzvp3909-luajit-2.1.1713773202/share/lua/5.1/plenary/path/init.lua'
        no file './plenary/path.so'
        no file '/usr/local/lib/lua/5.1/plenary/path.so'
        no file '/nix/store/48vxxhagdr2llpibwswk88cwlzvp3909-luajit-2.1.1713773202/lib/lua/5.1/plenary/path.so'
        no file '/usr/local/lib/lua/5.1/loadall.so'
        no file './plenary.so'
        no file '/usr/local/lib/lua/5.1/plenary.so'
        no file '/nix/store/48vxxhagdr2llpibwswk88cwlzvp3909-luajit-2.1.1713773202/lib/lua/5.1/plenary.so'
        no file '/usr/local/lib/lua/5.1/loadall.so'
stack traceback:
        [C]: in function 'require'
        ...1phk2md7-vimplugin-avante.nvim-0.0.2/lua/avante/path.lua:3: in main chunk
        [C]: in function 'require'
        ...k2md7-vimplugin-avante.nvim-0.0.2/lua/avante/sidebar.lua:8: in main chunk
        [C]: in function 'require'
        ...1phk2md7-vimplugin-avante.nvim-0.0.2/lua/avante/init.lua:4: in main chunk
        [C]: in function 'require'
        [string ":lua"]:1: in main chunk
Error detected while processing /nix/store/mz3vd6ajja8y4vlmhfxgmx4k1phk2md7-vimplugin-avante.nvim-0.0.2/plugin/avante.lua:
E5113: Error while calling lua chunk: ...md7-vimplugin-avante.nvim-0.0.2/lua/avante/clipboard.lua:4: module 'plenary.path' not found:
        no field package.preload['plenary.path']
        no file './plenary/path.lua'
        no file '/nix/store/48vxxhagdr2llpibwswk88cwlzvp3909-luajit-2.1.1713773202/share/luajit-2.1/plenary/path.lua'
        no file '/usr/local/share/lua/5.1/plenary/path.lua'
        no file '/usr/local/share/lua/5.1/plenary/path/init.lua'
        no file '/nix/store/48vxxhagdr2llpibwswk88cwlzvp3909-luajit-2.1.1713773202/share/lua/5.1/plenary/path.lua'
        no file '/nix/store/48vxxhagdr2llpibwswk88cwlzvp3909-luajit-2.1.1713773202/share/lua/5.1/plenary/path/init.lua'
        no file './plenary/path.so'
        no file '/usr/local/lib/lua/5.1/plenary/path.so'
        no file '/nix/store/48vxxhagdr2llpibwswk88cwlzvp3909-luajit-2.1.1713773202/lib/lua/5.1/plenary/path.so'
        no file '/usr/local/lib/lua/5.1/loadall.so'
        no file './plenary.so'
        no file '/usr/local/lib/lua/5.1/plenary.so'
        no file '/nix/store/48vxxhagdr2llpibwswk88cwlzvp3909-luajit-2.1.1713773202/lib/lua/5.1/plenary.so'
        no file '/usr/local/lib/lua/5.1/loadall.so'
stack traceback:
        [C]: in function 'require'
        ...md7-vimplugin-avante.nvim-0.0.2/lua/avante/clipboard.lua:4: in main chunk
        [C]: in function 'require'
        ...4k1phk2md7-vimplugin-avante.nvim-0.0.2/plugin/avante.lua:13: in main chunk
Entering Ex mode.  Type "visual" to go to Normal mode.
```
