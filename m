From: "9999years" <9999years@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Tue, 03 Dec 2024 18:05:13 +0000
Message-ID: <359984.rc1868184365@nixpkgs.nixlore.dev>
In-Reply-To: <359984.patch.168b2ab6838a@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev> <359984.patch.168b2ab6838a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#discussion_r1868184365
X-GitHub-Login: 9999years
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -306,106 +309,154 @@ in
> [...]
> -        }
> +      # recurseIntoDirectory can modify the function used when processing directory entries; see nixdoc above
> +      recurseIntoDirectory ?
> +        if args ? newScope then
> +          # `processDir` is the same function as defined above
> +          # `args` are the arguments passed to (this recursive call of) `packagesFromDirectoryRecursive`
> +          processDir: { newScope, ... }@args:
> +            # create a new scope and mark it `recurseForDerivations`; see

```suggestion
            # Create a new scope and mark it `recurseForDerivations`.
            # This lets the packages refer to each other.
            # See:
```
