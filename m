From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] koboldcpp: use python3, fix cuda linkage, patch out unused flags, streamline callPackage args
Date: Thu, 11 Jul 2024 17:57:31 +0000
Message-ID: <325540.rc1674437348@nixpkgs.nixlore.dev>
In-Reply-To: <325540.rc1669900645@nixpkgs.nixlore.dev>
References: <325540@nixpkgs.nixlore.dev> <325540.rc1669900645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325540#discussion_r1674437348
X-GitHub-Login: SomeoneSerge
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

`makeLibraryPath` is enough yes, it does add the `/lib` suffix and also chooses the correct output for derivations
