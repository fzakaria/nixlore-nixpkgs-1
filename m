From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Tue, 17 Dec 2024 16:26:52 +0000
Message-ID: <362278.rc1888837024@nixpkgs.nixlore.dev>
In-Reply-To: <362278.rc1888823186@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.rc1888823186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1888837024
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
> @@ -20,16 +47,17 @@ let
> [...]
> +    else if lib.isList nugetDeps then
> +      nugetDeps
> +    else if lib.hasSuffix ".nix" nugetDeps then
> +      assert (lib.isPath nugetDeps);
> +      callPackage nugetDeps { fetchNuGet = fetchNupkg; }
>      else
> -      [ ];
> +      builtins.map fetchNupkg (lib.importJSON nugetDeps);

The assert is there for legacy reasons really, since it was there for the nix path I just left it there, but I don't think it is really needed honestly.
