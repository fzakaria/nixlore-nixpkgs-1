From: "R1kaB3rN" <R1kaB3rN@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umu-launcher: 1.1.4 -> 1.2.5 & init pyzstd
Date: Fri, 14 Feb 2025 23:45:24 +0000
Message-ID: <381975.rc1956886319@nixpkgs.nixlore.dev>
In-Reply-To: <381975.rc1956717340@nixpkgs.nixlore.dev>
References: <381975@nixpkgs.nixlore.dev> <381975.rc1956717340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/381975#discussion_r1956886319
X-GitHub-Login: R1kaB3rN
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

Unlike xxhash and cbor2, pyzstd will not be checked at runtime. The expectation is for that package to be in the _vendor directory. If not, then package maintainers must specify it as a required dependency otherwise, in certain cases, users will crash.
