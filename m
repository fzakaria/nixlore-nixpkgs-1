From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `lib.lists.sortOn`: init
Date: Fri, 08 Dec 2023 19:26:09 +0000
Message-ID: <272744.rc1420930871@nixpkgs.nixlore.dev>
In-Reply-To: <272744.rc1419860918@nixpkgs.nixlore.dev>
References: <272744@nixpkgs.nixlore.dev> <272744.rc1419860918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272744#discussion_r1420930871
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/lists.nix b/lib/lists.nix
> @@ -612,6 +616,42 @@ rec {
> [...]
> +    in
> +      map
> +        (x: builtins.elemAt x 1)
> +        (sort
> +          # Compare the first element of the pairs
> +          # Do not factor out the `<`, to avoid calls in hot code; duplicate instead.
> +          (a: b: head a < head b)
> +          pairs);

Slightly skeptical because it's still allocating a list.
If someone wants to benchmark, they are free to do so.

I'd like to move on to the original problem I was trying to solve, and this is already an asymptotic improvement for that.
