From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib: add flake information to lib.trivial
Date: Sat, 20 Jan 2024 11:37:27 +0000
Message-ID: <278522.rc1460390081@nixpkgs.nixlore.dev>
In-Reply-To: <278522.rc1452713803@nixpkgs.nixlore.dev>
References: <278522@nixpkgs.nixlore.dev> <278522.rc1452713803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/278522#discussion_r1460390081
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/flake-info.nix b/lib/flake-info.nix
> @@ -16,5 +16,8 @@ finalLib: prevLib: # lib overlay
>      versionSuffix =
>        ".${finalLib.substring 0 8 (self.lastModifiedDate or "19700101")}.${self.shortRev or "dirty"}";
>      revisionWithDefault = default: self.rev or default;
> +
> +    isFlake = true;
> +    nixpkgsStorePathString = toString self;

> depends on a load of C++nix implementation details

I don't think path value semantics can be considered implementation details.

Path values have been an integral part of the language since basically forever. Any Nix implementation needs to implement path value semantics. I don't think the lazy-trees author appreciated that when they wrote the branch.
The problems with `self.outPath` and in-flake `./.` are squarely with Flakes.

> gate the UX improvement that many people want on a new Nix version

This is unfortunate, but I don't think it's an excuse for making a mess in `nixpkgs`.

> wonder if injecting it directly into NixOS is the least bad option

I'll take a messy implementation over a messy interface any day.
