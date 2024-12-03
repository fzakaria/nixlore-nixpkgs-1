From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Tue, 03 Dec 2024 10:55:09 +0000
Message-ID: <359984.rc1867499695@nixpkgs.nixlore.dev>
In-Reply-To: <359984.rc1866812376@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev> <359984.rc1866812376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#discussion_r1867499695
X-GitHub-Login: nicoonoclaste
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -361,32 +360,49 @@ in
> [...]
> +        if args ? newScope then
> +          # when `newScope` is provided, create a new scope when recursing into a directory (incl. the top one)
> +          f: { newScope, ... }@args:
> +            lib.recurseIntoAttrs (lib.makeScope newScope (self:
> +              f (args // {
> +                inherit (self) callPackage newScope;
> +              })
> +            ))

> This sort of pattern is really opaque and challenging to read.

I agree explicit recursion is one of the more-complex constructions used in nixpkgs; I just couldn't find a simpler way to allow injecting scope creation, short of hard-coding that as a feature.

I am intending to document what `recurseIntoDirectory` does, and how it is used, in the `nixdoc` (so it is also visible in the nixpkgs manual) but that is blocked on the documentation PR and #361424.  Given that it is about to land, I could rebase atop it and get to writing this PR's documentation.

> I'd like to have some more comments explaining what's going on here. (E.g., "A scope means that packages in the same directory can refer to each other...")

I'm slightly confused, as there is a comment right above the block you quoted, and I don't think the code comments should explain nixpkgs concepts (like scopes)

However, I can add a link to the relevant example (from the documentation PR) as well as `lib.customisation.makeScope` (*de facto* the reference documentation for scopes)
