From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Errors when loading RCDT provided by rPackages.RCDT
Date: Tue, 24 Sep 2024 21:10:22 +0000
Message-ID: <344213.c2372392469@nixpkgs.nixlore.dev>
In-Reply-To: <344213@nixpkgs.nixlore.dev>
References: <344213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/344213#issuecomment-2372392469
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That prompt is the standard R signal handler that gets triggered on a SIGSEGV, e.g.,:
```
> dyn.load("/nix/store/3dyw8dzj9ab4m8hv5dpyx7zii8d0w6fi-glibc-2.39-52/lib/libc.so.6")
> .Call("raise","SIGSEGV")

 *** caught segfault ***
address 0x100000002, cause 'memory not mapped'

Possible actions:
1: abort (with core dump, if enabled)
2: normal R exit
3: exit R without saving workspace
4: exit R saving workspace
Selection:
```
No idea why it's not showing the full message though. Likely the package has memory errors which are triggering a segfault on load. 

I also couldn't reproduce the error, same `sessionInfo()` as Kupac. I further verified with valgrind that there are no memory errors occuring on load. I suggest verifying the issue exists with `--pure` as this seems likely to be a side effect.
