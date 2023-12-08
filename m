From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `lib.lists.sortOn`: init
Date: Fri, 08 Dec 2023 02:07:55 +0000
Message-ID: <272744.rc1419855590@nixpkgs.nixlore.dev>
In-Reply-To: <272744.patch.50793752a71b@nixpkgs.nixlore.dev>
References: <272744@nixpkgs.nixlore.dev> <272744.patch.50793752a71b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272744#discussion_r1419855590
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -612,6 +616,42 @@ rec {
>        if len < 2 then list
>        else (sort strictLess pivot.left) ++  [ first ] ++  (sort strictLess pivot.right));
> 
> +  /*
> +    Sort a list based on the default comparison of a derived property `b`.
> +
> +    This calls the function only once per element, so if your function is non-trivial,
> +    it is easily twice as efficient as an unprepared [`sort`](#function-library-lib.lists.sort), and then a log(n) factor.

I don't think the exact improved efficiency is very relevant for users, how about just

```suggestion
    it can be much more efficient than an unprepared [`sort`](#function-library-lib.lists.sort).
```
