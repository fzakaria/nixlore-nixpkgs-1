From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python312Packages.pony: fix python3.12 compat, fix flask-mailman, fix flask-security-too
Date: Wed, 10 Jul 2024 13:58:04 +0000
Message-ID: <325181.rc1672324584@nixpkgs.nixlore.dev>
In-Reply-To: <325181.patch.917a44a660da@nixpkgs.nixlore.dev>
References: <325181@nixpkgs.nixlore.dev> <325181.patch.917a44a660da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325181#discussion_r1672324584
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pony/default.nix b/pkgs/development/python-modules/pony/default.nix
> @@ -4,23 +4,31 @@
> [...]
>      rev = "refs/tags/v${version}";
>      hash = "sha256-wBqw+YHKlxYplgsYL1pbkusHyPfCaVPcH/Yku6WDYbE=";
>    };
> +  patches = [
> +    # https://github.com/ponyorm/pony/pull/713
> +    (fetchpatch {
> +      name = "py12-compat.patch";
> +      url = "https://github.com/ponyorm/pony/pull/713/commits/5a37f6d59b6433d17d6d56b54f3726190e98c98f.patch";

```suggestion
      url = "https://github.com/ponyorm/pony/commit/5a37f6d59b6433d17d6d56b54f3726190e98c98f.patch";
```
