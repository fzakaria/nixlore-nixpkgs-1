From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luaPackages.neotest: enable tests
Date: Fri, 08 Aug 2025 09:02:12 +0000
Message-ID: <315735.c3167103580@nixpkgs.nixlore.dev>
In-Reply-To: <315735@nixpkgs.nixlore.dev>
References: <315735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/315735#issuecomment-3167103580
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems the tests are now failing on master, with:
```
Testing:   /build/source/tests/unit/client/strategies/integrated_spec.lua
Success    ||      integrated strategy produces output
Success    ||      integrated strategy returns exit code
Success    ||      integrated strategy stops the job
Fail       ||      integrated strategy streams output
            ...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:48: Test task failed with message:
            The coroutine failed with this message:
            ...ry.nvim-scm-1-unstable-scm-1/lua/luassert/assertions.lua:115: the 'equals' function requires a minimum of 2 arguments, got: 1
            stack traceback:
                   [C]: in function 'error'
                   ...lenary.nvim-scm-1-unstable-scm-1/lua/luassert/assert.lua:169: in function 'assert'
                   ...ry.nvim-scm-1-unstable-scm-1/lua/luassert/assertions.lua:115: in function 'callback'
                   ...lenary.nvim-scm-1-unstable-scm-1/lua/luassert/assert.lua:43: in function 'equal'
                   .../source/tests/unit/client/strategies/integrated_spec.lua:58: in function <.../source/tests/unit/client/strategies/integrated_spec.lua:48>

            stack traceback:
                   ...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:48: in function <...-luajit2.1-nvim-nio-1.10.1-1/share/lua/5.1/nio/tests.lua:31>

Success    ||      integrated strategy opens attach window

Success:   4
Failed :   1
Errors :   0
```
Could you have a look?
