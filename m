From: "nicoonoclaste" <nicoonoclaste@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] lib.packagesFromDirectoryRecursive: use explicit recursion, support nested scopes
Date: Sun, 12 Jan 2025 12:57:56 +0000
Message-ID: <359984.rc1912446285@nixpkgs.nixlore.dev>
In-Reply-To: <359984.rc1902085395@nixpkgs.nixlore.dev>
References: <359984@nixpkgs.nixlore.dev> <359984.rc1902085395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/359984#discussion_r1912446285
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

> How about pulling this into the let block above?

That might have some performance implications, but honestly it's not that clear, and having more-readable code seems to me more important than a likely-premature optimization.  Let's do that  :+1: 

> I think you have one example in the docs above?

Yeah, there already were a couple
