From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] dotnet: infrastructure improvements
Date: Fri, 23 Aug 2024 21:14:10 +0000
Message-ID: <336824.rc1729522502@nixpkgs.nixlore.dev>
In-Reply-To: <336824@nixpkgs.nixlore.dev>
References: <336824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/336824#discussion_r1729522502
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -5,22 +5,27 @@
> [...]
>      paths = nugetDeps {
>        fetchNuGet =
>          { pname
>          , version
>          , sha256 ? ""
>          , hash ? ""
>          , url ? "https://www.nuget.org/api/v2/package/${pname}/${version}" }:
> +        overrides.${pname} or (x: x) (

```suggestion
        overrides.${pname} or lib.id (
```
