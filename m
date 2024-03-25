From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: programs.steam.extraCompatPackages not propagating STEAM_EXTRA_COMPAT_TOOLS_PATHS
Date: Mon, 25 Mar 2024 17:20:25 +0000
Message-ID: <298919.c2018515416@nixpkgs.nixlore.dev>
In-Reply-To: <298919@nixpkgs.nixlore.dev>
References: <298919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/298919#issuecomment-2018515416
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Searching it in printenv works fine for me
```
steam-run printenv | grep STEAM_EXTRA_COMPAT_TOOLS_PATHS
STEAM_EXTRA_COMPAT_TOOLS_PATHS=/nix/store/zfnq66cd2rw0khrgsh82vhfdig3r2dac-proton-ge-bin-GE-Proton9-1-steamcompattool/
```
But i can also confirm that its not visible via `echo $STEAM_EXTRA_COMPAT_TOOLS_PATHS`
Can you confirm so war that its also set?


Edit: also a small python 
```python
import os
os.getenv("STEAM_EXTRA_COMPAT_TOOLS_PATHS")
```
prints out the environment variable correctly as 
```
>>> os.getenv("STEAM_EXTRA_COMPAT_TOOLS_PATHS")
'/nix/store/zfnq66cd2rw0khrgsh82vhfdig3r2dac-proton-ge-bin-GE-Proton9-1-steamcompattool/'

```


Are you sure that this ever worked in the way you try it to?
When starting a bash and then `echo $STEAM_EXTRA_COMPAT_TOOLS_PATHS` its also fine.
I suspect, that exec is  not scoping here right . When defining STEAM_EXTRA_COMPAT_TOOLS_PATHS in my shell and then running your sample code i get

```
STEAM_EXTRA_COMPAT_TOOLS_PATHS=test
steam-run echo $STEAM_EXTRA_COMPAT_TOOLS_PATHS

test
```

which is supect, that it was working for you at some day, because you had set that from outside.
