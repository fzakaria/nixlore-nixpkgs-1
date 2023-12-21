From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv/check-meta: Use bespoke type checking
Date: Thu, 21 Dec 2023 21:21:09 +0000
Message-ID: <273935.rc1434522699@nixpkgs.nixlore.dev>
In-Reply-To: <273935.rc1433068399@nixpkgs.nixlore.dev>
References: <273935@nixpkgs.nixlore.dev> <273935.rc1433068399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273935#discussion_r1434522699
X-GitHub-Login: roberth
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

IIRC `tests` is a normal package attribute, and not in `meta` because it would make `meta` non-serializable.
