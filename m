From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make NixOS/nixpkgs Flake pure
Date: Mon, 10 Jun 2024 00:50:54 +0000
Message-ID: <317772.rc1632464811@nixpkgs.nixlore.dev>
In-Reply-To: <317772.patch.8bb66a4929ed@nixpkgs.nixlore.dev>
References: <317772@nixpkgs.nixlore.dev> <317772.patch.8bb66a4929ed@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/317772#discussion_r1632464811
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/release.nix b/lib/tests/release.nix
> @@ -24,7 +24,10 @@ in
>        #
>        #   https://github.com/NixOS/nixpkgs/issues/272591
>        #
> -      [(import ../../pkgs/test/release {})]
> +      [(import ../../pkgs/test/release {
> +        inherit pkgs lib;
> +        pkgs-path = pkgs.path;
> +      })]

I don't think `pkgs-path` has to be set anymore (and `pkgs.path` is a bit of an odd-ball anyways). Furthermore, I'm just seeing that @lf- opened https://github.com/NixOS/nixpkgs/pull/318654 which also changes this part, notably also setting Nix, which I think is good, so:

```suggestion
      [(import ../../pkgs/test/release {
        inherit pkgs lib nix;
      })]
```
