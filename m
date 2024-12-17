From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Tue, 17 Dec 2024 16:19:11 +0000
Message-ID: <362278.rc1888823186@nixpkgs.nixlore.dev>
In-Reply-To: <362278.patch.c94c5087cc19@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.patch.c94c5087cc19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1888823186
X-GitHub-Login: MattSturgeon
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

Same re: assert position
