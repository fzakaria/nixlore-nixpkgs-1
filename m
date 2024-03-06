From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nix docs: remove `with lib;` from example code
Date: Wed, 06 Mar 2024 17:08:12 +0000
Message-ID: <293767.rc1514863590@nixpkgs.nixlore.dev>
In-Reply-To: <293767.rc1514661595@nixpkgs.nixlore.dev>
References: <293767@nixpkgs.nixlore.dev> <293767.rc1514661595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293767#discussion_r1514863590
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.section.md b/doc/languages-frameworks/python.section.md
> @@ -130,12 +130,12 @@ buildPythonPackage rec {
> [...]
>      description = "Framework for writing tests";
>      homepage = "https://github.com/pytest-dev/pytest";
> -    license = licenses.mit;
> -    maintainers = with maintainers; [ domenkozar lovek323 madjar lsix ];
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ domenkozar lovek323 madjar lsix ];
>    };
>  }

I believe that the idea of "distributive property of `with`" is strongly ingrained on the minds of many contributors around here.
I believe it is a compromise between the overzealous of removing `with` unconditionally on a side, and the overly globalized scope of with on the other.

Also, as said by eclairevoyant in https://github.com/NixOS/nixpkgs/issues/208242#issuecomment-1700396671, the documentation encourages that reckless use of `with lib;`. 
We should be consistent among the docs.

----------

Also I believe that the arguments against restricting the scopes of with are not well grounded.

Why there are so many appearances of `lib.mdDoc` inside `nixos/`, at the same time they are under a `with lib;` scope?
I found more than 12k+ matches for `lib.mdDoc`, and more than 50 such appearances on `systemd-unit-options.nix`, why?

Treewide massive code generation is not an acceptable answer anymore since this phenomenon appears around new code (generally from novices that pick existing code as a template).

----------

> E.g. version will not be pulled from lib.

You don't really know this until someone evaluates `with`. And [the rules of with are far from being intuitive](https://github.com/NixOS/nix/issues/490)
