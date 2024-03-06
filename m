From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc: add details on `mapAttrsRecursive[Cond]`
Date: Wed, 06 Mar 2024 07:10:30 +0000
Message-ID: <293509.rc1513938121@nixpkgs.nixlore.dev>
In-Reply-To: <293509.rc1513884593@nixpkgs.nixlore.dev>
References: <293509@nixpkgs.nixlore.dev> <293509.rc1513884593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/293509#discussion_r1513938121
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/attrsets.nix b/lib/attrsets.nix
> @@ -680,52 +680,50 @@ rec {
> [...]
> -     see `mapAttrsRecursiveCond`.
> +    For a function that gives you control over what counts as a leaf, see `mapAttrsRecursiveCond`.
>  
> -     Example:
> -       mapAttrsRecursive (path: value: concatStringsSep "-" (path ++ [value]))
> -         { n = { a = "A"; m = { b = "B"; c = "C"; }; }; d = "D"; }
> -       => { n = { a = "n-a-A"; m = { b = "n-m-b-B"; c = "n-m-c-C"; }; }; d = "d-D"; }
> +    Example:

See https://github.com/NixOS/nixpkgs/pull/292310 for an example of the kind of changes you'll need to make (you can also leave it to @hsjobeki and me since our plan is to migrate all the code in `lib` in batches to the new docstrings).
