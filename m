From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luaPackages, vimPlugins: update on 2024-09-24
Date: Mon, 23 Sep 2024 16:21:50 +0000
Message-ID: <343814.c2368772509@nixpkgs.nixlore.dev>
In-Reply-To: <343814@nixpkgs.nixlore.dev>
References: <343814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343814#issuecomment-2368772509
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > lling neotest update out, plugin stopped working for me on linux, too.
>
> We might want to investigate why.

This error reported upstream looked familiar to what I saw https://github.com/nvim-neotest/neotest/issues/452 but that mentions on nightly.

EDIT: Went back to logs and it looks different.
```bash
ERROR | 2024-09-23T10:28:10Z-0500 | ...NeovimPackages/start/neotest/lua/neotest/client/init.lua:0 | Couldn't find positions in path /home/khaneliman/Documents/azure/**.cs ...d-0.10.1/share/nvim/runtime/lua/vim/treesitter/query.lua:0: bad argument #3 to '_create_ts_querycursor' (number expected, got boolean)
stack traceback:
	[C]: in function '_create_ts_querycursor'
	...d-0.10.1/share/nvim/runtime/lua/vim/treesitter/query.lua: in function 'iter_matches'
	...ckages/start/neotest/lua/neotest/lib/treesitter/init.lua: in function ''
	...ckages/start/neotest/lua/neotest/lib/treesitter/init.lua: in function 'parse_positions_from_string'
	...ckages/start/neotest/lua/neotest/lib/treesitter/init.lua: in function 'parse_positions'
	...ackages/start/neotest-dotnet/lua/neotest-dotnet/init.lua: in function 'discover_positions'
	...NeovimPackages/start/neotest/lua/neotest/client/init.lua: in function <...NeovimPackages/start/neotest/lua/neotest/client/init.lua:0>
	[C]: in function 'xpcall'
	...NeovimPackages/start/neotest/lua/neotest/client/init.lua: in function '_update_positions'
	...NeovimPackages/start/neotest/lua/neotest/client/init.lua: in function <...NeovimPackages/start/neotest/lua/neotest/client/init.lua:0>
```
