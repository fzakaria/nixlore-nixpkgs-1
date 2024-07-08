From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: lib.composeExtensions reference to overlays
Date: Mon, 08 Jul 2024 09:56:07 +0000
Message-ID: <325479.rc1668342977@nixpkgs.nixlore.dev>
In-Reply-To: <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
References: <325479@nixpkgs.nixlore.dev> <325479.patch.b8c8cbbbdf66@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/325479#discussion_r1668342977
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/fixed-points.nix b/lib/fixed-points.nix
> @@ -311,28 +311,40 @@ rec {
> [...]
>  
> -    : 2\. Function argument
> +    : The second `overlay` to apply
>  
>      `final`
>  
> -    : 3\. Function argument
> +    : The initial value for the fixpoint iteration.

- Lazy fixpoints are not iterated.
- The value of a fixpoint is just the fixpoint.
  - If you imagine you could plot the function (as in its [math description](https://en.wikipedia.org/wiki/Fixed_point_%28mathematics%29), the result forms an actual point on the graph. (Not an elaboration to add here, but maybe over at `fix`)

```suggestion
    : The fixpoint when the overlays are evaluated with [`fix`](#function-library-lib.fixedPoints.fix).
```
