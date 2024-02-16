From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: samba build hangs/deadlocks for i686-linux
Date: Fri, 16 Feb 2024 23:06:26 +0000
Message-ID: <287339.c1949462057@nixpkgs.nixlore.dev>
In-Reply-To: <287339@nixpkgs.nixlore.dev>
References: <287339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287339#issuecomment-1949462057
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`strace` says that right before a hangup one of `waf` checker processes of `python` fail with `-ENOMEM`:
```
2084476 write(3</home/slyfox/dev/git/nixpkgs-master/samba-4.19.4/bin/config.log>, "[1/2] Compiling \33[32mbin/.conf_c"..., 82) = 82
2084476 gettid()                        = 2084476
2084476 mmap2(NULL, 8392704, PROT_NONE, MAP_PRIVATE|MAP_ANONYMOUS|MAP_STACK, -1, 0) = -1 ENOMEM (Cannot allocate memory)
2084476 munmap(0xf2b5c000, 16384)       = 0
2084476 rt_sigprocmask(SIG_BLOCK, ~[RT_1], NULL, 8) = 0
2084476 madvise(0x1ff000, 8372224, MADV_DONTNEED) = 0
2084476 exit(0)                         = ?
2084476 +++ exited with 0 +++
```
And the `python3` process size is `3.3GB` which is already above 3GB limit on `i686` host. Looks like a massive `./waf configure` memory leak in `waf` (or in samba-specific code).
