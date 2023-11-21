From: "ParetoOptimalDev" <ParetoOptimalDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhs-userenv-bubblewrap: create a link to `/bin/ldconfig` in `/sbin`
Date: Tue, 21 Nov 2023 16:12:13 +0000
Message-ID: <268499.c1821226935@nixpkgs.nixlore.dev>
In-Reply-To: <268499@nixpkgs.nixlore.dev>
References: <268499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/268499#issuecomment-1821226935
X-GitHub-Login: ParetoOptimalDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Edit: Either I have some other issue as well, this can't be tested like this, or the change isn't enough to fix:
> > ```
> > steam.sh[88715]: Error: You are missing the following 32-bit libraries, and Steam may not run:
> > libc.so.6
> > ```
> 
> The proposed change is supposed to provide `/sbin/ldconfig` to the programs that are hard coded to use this path. E.g.,
> 
> ```
> steam-runtime-identify-library-abi: Failed to execute child process "/sbin/ldconfig" (No such file or directory)
> run.sh[179951]: steam-runtime-identify-library-abi --ldconfig-paths failed, falling back to ldconfig
> run.sh[179951]: Warning: An unexpected error occurred while executing "/sbin/ldconfig -XNv", the exit status was 127
> ```
> 
> The issue you observe is most likely unrelated to this change. Moreover, I don't see the mentioned line in the output on my machine (Steam works fine for me even without this PR).
> 
> > Since your change adds `/sbin/ldconfig` I think maybe this output might be more useful:
> > ```
> > $ NIXPKGS_ALLOW_UNFREE=1 nix run --impure github:nixos/nixpkgs/pull/268499/head#steam-run which ldconfig
> > /usr/bin/ldconfig
> > ```
> > 
> > 
> >     
> >       
> >     
> > 
> >       
> >     
> > 
> >     
> >   
> > I expected that to be /sbin/ldconfig given your change, but I'm not confident it should be.
> 
> `/usr/bin` is looked up before `/usr/sbin`:
> 
> ```
> ~> ./result/bin/steam-run bash -c "echo \$PATH | sed 's/:/\n/g' | head -n 3"
> /run/wrappers/bin
> /usr/bin
> /usr/sbin
> ```
> 
> Changing this is not the goal.

Apologies, my problems came from an old `~/.local/share/steam` directory. Thanks for the help nonetheless.

I actually did get to the `ld` error message when trying to run a game that this PR tries to fix. I'll try testing again today.
