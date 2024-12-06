From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Fri, 06 Dec 2024 12:39:00 +0000
Message-ID: <362278.rc1873271860@nixpkgs.nixlore.dev>
In-Reply-To: <362278.rc1872931453@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.rc1872931453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1873271860
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -1,23 +1,43 @@
> [...]
>    }:
> +  let
> +    callNupkg = pkg: if lib.isDerivation pkg then pkg else fetchNupkg pkg;
> +
> +    loadDeps =
> +      x:
> +      if x == null then
> +        [ ]

> Giving too many options is also an issue imo.

True, although if some of those options have legitimate use-cases and they aren't too complex to implement & maintain then I'd rather be flexible.

For instance it may be feasible that users want to dynamically generate a list of deps themselves rather than using `nuget-to-*`... Although I don't know how realistic that example is?

I'm guessing this is similar to the non-list derivation case?
