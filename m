From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Sun, 19 Jan 2025 09:26:06 +0000
Message-ID: <359984.rc1921509472@nixpkgs.nixlore.dev>
In-Reply-To: <359984.rc1921290293@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev> <359984.rc1921290293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#discussion_r1921509472
X-GitHub-Login: nicoonoclaste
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

Yes.  I initially did so, then pushed it back to a [follow-up PR] because CI could then find additional derivations (good!) ... some of which were broken.

Thanks for confirming this is the correct thing to do: I thought so as well, but didn't get anyone to pitch in, one way or the other, when I asked for comments on that.

[follow-up PR]: https://github.com/NixOS/nixpkgs/pull/369421
