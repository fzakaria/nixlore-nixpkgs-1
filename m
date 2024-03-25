From: "anthr76" <anthr76@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.steam.extraCompatPackages not propagating STEAM_EXTRA_COMPAT_TOOLS_PATHS
Date: Mon, 25 Mar 2024 20:05:16 +0000
Message-ID: <298919.c2018815524@nixpkgs.nixlore.dev>
In-Reply-To: <298919@nixpkgs.nixlore.dev>
References: <298919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298919#issuecomment-2018815524
X-GitHub-Login: anthr76
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Searching it in printenv works fine for me
> 
> ```
> steam-run printenv | grep STEAM_EXTRA_COMPAT_TOOLS_PATHS
> STEAM_EXTRA_COMPAT_TOOLS_PATHS=/nix/store/zfnq66cd2rw0khrgsh82vhfdig3r2dac-proton-ge-bin-GE-Proton9-1-steamcompattool/
> ```
> 

I got nothing 

```
steam-run printenv | grep STEAM_EXTRA_COMPAT_TOOLS_PATHS

ERROR: ld.so: object '/nix/store/brl34phbkm5j29lfnq5vagalx5pc89ns-extest-1.0.2/lib/libextest.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
```

> But i can also confirm that its not visible via `echo $STEAM_EXTRA_COMPAT_TOOLS_PATHS` Can you confirm so war that its also set?
> 
> Edit: also a small python
> 
> ```python
> import os
> os.getenv("STEAM_EXTRA_COMPAT_TOOLS_PATHS")
> ```
> 
> prints out the environment variable correctly as
> 
> ```
> >>> os.getenv("STEAM_EXTRA_COMPAT_TOOLS_PATHS")
> '/nix/store/zfnq66cd2rw0khrgsh82vhfdig3r2dac-proton-ge-bin-GE-Proton9-1-steamcompattool/'
> ```

```
steam-run python
ERROR: ld.so: object '/nix/store/brl34phbkm5j29lfnq5vagalx5pc89ns-extest-1.0.2/lib/libextest.so' from LD_PRELOAD cannot be preloaded (wrong ELF class: ELFCLASS32): ignored.
Python 3.11.8 (main, Feb  6 2024, 21:21:21) [GCC 13.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import os
>>> os.getenv("STEAM_EXTRA_COMPAT_TOOLS_PATHS")
>>> 
```

This sadly didn't work either
> 
> Are you sure that this ever worked in the way you try it to? When starting a bash and then `echo $STEAM_EXTRA_COMPAT_TOOLS_PATHS` its also fine. I suspect, that exec is not scoping here right . When defining STEAM_EXTRA_COMPAT_TOOLS_PATHS in my shell and then running your sample code i get
> 
> ```
> STEAM_EXTRA_COMPAT_TOOLS_PATHS=test
> steam-run echo $STEAM_EXTRA_COMPAT_TOOLS_PATHS
> 
> test
> ```
> 
> which is supect, that it was working for you at some day, because you had set that from outside.


I don't think I ever set this in the past especially not outside. I do have

`environment.sessionVariables.STEAM_FORCE_DESKTOPUI_SCALING = "1.5";`

Set though which I would imagine wouldn't effect it?
