From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Mon, 09 Dec 2024 17:22:21 +0000
Message-ID: <362278.rc1876384550@nixpkgs.nixlore.dev>
In-Reply-To: <362278.patch.c94c5087cc19@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.patch.c94c5087cc19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1876384550
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
> @@ -12,6 +12,32 @@
> [...]
>  {
> +  /**
> +    A list of nuget packages.
> +
> +    Should be a list of calls to `fetchNupkg`:
> +
> +    ```nix
> +    { fetchNupkg }:

Nit: for legacy reasons it is actually passed in as
```suggestion
    { fetchNuGet }:
```
