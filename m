From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Fri, 06 Dec 2024 09:35:50 +0000
Message-ID: <362278.rc1872932958@nixpkgs.nixlore.dev>
In-Reply-To: <362278.patch.8ea76507abb9@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.patch.8ea76507abb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1872932958
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -1,23 +1,43 @@
> [...]
>    (symlinkJoin {
>      name = "${name}-nuget-deps";
> -    paths = nugetDeps {
> -      fetchNuGet = args: fetchNupkg (args // { inherit installable; });
> -    };
> -  }) // {
> -    inherit sourceFile;
> +    paths = deps;

Maybe inline the definition to here?

```nix
paths = loadDeps nugetDeps;
```
