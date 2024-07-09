From: "4evy" <4evy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Tue, 09 Jul 2024 14:39:16 +0000
Message-ID: <325540.rc1670649282@nixpkgs.nixlore.dev>
In-Reply-To: <325540.rc1669900645@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.rc1669900645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1670649282
X-GitHub-Login: 4evy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/koboldcpp/package.nix b/pkgs/by-name/ko/koboldcpp/package.nix
> @@ -43,23 +47,25 @@ let
> [...]
>      rev = "refs/tags/v${finalAttrs.version}";
> -    sha256 = "sha256-zqRlQ8HgT4fmGHD6uxxa2duZrx9Vhxd+gm1XQ7w9ay0=";
> +    sha256 = "sha256-808HyqrB9/cFJU7nq7Cm5Fm4OFPML4oQtnv0hystwAg=";
>    };
>  
>    enableParallelBuilding = true;
>  
> +  LD_LIBRARY_PATH = [ addDriverRunpath.driverLink ];

I think I'll need a bit of a helping hand on this here, what exactly do I need to do here?

I prefixed the `LD_LIBRARY_PATH` in `postFixup`, is that enough?

```nix
${lib.optionalString config.cudaSupport ''
  \
    --prefix LD_LIBRARY_PATH: "${lib.makeLibraryPath finalAttrs.LD_LIBRARY_PATH}"
''}
```
