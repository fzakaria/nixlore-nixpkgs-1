From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.tree-sitter-orgmode: init at 1.3.2-1, luaPackages.orgmode: init at 0.3.61-1
Date: Mon, 13 Jan 2025 18:18:55 +0000
Message-ID: <356517.c2587875656@nixpkgs.nixlore.dev>
In-Reply-To: <356517@nixpkgs.nixlore.dev>
References: <356517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356517#issuecomment-2587875656
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just created a test setup with
```nix
plugins = [
  pkgs.vimPlugins.orgmode
];
```
and
```nix
wrapRc = true;
neovimRcContent = ''
  lua << EOF
   require('orgmode').setup({
     org_agenda_files = '~/orgfiles/**/*',
     org_default_notes_file = '~/orgfiles/refile.org',
  })
  EOF
'';
```
and starting nvim results in
```
Error detected while processing /nix/store/22pr2sg7hqp3s4d34wndca223zs4x7ar-init.lua:
E5113: Error while calling lua chunk: /nix/store/22pr2sg7hqp3s4d34wndca223zs4x7ar-init.lua:2: /nix/store/22pr2sg7hqp3s4d34wndca223zs4x7ar-init.lua.
./nix/store/4d5xzjdfl1qhhs5f07axi0a13nlx0m4a-init.vim, line 6: Vim(lua):E5108: Error executing lua ...s/start/orgmode/lua/orgmode/utils/treesitter/
install.lua:113: [orgmode] No C compiler found for installing tree-sitter grammar
stack traceback:
        [C]: in function 'error'
        ...s/start/orgmode/lua/orgmode/utils/treesitter/install.lua:113: in function 'run'
        ...NeovimPackages/start/orgmode/lua/orgmode/config/init.lua:37: in function 'install_grammar'
        ...pack/myNeovimPackages/start/orgmode/lua/orgmode/init.lua:123: in function 'setup'
        [string ":lua"]:1: in main chunk
        [C]: in function 'source'
        /nix/store/22pr2sg7hqp3s4d34wndca223zs4x7ar-init.lua:2: in main chunk
stack traceback:
        [C]: in function 'source'
        /nix/store/22pr2sg7hqp3s4d34wndca223zs4x7ar-init.lua:2: in main chunk
```
I believe the issue here is that the `tree-sitter-orgmode` dependency is treated as a Lua dependency, and not converted to a Neovim plugin.

See also my old draft PR on the topic:

- #303927

(cc @teto)
