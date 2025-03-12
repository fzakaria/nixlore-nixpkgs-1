From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pytestCheckHook: support inclusion and exclusion of path globs, test items, keywords, and markers
Date: Wed, 12 Mar 2025 22:46:31 +0000
Message-ID: <386513.rc1992395711@nixpkgs.nixlore.dev>
In-Reply-To: <386513.rc1992277188@nixpkgs.nixlore.dev>
References: <386513@nixpkgs.nixlore.dev> <386513.rc1992277188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/386513#discussion_r1992395711
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/python/mk-python-derivation.nix b/pkgs/development/interpreters/python/mk-python-derivation.nix
> @@ -439,13 +443,29 @@ let
> [...]
>          "unittestFlags"
>          "unittestFlagsArray"
>        ] attrs
> +      //
> +        lib.mapAttrs
> +          (
> +            name: value:
> +            lib.throwIf (attrs.${name} == [ ])

Such verbose constraint has an additional impact of enforcing list-based specifications (instead of space-separated strings or empty strings) when `__structuredAttrs = false`, but I haven't seen it elsewhere and I'm unsure if we should proceed with it.

@SuperSandro2000 What do you think about this?
