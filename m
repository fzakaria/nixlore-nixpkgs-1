From: "jayveesea" <jayveesea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: micromamba not running correctly
Date: Thu, 04 Jan 2024 01:16:31 +0000
Message-ID: <278397.c1876180047@nixpkgs.nixlore.dev>
In-Reply-To: <278397@nixpkgs.nixlore.dev>
References: <278397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/278397#issuecomment-1876180047
X-GitHub-Login: jayveesea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the method [here](https://discourse.nixos.org/t/nix-shell-with-micromamba-and-fhs/25464/8?u=jayveesea) does not work for me either.  I get this result when running `micromamba activate my-mamba-environment` after I enter the nix shell:
> 'micromamba' is running as a subprocess and can't modify the parent shell.
> Thus you must initialize your shell before using activate and deactivate.
> 
>     To initialize the current bash shell, run:
>         $ eval "$(micromamba shell hook --shell=bash)"
>     and then activate or deactivate with:
>         $ micromamba activate
>     
> To automatically initialize all future (bash) shells, run:
>     $ micromamba shell init --shell=bash --prefix=~/micromamba
> 
> Supported shells are {bash, zsh, csh, xonsh, cmd.exe, powershell, fish}.
> 
> critical libmamba Shell not initialized

when I try `eval "$(micromamba shell hook --shell=bash)"` followed with `micromamba activate` I get (still in the nix shell):
> bash: hash: hashing disabled

if I ignore that and try something like `mamba install matplotlib` I get:
> mamba: command not found
