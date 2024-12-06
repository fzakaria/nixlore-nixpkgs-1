From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Fri, 06 Dec 2024 21:02:20 +0000
Message-ID: <362278.rc1873989423@nixpkgs.nixlore.dev>
In-Reply-To: <362278.rc1873301378@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.rc1873301378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1873989423
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
> @@ -12,24 +12,55 @@
> [...]
> +  loadDeps =
> +    x:
> +    if x == null then
> +      [ ]
> +    else if lib.isDerivation x then
> +      [ x ]
> +    else if builtins.isList x then
> +      builtins.map callNupkg x

Yes. But that's intentional, because JSON cannot contain actual derivations.

This allows the list to contain _either_ derivations or arguments passed to `fetchNupkg`.
