From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `lib.lists.sortOn`: init
Date: Fri, 08 Dec 2023 02:10:15 +0000
Message-ID: <272744.rc1419856586@nixpkgs.nixlore.dev>
In-Reply-To: <272744.patch.50793752a71b@nixpkgs.nixlore.dev>
References: <272744@nixpkgs.nixlore.dev> <272744.patch.50793752a71b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272744#discussion_r1419856586
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -612,6 +616,42 @@ rec {
> [...]
> +    because `sort` does not allocate an intermediate list of `(a, b)` pairs.
> +
> +    The items are returned in `b`-increasing order.
> +
> +    **Laws**:
> +    ```nix
> +    sortOn f == sort (a: b: f a < f b)
> +    ```

Needs some better names to not be confusing, `a` and `b` are used for both the arguments and the input/output types of `f`.
