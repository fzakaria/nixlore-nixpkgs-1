From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Fri, 06 Dec 2024 12:56:41 +0000
Message-ID: <362278.rc1873294605@nixpkgs.nixlore.dev>
In-Reply-To: <362278.patch.c94c5087cc19@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.patch.c94c5087cc19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1873294605
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
> @@ -12,24 +12,55 @@
> [...]
> -      [ ];
> +      loadDeps (
> +        if builtins.isFunction x then
> +          lib.warn
> +            "Nix-based NuGet lockfiles have been deprecated, migrate to JSON lockfiles. Deleting the existing lockfile and re-running fetch-deps will generate a JSON lockfile."
> +            callPackage
> +            x
> +            { fetchNuGet = fetchNupkg; }

Nit: Does this do the right thing? It probably does if I think about it more but I'd quote the function call to make it clear.
