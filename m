From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Fri, 06 Dec 2024 21:00:42 +0000
Message-ID: <362278.rc1873988052@nixpkgs.nixlore.dev>
In-Reply-To: <362278.rc1873294605@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.rc1873294605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1873988052
X-GitHub-Login: MattSturgeon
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

In this case, since `lib.warn ""` is effectively an identity function, yes it does do the right thing.

_Technically_, the warning is printed when evaluating `callPackage` itself, instead of when evaluating the usage of `callPackage`. So it does effectively the same thing, but it evaluates in a slightly different order.

Repl example
```sh
nix-repl> fn = x: "hi ${x}"

nix-repl> fn "there"
"hi there"

nix-repl> builtins.trace "warn!" (fn "there")
trace: warn!
"hi there"

nix-repl> (builtins.trace "warn!" fn) "there"
trace: warn!
"hi there"

nix-repl> builtins.trace "warn!" fn "there"
trace: warn!
"hi there"
```
