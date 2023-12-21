From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] `lib.converge`: Deprecate
Date: Thu, 21 Dec 2023 14:01:49 +0000
Message-ID: <275760.rc1434114194@nixpkgs.nixlore.dev>
In-Reply-To: <275760.patch.0255622f65df@nixpkgs.nixlore.dev>
References: <275760@nixpkgs.nixlore.dev> <275760.patch.0255622f65df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/275760#discussion_r1434114194
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -92,15 +92,22 @@ rec {
>      0
>      ```
>  
> +    :::{.warning}
> +    This function is deprecated, see <https://github.com/NixOS/nixpkgs/pull/275760> for alternatives.

```suggestion
    This function is **inefficient**, and must only be used when no better algorithm exists for the problem at hand.
    The inefficiency stems from
    - performing potentially very large equality checks on each iteration, leading to O(n²) complexity,
    - equality checks may defeat laziness in the returned data structure,
    - and the inability to carry over already computed information from one iteration to the next.
    Instead, consider using
    - `fix`, if `f` is not strict in its argument
```

Also add the suggestions from the PR description.
