From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Sun, 19 Jan 2025 00:22:32 +0000
Message-ID: <359984.rc1921290293@nixpkgs.nixlore.dev>
In-Reply-To: <359984.patch.168b2ab6838a@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev> <359984.patch.168b2ab6838a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#discussion_r1921290293
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/filesystem.nix b/lib/filesystem.nix
> @@ -372,46 +369,59 @@ in
> [...]
> +      recurseIntoAttrs (makeScope newScope (self:
> +        # generate the attrset representing the directory, using the new scope's `callPackage` and `newScope`
> +        processDir (args // {
> +          inherit (self) callPackage newScope;
> +        })
> +      ))
> +    else
> +      processDir args

Probably makes sense to move `recurseIntoAttrs` into `processDir` to apply it unconditionally.
