From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] luaPackages.fzf-lua: add tests
Date: Sun, 16 Feb 2025 17:51:42 +0000
Message-ID: <382459.c2661545824@nixpkgs.nixlore.dev>
In-Reply-To: <382459@nixpkgs.nixlore.dev>
References: <382459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/382459#issuecomment-2661545824
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the darwin log.
```
Running phase: checkPhase
for nvim_exec in nvim; do \
        printf "\n======\n\n" ; \
        $nvim_exec --version | head -n 1 && echo '' ; \
        $nvim_exec --headless --noplugin -u ./scripts/minimal_init.lua \
                -l ./scripts/make_cli.lua ; \
done

======

NVIM v0.10.4

E5113: Error while calling lua chunk: (mini.test) Sourcing "tests/path_spec.lua" resulted into following error: Vim:Failed to start server: address already in use
stack traceback:
        [C]: in function 'error'
        deps/mini.nvim/lua/mini/test.lua:2305: in function 'error'
        deps/mini.nvim/lua/mini/test.lua:526: in function 'collect'
        deps/mini.nvim/lua/mini/test.lua:407: in function 'run'
        ./scripts/make_cli.lua:23: in main chunk
make: *** [Makefile:15: test] Error 1
```
