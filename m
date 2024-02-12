From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unix-privesc-check: init at 1.4
Date: Mon, 12 Feb 2024 19:29:09 +0000
Message-ID: <287629.c1939403147@nixpkgs.nixlore.dev>
In-Reply-To: <287629@nixpkgs.nixlore.dev>
References: <287629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/287629#issuecomment-1939403147
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > @MinerSebas it is strange because as you can see, which is inside the code as dependency.
>
> The script isn't complaining that it can't find `which`, `which` complains that it cant find the program `file`. But the essence is still true, `file` is in the inputs.
>
> ```
> $ nix shell nixpkgs#file
> $ nix run github:D3vil0p3r/nixpkgs/patch-8#unix-privesc-check -- standard
> Assuming the OS is: linux
> /nix/store/g7pq0y4hxj4bsmpfq3yz5r8n925z6rzc-which-2.21/bin/which: no strings in (/nix/store/kv5fs6gk153xkg4qzrnk0cs8myrc1wki-file-5.45/bin:/nix/store/g4mpqylz5blhnnvlh25jb2f3zmddnc8a-file-5.45-man/bin:/run/wrappers/bin:/home/sebastian/.nix-profile/bin:/nix/profile/bin:/home/sebastian/.local/state/nix/profile/bin:/etc/profiles/per-user/sebastian/bin:/nix/var/nix/profiles/default/bin:/run/current-system/sw/bin:/usr/bin:/bin:/sbin:/usr/sbin)
> ERROR: Dependend program 'strings' is mising.  Can't run.  Sorry!
> ```
>
> Using a nix shell that provides `file`, then complains about a missing `strings`, which also should be handled by the inclusion of `binutils`.
>
> Honestly I am out of my depth here. unless someone else can reproduce it, I have no idea how to debug this.

What if you store the Nix code in a package.nix file and run:
```
nix-build -E 'with import <nixpkgs> {}; callPackage ./package.nix {}'
```
