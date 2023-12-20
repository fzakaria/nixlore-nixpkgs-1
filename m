From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: Use bespoke type checking
Date: Wed, 20 Dec 2023 18:46:47 +0000
Message-ID: <273935.rc1433068399@nixpkgs.nixlore.dev>
In-Reply-To: <273935.patch.4a5f2bd6e88c@nixpkgs.nixlore.dev>
References: <273935@nixpkgs.nixlore.dev> <273935.patch.4a5f2bd6e88c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273935#discussion_r1433068399
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -329,16 +319,13 @@ let
> [...]
> -      check = x: x == {} || ( # Accept {} for tests that are unsupported
> +      verify = x: x == {} || ( # Accept {} for tests that are unsupported
>          isDerivation x &&
>          x ? meta.timeout
>        );
> -      merge = lib.options.mergeOneOption;
> -    });
> +    };

Is this correct? I'm struggling to find a `meta.tests`. `passthru.tests` is the convention.
