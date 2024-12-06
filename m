From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Fri, 06 Dec 2024 09:34:30 +0000
Message-ID: <362278.rc1872931453@nixpkgs.nixlore.dev>
In-Reply-To: <362278.patch.8ea76507abb9@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.patch.8ea76507abb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1872931453
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -1,23 +1,43 @@
> [...]
>    }:
> +  let
> +    callNupkg = pkg: if lib.isDerivation pkg then pkg else fetchNupkg pkg;
> +
> +    loadDeps =
> +      x:
> +      if x == null then
> +        [ ]

```suggestion
        loadDeps sourceFile
```

Avoids the need for the if-then-else in `deps=` if we do it recursively here.

Could also go in the existing recursive section:

```nix
else loadDeps (
  if x == null then
    sourceFile
  else if isFunction x then
  #...
```
