From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Mon, 16 Dec 2024 15:34:43 +0000
Message-ID: <362278.rc1887034725@nixpkgs.nixlore.dev>
In-Reply-To: <362278.rc1886961388@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.rc1886961388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1887034725
X-GitHub-Login: corngood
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

Yeah, I'm not bothered about which one is the default:

> Theoretically, someone may use a directory with a default.nix as their nugetDeps

I don't think I ever tested this.  I assume it would break `fetch-deps`, even if it could still be used...
