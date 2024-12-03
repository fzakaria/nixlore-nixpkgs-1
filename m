From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Tue, 03 Dec 2024 00:38:49 +0000
Message-ID: <359984.rc1866812376@nixpkgs.nixlore.dev>
In-Reply-To: <359984.patch.168b2ab6838a@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev> <359984.patch.168b2ab6838a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#discussion_r1866812376
X-GitHub-Login: 9999years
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

This sort of pattern is really opaque and challenging to read. I'd like to have some more comments explaining what's going on here. (E.g., "A scope means that packages in the same directory can refer to each other...").

Also, I'd really prefer if `f` had a more descriptive name. Any of `inner`, `helper`, or `recurse` would be fine.
