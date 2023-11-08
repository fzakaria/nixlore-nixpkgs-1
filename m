From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.flax: dependencies and tests check up
Date: Wed, 08 Nov 2023 19:59:12 +0000
Message-ID: <266239.rc1387137838@nixpkgs.nixlore.dev>
In-Reply-To: <266239.rc1387029714@nixpkgs.nixlore.dev>
References: <266239@nixpkgs.nixlore.dev> <266239.rc1387029714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/266239#discussion_r1387137838
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flax/default.nix b/pkgs/development/python-modules/flax/default.nix
> @@ -37,24 +40,27 @@ buildPythonPackage rec {
> [...]
> -    matplotlib
>      msgpack
>      numpy
>      optax
> +    pyyaml
>      rich
>      tensorstore
> +    typing-extensions

IMO: we should include all dependencies instead of relying on the indirectly brought in ones. And following upstream codes instead of trying to be smart would cut the maintenance cost down.
