From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.packagesFromDirectoryRecursive: init
Date: Tue, 05 Dec 2023 01:42:31 +0000
Message-ID: <270537.rc1414741551@nixpkgs.nixlore.dev>
In-Reply-To: <270537.r1763752440@nixpkgs.nixlore.dev>
References: <270537@nixpkgs.nixlore.dev> <270537.r1763752440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270537#discussion_r1414741551
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
> @@ -9,36 +9,23 @@ let
> [...]
> -  packageFiles = mergeAttrsList (mapAttrsToList namesForShard (readDir baseDirectory));
> +  # Read packages from `baseDirectory` and then strip the shard names (the
> +  # outermost attributes).
> +  packagePaths =
> +    mergeAttrsList
> +      (mapAttrsToList
> +        (_shard: packages: packages)
> +        (packageFilesFromDirectory { directory = baseDirectory; }));

As already mentioned before, I don't think anything should be changed in this file. Yes I did ask to make it be shared with `pkgs/by-name` originally, but I don't think that should be done anymore. It's distinctly different that just having `packageFilesFromDirectory` for this very use case doesn't make any sense, especially when half of its functionality can't be used here anyways.

And considering that, we don't need this separate function.
