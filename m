From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umu-launcher: 1.1.4 -> 1.2.5 & init pyzstd
Date: Fri, 14 Feb 2025 22:06:47 +0000
Message-ID: <381975.rc1956769948@nixpkgs.nixlore.dev>
In-Reply-To: <381975.rc1956717340@nixpkgs.nixlore.dev>
References: <381975@nixpkgs.nixlore.dev> <381975.rc1956717340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381975#discussion_r1956769948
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

Yeah, I get where you're coming from.

From my perspective, it's less “asking it to _use_ the system dependency” and more “telling it _not to build_ the dependency itself,” implying it'll be available on the system at runtime.

I guess it begs the question of whether the dependency is actually optional. My assumption is that optional dependencies are checked for at runtime.

@R1kaB3rN will know better than me.
