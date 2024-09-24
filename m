From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] luaPackages, vimPlugins: update on 2024-09-24
Date: Tue, 24 Sep 2024 20:04:18 +0000
Message-ID: <343814.c2372265304@nixpkgs.nixlore.dev>
In-Reply-To: <343814@nixpkgs.nixlore.dev>
References: <343814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/343814#issuecomment-2372265304
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you getting that neotest test failure? I am working on fixing the deno package for x86 darwin so we stop seeing those deno related failures...

Only on lua 5.1:
```
========================================        
Scheduling: tests/unit/lib/treesitter/init_spec.lua

========================================        
Testing:        /private/tmp/nix-build-lua5.1-neotest-5.6.0-1.drv-0/source/tests/unit/lib/subprocess_spec.lua   
Fail    ||       is enabled     
            ...cv5-lua5.1-nvim-nio-1.10.0-1/share/lua/5.1/nio/tests.lua:48: Test task failed with message:
            The coroutine failed with this message: 
            ...-5.6.0-1.drv-0/source/tests/unit/lib/subprocess_spec.lua:11: assertion failed!
            stack traceback:
                [C]: in function 'error'
                ...y.nvim-scm-1-unstable-2024-09-17/lua/luassert/assert.lua:169: in function 'assert'
                ...-5.6.0-1.drv-0/source/tests/unit/lib/subprocess_spec.lua:11: in function <...-5.6.0-1.drv-0/source/tests/unit/lib/subprocess_spec.lua:10>
            
            stack traceback:
                ...cv5-lua5.1-nvim-nio-1.10.0-1/share/lua/5.1/nio/tests.lua:48: in function <...cv5-lua5.1-nvim-nio-1.10.0-1/share/lua/5.1/nio/tests.lua:31>
                
Fail    ||       returns from function  
            ...cv5-lua5.1-nvim-nio-1.10.0-1/share/lua/5.1/nio/tests.lua:48: Test task failed with message:
            The coroutine failed with this message: 
            ./lua/neotest/lib/subprocess.lua:147: Invalid subprocess call: Vim:E475: Invalid argument: Channel id must be a positive integer
            stack traceback:
                [C]: in function 'error'
                ...y.nvim-scm-1-unstable-2024-09-17/lua/luassert/assert.lua:169: in function 'assert'
                ./lua/neotest/lib/subprocess.lua:147: in function 'call'
                ...-5.6.0-1.drv-0/source/tests/unit/lib/subprocess_spec.lua:14: in function <...-5.6.0-1.drv-0/source/tests/unit/lib/subprocess_spec.lua:13>
            
            stack traceback:
                ...cv5-lua5.1-nvim-nio-1.10.0-1/share/lua/5.1/nio/tests.lua:48: in function <...cv5-lua5.1-nvim-nio-1.10.0-1/share/lua/5.1/nio/tests.lua:31>
                
Fail    ||       child is_child == true 
            ...cv5-lua5.1-nvim-nio-1.10.0-1/share/lua/5.1/nio/tests.lua:48: Test task failed with message:
            The coroutine failed with this message: 
            ./lua/neotest/lib/subprocess.lua:147: Invalid subprocess call: Vim:E475: Invalid argument: Channel id must be a positive integer
            stack traceback:
                [C]: in function 'error'
                ...y.nvim-scm-1-unstable-2024-09-17/lua/luassert/assert.lua:169: in function 'assert'
                ./lua/neotest/lib/subprocess.lua:147: in function 'call'
                ...-5.6.0-1.drv-0/source/tests/unit/lib/subprocess_spec.lua:18: in function <...-5.6.0-1.drv-0/source/tests/unit/lib/subprocess_spec.lua:17>
            
            stack traceback:
                ...cv5-lua5.1-nvim-nio-1.10.0-1/share/lua/5.1/nio/tests.lua:48: in function <...cv5-lua5.1-nvim-nio-1.10.0-1/share/lua/5.1/nio/tests.lua:31>
                
Success ||       parent is_child == false       
        
Success:        1       
Failed :        3       
Errors :        0       
```
I would suggest to disable tests on darwin... This is more annoying than useful.
