From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Fri, 06 Dec 2024 21:05:14 +0000
Message-ID: <362278.rc1873991980@nixpkgs.nixlore.dev>
In-Reply-To: <362278.rc1873302507@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.rc1873302507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1873991980
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
> @@ -12,24 +12,55 @@
> [...]
> +            "Nix-based NuGet lockfiles have been deprecated, migrate to JSON lockfiles. Deleting the existing lockfile and re-running fetch-deps will generate a JSON lockfile."
> +            callPackage
> +            x
> +            { fetchNuGet = fetchNupkg; }
> +        else if lib.hasSuffix ".json" x then
> +          lib.importJSON x
> +        else
> +          import x

True, however doesn't `import` make that assertion implicitly?

Repl example
```
$ echo '"Hi"' >> example.nix

$ nix repl

nix-repl> somePath = ./example.nix

nix-repl> someStrPath = "${somePath}"

nix-repl> someBool = true

nix-repl> import somePath
"Hi"

nix-repl> import someStrPath
"Hi"

nix-repl> import someBool
error:
       … while calling the 'import' builtin
         at «string»:1:1:
            1| import someBool
             | ^

       … while realising the context of a path

       error: cannot coerce a Boolean to a string: true

```
Still, probably best to have an `lib.assertMsg` so that there's a useful error message
