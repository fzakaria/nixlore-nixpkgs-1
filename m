From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `lib.lists.sortOn`: init
Date: Fri, 08 Dec 2023 21:09:29 +0000
Message-ID: <272744.rc1421028790@nixpkgs.nixlore.dev>
In-Reply-To: <272744.patch.50793752a71b@nixpkgs.nixlore.dev>
References: <272744@nixpkgs.nixlore.dev> <272744.patch.50793752a71b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272744#discussion_r1421028790
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -612,6 +619,45 @@ rec {
> [...]
> +    **Performance**:
> +
> +    Besides convenience, the passed function `f` is only evaluated once per item,
> +    unlike an unprepared [`sort`](#function-library-lib.lists.sort) using
> +    `f p < f q`.
> +
> +    However, if `f` is cheap, then such a `sort` may be cheaper, because `sort`
> +    does not allocate an intermediate list of `(a, b)` pairs.

This is also a bit confusing. It implies that `sortOn` does this allocation, but I think it would be better to be explicit about it if you want to mention it. Still not convinced it's worth pointing this out this specifically though. If somebody is really concerned about performance they should benchmark.
