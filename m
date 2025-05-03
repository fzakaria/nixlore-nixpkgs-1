From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cosmopolitan: 2.2 -> 4.0.2
Date: Sat, 03 May 2025 12:54:17 +0000
Message-ID: <400333.c2848616315@nixpkgs.nixlore.dev>
In-Reply-To: <400333@nixpkgs.nixlore.dev>
References: <400333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/400333#issuecomment-2848616315
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > My build of this ran into:
> > ```shell
> > dbg
> > cosmopolitan> test/tool/net/lunix_test.lua:123: assertion failed!
> > cosmopolitan> redbean: test/tool/net/lunix_test.lua:161: UnixTest failed (o/tmp/o/tmp/lunix_test.54380)
> > cosmopolitan> stack traceback:
> > cosmopolitan>   [C]: in function 'error'
> > cosmopolitan>   test/tool/net/lunix_test.lua:161: in function 'main'
> > cosmopolitan>   test/tool/net/lunix_test.lua:165: in main chunk
> > cosmopolitan>
> > cosmopolitan> `make MODE= -j12 o//test/tool/net/lunix_test.lua.runs` exited with 2:
> > cosmopolitan> o//tool/net/redbean -i test/tool/net/lunix_test.lua
> > cosmopolitan> consumed 256,502µs wall time
> > cosmopolitan> ballooned to 1,796kb in size
> > cosmopolitan> needed 4,888us cpu (42% kernel)
> > cosmopolitan> caused 449 page faults (96% memcpy)
> > cosmopolitan> 11 context switches (63% consensual)
> > cosmopolitan> performed 27 read and 0 write i/o operations
> > cosmopolitan>
> > cosmopolitan> make: *** [build/rules.mk:92: o//test/tool/net/lunix_test.lua.runs] Error 2
> > ```
> 
> I don't know why, but I can't reproduce it.

Also works on my end.

https://github.com/jart/cosmopolitan/blob/4ca513cba2cc8f00b0ab96805496a187a9f68c5c/test/tool/net/lunix_test.lua#L123

Based on the code, I would hypothesize that this has something to do with filesystem block size. For me, `/tmp` is a tmpfs. @emaryn @tomberek can you check what filesystem would have been on your `/tmp`?
