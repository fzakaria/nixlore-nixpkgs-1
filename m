From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pam_ssh_agent_auth: fix build with gcc14
Date: Fri, 27 Dec 2024 20:58:40 +0000
Message-ID: <368612.rc1898711724@nixpkgs.nixlore.dev>
In-Reply-To: <368612.rc1898697756@nixpkgs.nixlore.dev>
References: <368612@nixpkgs.nixlore.dev> <368612.rc1898697756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/368612#discussion_r1898711724
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pa/pam_ssh_agent_auth/package.nix b/pkgs/by-name/pa/pam_ssh_agent_auth/package.nix
> @@ -54,6 +54,11 @@ stdenv.mkDerivation rec {
>      "--with-cflags=-I$PWD"
>    ];
>  
> +  env.NIX_CFLAGS_COMPILE = toString [
> +    "-Wno-error=implicit-function-declaration"
> +    "-Wno-error=incompatible-pointer-types"
> +  ];

It looks like it is stable enough, there are already a handful of packages with Debian patches being pulled in:

https://github.com/search?q=repo%3ANixOS%2Fnixpkgs+sources.debian.org&type=code

In August of last year, someone added a helper for fetching Debian patches, [`fetchDebianPatch`](https://github.com/NixOS/nixpkgs/blob/e752b73238588a9959a3d89697e408cf90dca606/pkgs/build-support/fetchdebianpatch/default.nix)[[docs]](https://ryantm.github.io/nixpkgs/builders/fetchers/#fetchdebianpatch):

https://github.com/NixOS/nixpkgs/blob/e752b73238588a9959a3d89697e408cf90dca606/pkgs/build-support/fetchdebianpatch/default.nix#L1-L24

It is less-utilized than just fetching directly from sources.debian.org, but is probably the cleaner way to go.
