From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `lib.lists.sortOn`: init
Date: Fri, 08 Dec 2023 02:20:07 +0000
Message-ID: <272744.rc1419860918@nixpkgs.nixlore.dev>
In-Reply-To: <272744.patch.50793752a71b@nixpkgs.nixlore.dev>
References: <272744@nixpkgs.nixlore.dev> <272744.patch.50793752a71b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/272744#discussion_r1419860918
X-GitHub-Login: infinisil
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

It could be that this is more efficient:
```nix
let
  image = map f list;
in
map
  (elemAt list)
  (sort
    (i: j:
      elemAt image i < elemAt image j
    )
    (genList id (length list))
  )
```
Don't really mind it being the most efficient though :)
