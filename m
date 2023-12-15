From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.generators: made toLua accept derivations too
Date: Fri, 15 Dec 2023 14:05:39 +0000
Message-ID: <274308.rc1428011902@nixpkgs.nixlore.dev>
In-Reply-To: <274308.rc1427845131@nixpkgs.nixlore.dev>
References: <274308@nixpkgs.nixlore.dev> <274308.rc1427845131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/274308#discussion_r1428011902
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -525,6 +525,8 @@ ${expr "" v}
>            "(${v.expr})"
>          else if v == { } then
>            "{}"
> +        else if libAttr.isDerivation v then
> +          ''"${toString v}"''

thanks for the review. I will merge this now to unblock other stuff but I keep in mind your comment for my next PRs, I might add some tests too.
I would also like if we could avoid nix-specific names and use directly in buildLuarocksPackages the luarocks config names. @mrcjkb
