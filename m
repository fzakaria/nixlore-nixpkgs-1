From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] lib/types.nix: implement getSubOptions for either
Date: Fri, 24 Oct 2025 16:06:05 +0000
Message-ID: <422272.rc2461148934@nixpkgs.nixlore.dev>
In-Reply-To: <422272.patch.8895863b02ad@nixpkgs.nixlore.dev>
References: <422272@nixpkgs.nixlore.dev> <422272.patch.8895863b02ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/422272#discussion_r2461148934
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -1367,6 +1367,9 @@ let
>        # Either value of type `t1` or `t2`.
>        either =
>          t1: t2:
> +        let
> +          isEitherOrSubmodule = t: t.name == "either" || t.name == "submodule";

A cleaner way to write this would be:

```suggestion
          isEitherOrSubmodule = t: elem t.name [ "either" "submodule" ];
```

However, as per my comment on the comment below, I don't think these special cases should exist _at all_.
