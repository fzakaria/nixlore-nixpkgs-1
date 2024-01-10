From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [RFC 140 2a] `pkgs/by-name`: Enforce for new packages
Date: Wed, 10 Jan 2024 18:30:10 +0000
Message-ID: <275539.rc1447773976@nixpkgs.nixlore.dev>
In-Reply-To: <275539.rc1446686252@nixpkgs.nixlore.dev>
References: <275539@nixpkgs.nixlore.dev> <275539.rc1446686252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275539#discussion_r1447773976
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/test/nixpkgs-check-by-name/src/eval.nix b/pkgs/test/nixpkgs-check-by-name/src/eval.nix
> @@ -79,15 +79,34 @@ let
> [...]
> +          else
> +            { EvalFailure = null; };
> +      }
> +    ]
> +  ) (builtins.attrNames (builtins.removeAttrs pkgs attrs));
>  in
> -attrInfos
> +byNameAttrs ++ nonByNameAttrs

Doesn't matter much, but it makes the resulting error ordering a bit nicer, I adjusted it now to always sort it in https://github.com/NixOS/nixpkgs/pull/275539/commits/cbff02834f3c0a1daa3502566fcf19433f9ca214 :)
