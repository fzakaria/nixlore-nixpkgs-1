From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Sun, 12 Jan 2025 10:00:38 +0000
Message-ID: <359984.rc1912412379@nixpkgs.nixlore.dev>
In-Reply-To: <359984.rc1902085395@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev> <359984.rc1902085395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#discussion_r1912412379
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -372,46 +393,100 @@ in
> [...]
> +      newScope ? throw "lib.packagesFromDirectoryRecursive: newScope wasn't passed in args",
>        directory,
> -      ...
> -    }:
> +      # recurseIntoDirectory can modify the function used when processing directory entries
> +      #  and recurseArgs can (optionally) hold data for its use ; see nixdoc above
> +      recurseArgs ? throw "lib.packagesFromDirectoryRecursive: recurseArgs wasn't passed in args",
> +      recurseIntoDirectory ?

> This function could be its own unit. For example defaultRecurseIntoDirectory. This makes it possible to unit-test and reuse this function. I think inline here is a little bit unhappy.

I went with inline specifically because the function doesn't make sense outside of this default case, and IMO could easily lead towards relatively-subtle bugs when used standalone.

For the same reason, it's exercised by `packagesFromDirectoryRecursive`'s tests rather than tested on its own, because its only sensible specification is in terms of `pFDR`'s default behaviour.

(We'd also be making a stronger commitment, in terms of backwards compatibility, as it needs to be guaranteed under all circumstances, rather than the specific context of `pFDR`)

> Also this inline documentation as plain comment will not render into any documentation.
> If you pull this out you can write a nice doc-comment describing the behavior.

I'm aware, it's a source comment which refers back to the doc-comment, and does not provide information which the rendered documentation does not already.

> This will make it much easier for people to understand and implement their own function if needed.

Could you clarify what is “this” ?  If you mean having the default `recurseIntoDirectory` split into its own function, that seems to me strictly-worse than improving the examples in `pFDR`'s documentation:
- unlike examples, the code of this hypothetical `defaultRecurseIntoDirectory` would only be visible to users who are looking at `filesystem.nix`, at which point they could as well look at the default value ;
- the default is a poor example, as it mixes two distinct usecases (with and without scopes) so I'd be more in favour of adding an example showing how to implement scopes manually.
