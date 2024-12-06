From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Fri, 06 Dec 2024 09:50:24 +0000
Message-ID: <362278.rc1872954641@nixpkgs.nixlore.dev>
In-Reply-To: <362278.patch.8ea76507abb9@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.patch.8ea76507abb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1872954641
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-deps/default.nix b/pkgs/build-support/dotnet/make-nuget-deps/default.nix
> @@ -1,23 +1,43 @@
> [...]
> +    sourceFile ? null,
> +    installable ? false,
>    }:
> +  let
> +    callNupkg = pkg: if lib.isDerivation pkg then pkg else fetchNupkg pkg;
> +
> +    loadDeps =
> +      x:

Feels a little messy that we need these functions defined in both add-nuget-deps and make-nuget-deps. I wonder if there's a sensible way to refactor this so that both use a common implementation?
