From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua-language-server: disable tests on darwin
Date: Fri, 11 Oct 2024 02:01:22 +0000
Message-ID: <347769.c2406394046@nixpkgs.nixlore.dev>
In-Reply-To: <347769@nixpkgs.nixlore.dev>
References: <347769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/347769#issuecomment-2406394046
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, interestingly I'm seeing weird behavior on the ditto dependency depending on where I run the build. When I do a nixpkgs-review from my macbook, the only failure I see is aarch64-linux. When I run from x86_64-linux, I see both darwin failing and aarch64-linux. 

Darwin from linux:
```bash
> [35/37] Copy bee.lua/bootstrap/main.lua build/macos/bin/main.lua
┃        > FAILED: build/macos/bin/main.lua
┃        > ditto bee.lua/bootstrap/main.lua build/macos/bin/main.lua 1>/dev/null
┃        > /bin/sh: ditto: command not found
┃        > [36/37] Copy build/macos/bin/bootstrap luamake
┃        > FAILED: luamake
┃        > ditto build/macos/bin/bootstrap luamake 1>/dev/null
┃        > /bin/sh: ditto: command not found
┃        > ninja: build stopped: subcommand failed.
┃        For full logs, run 'nix log /nix/store/831z7792bq9hwhsycicz6iinxl4c37lv-lua-language-server-3.11.1.drv'.
┃ error: builder for '/nix/store/i1drsa5jffip2jycz3na11g901lb34ng-ditto-impure-darwin.drv' failed with exit code 1
```

Aarch64-linux:
```bash
Benchmark [performance-jass-common] takes [0.544] sec.
测试[tclient]用时[60.988]
测试[full]...
基准编译测试[vm.txt]单次耗时：0.1763680000(解析：0.1459000000, LuaDoc: 0.0304590000, Noder: 0.0000010000)
基准诊断测试[vm.txt]单次耗时：1.3346480000
基准编译测试[largeGlobal.txt]单次耗时：3.8688760000(解析：3.2900490000, LuaDoc: 0.5788130000, Noder: 0.0000010000)
基准诊断测试[largeGlobal.txt]单次耗时：24.4153930000
基准编译测试[guide.txt]单次耗时：0.4111090000(解析：0.3404840000, LuaDoc: 0.0706160000, Noder: 0.0000010000)
基准诊断测试[guide.txt]单次耗时：2.4158340000
基准编译测试[jass-common.txt]单次耗时：2.5396850000(解析：1.5387960000, LuaDoc: 1.0008720000, Noder: 0.0000010000)
基准诊断测试[jass-common.txt]单次耗时：50.0365970000
基准诊断目录： /build/source/script
bin/lua-language-server: attempt to yield from outside a coroutine
stack traceback:
        [C]: in function 'coroutine.yield'
        script/await.lua:152: in function 'await.wait'
        script/workspace/workspace.lua:529: in function 'workspace.workspace.awaitReady'
        test/full/self.lua:35: in main chunk
        [C]: in upvalue 'originRequire'
        test.lua:42: in function 'require'
        test/full/init.lua:28: in main chunk
        [C]: in upvalue 'originRequire'
        test.lua:42: in function 'require'
        test.lua:48: in upvalue 'test'
        test.lua:109: in local 'main'
        test.lua:115: in main chunk
        (bootstrap.lua):85: in main chunk
        [C]: in ?
FAILED: build/_/unit-test
bin/lua-language-server test.lua
ninja: build stopped: subcommand failed.
```
