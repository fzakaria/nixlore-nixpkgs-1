From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Mon, 16 Dec 2024 15:43:06 +0000
Message-ID: <362278.rc1887052435@nixpkgs.nixlore.dev>
In-Reply-To: <362278.rc1886961388@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.rc1886961388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1887052435
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
> @@ -20,16 +47,17 @@ let
> [...]
> -        callPackage nugetDeps { fetchNuGet = fetchNupkg; }
> +    if nugetDeps == null then
> +      [ ]
> +    else if lib.isDerivation nugetDeps then
> +      [ nugetDeps ]
> +    else if lib.isList nugetDeps then
> +      nugetDeps
> +    else if lib.hasSuffix ".json" nugetDeps then

Switched them around.
