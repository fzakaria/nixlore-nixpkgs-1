From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] taler-exchange,taler-merchant: fix description
Date: Thu, 28 Nov 2024 14:35:39 +0000
Message-ID: <359858.rc1862306588@nixpkgs.nixlore.dev>
In-Reply-To: <359858.patch.9bdf42fec35d@nixpkgs.nixlore.dev>
References: <359858@nixpkgs.nixlore.dev> <359858.patch.9bdf42fec35d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359858#discussion_r1862306588
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/taler-exchange/package.nix b/pkgs/by-name/ta/taler-exchange/package.nix
> @@ -102,10 +102,11 @@ stdenv.mkDerivation (finalAttrs: {
>    checkTarget = "check";
>  
>    meta = {
> -    description = ''
> +    description = "The GNU Taler exchange";

According to [the docs](https://github.com/NixOS/nixpkgs/blob/6a98838fbf7d834ecd569a30b20a09daade50ffe/pkgs/README.md#meta-attributes):

>* `meta.description` must:
>   * Not start with the definite or an indefinite article.

So we need to remove `The` at the start.

We can perhaps be more descriptive as well. For example::

```suggestion
    description = "Exchange component for the GNU Taler electronic payment system";
```
