From: "mmlb" <mmlb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild: switching not working with run0
Date: Tue, 17 Dec 2024 16:02:10 +0000
Message-ID: <331484.c2548870965@nixpkgs.nixlore.dev>
In-Reply-To: <331484@nixpkgs.nixlore.dev>
References: <331484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/331484#issuecomment-2548870965
X-GitHub-Login: mmlb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nadevko:
> ```shell
> run0 nixos-rebuild switch
> ```
>
> gives
>
> ```
> error:
>        … <borked>
> 
>          at «none»:0: (source not available)
> 
>        … while calling the 'import' builtin
> 
>          at «string»:1:6:
> 
>             1| with import <nixpkgs/nixos> {}; config.system.build.nixos-rebuild
>              |      ^
> 
>        (stack trace truncated; use '--show-trace' to show the full trace)
> 
>        error: file 'nixpkgs/nixos' was not found in the Nix search path (add it using $NIX_PATH or -I)
> 
>        at «none»:0: (source not available)
> building Nix...
> error: file 'nixpkgs/nixos' was not found in the Nix search path (add it using $NIX_PATH or -I)
> 
>        at «none»:0: (source not available)
> error: file 'nixpkgs' was not found in the Nix search path (add it using $NIX_PATH or -I)
> 
>        at «none»:0: (source not available)
> error: file 'nixpkgs/nixos/modules/installer/tools/nix-fallback-paths.nix' was not found in the Nix search path (add it using $NIX_PATH or -I)
> 
>        at «none»:0: (source not available)
> ```
>
> But with plain pkexec all fine.

I'm not really sure, but this looks like missing git so maybe take a look at https://github.com/NixOS/nixpkgs/pull/343556
