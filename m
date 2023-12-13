From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] `lib.path.hasStorePathPrefix`: init
Date: Wed, 13 Dec 2023 16:16:30 +0000
Message-ID: <273883.rc1425586845@nixpkgs.nixlore.dev>
In-Reply-To: <273883.rc1425332048@nixpkgs.nixlore.dev>
References: <273883@nixpkgs.nixlore.dev> <273883.rc1425332048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/273883#discussion_r1425586845
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/default.nix b/lib/path/default.nix
> @@ -321,6 +344,62 @@ in /* No rec! Add dependencies on this file at the top. */ {
> [...]
> +    Instead this function only handles path values themselves,
> +    which occur when Nix files in the store use relative path expressions.
> +    :::
> +
> +    Type:
> +      hasStorePathPrefix :: Path -> Bool
> +
> +    Example:

I was actually not sure about derivations myself, because you can't actually get path values to derivations legitimately, and Nix even has a check preventing derivation names ending with `.drv` (unless RFC 92 stuff).

But, after thinking about it, just sticking to the reference docs on store paths (lovely to have that!) should be best. There, store derivations are clearly indicated as also having a store path.

I reordered these sections as you suggested now :)
