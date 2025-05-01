From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.peek-nvim: build JS
Date: Thu, 01 May 2025 19:35:29 +0000
Message-ID: <403252.c2845590165@nixpkgs.nixlore.dev>
In-Reply-To: <403252@nixpkgs.nixlore.dev>
References: <403252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/403252#issuecomment-2845590165
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like in addition to needing deno at compile time, it is also needs to be on the PATH at runtime...

Upstream _runs_ its binary using deno too: https://github.com/toppair/peek.nvim/blob/5820d937d5414baea5f586dc2a3d912a74636e5b/lua/peek/app.lua#L40-L45
```lua
cmd = vim.list_extend({
  'deno',
  'task',
  '--quiet',
  'run',
}, args)
```
However it still needs to have been built; even if `deno` is on the PATH you currently still get an error:
```
Peek error: error: Module not found "file:///nix/store/5mbbz1v7rrn9a9ddvgjhjr25kjfialcp-vimplugin-peek.nvim-2024-04-09/public/main.bundle.js".
```
If `deno` isn't on the PATH at all, you get a different error:
```
Error executing Lua callback: Vim:E475: Invalid value for argument cmd: 'deno' is not executable
stack traceback:
        [C]: in function 'jobstart'
        ...r/pack/myNeovimPackages/start/peek.nvim/lua/peek/app.lua:53: in function 'init'
        .../pack/myNeovimPackages/start/peek.nvim/lua/peek/init.lua:23: in function 'open'
        .../pack/myNeovimPackages/start/peek.nvim/lua/peek/init.lua:113: in function <.../pack/myNeovimPackages/start/peek.nvim/lua/peek/init.lua:104>
```
