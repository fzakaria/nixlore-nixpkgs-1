From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Fri, 06 Dec 2024 10:25:53 +0000
Message-ID: <362278.rc1873002840@nixpkgs.nixlore.dev>
In-Reply-To: <362278.rc1872931453@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.rc1872931453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1873002840
X-GitHub-Login: GGG-KILLER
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

Honestly, I was considering if we couldn't just simplify this to accept just files instead.

Giving too many options is also an issue imo.

But I guess this could be simplified, I'll look into it.
