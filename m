From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umu-launcher: 1.1.4 -> 1.2.5 & init pyzstd
Date: Fri, 14 Feb 2025 21:28:45 +0000
Message-ID: <381975.rc1956739236@nixpkgs.nixlore.dev>
In-Reply-To: <381975.rc1956717340@nixpkgs.nixlore.dev>
References: <381975@nixpkgs.nixlore.dev> <381975.rc1956717340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381975#discussion_r1956739236
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umu-launcher-unwrapped/package.nix b/pkgs/by-name/um/umu-launcher-unwrapped/package.nix
> @@ -1,51 +1,63 @@
> [...]
> +      xxhash
> +    ];
>  
>    pyproject = false;
>    configureScript = "./configure.sh";
>  
> +  configureFlags = [
> +    "--use-system-pyzstd"

I don't think so.

It was [already established](https://github.com/NixOS/nixpkgs/pull/381975#discussion_r1955717700) that all make targets should run regardless of the `with*` args, and this is just configuring whether the makefile would use system vs build itself these dependencies if they were actually needed.

Since this is flags for `./configure.sh`, which is only responsible for turning `Makefile.in` into an actual `Makefile`.

But maybe @R1kaB3rN has some better insight than me.
