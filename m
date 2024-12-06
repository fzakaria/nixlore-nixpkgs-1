From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Fri, 06 Dec 2024 10:29:51 +0000
Message-ID: <362278.rc1873007791@nixpkgs.nixlore.dev>
In-Reply-To: <362278.rc1872954641@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.rc1872954641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1873007791
X-GitHub-Login: GGG-KILLER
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

I have a feeling `mkNugetDeps` and `addNugetDeps` might be redundant but I'm not really sure, I think I'll leave it like this for now since it's such a small snippet but possibly look into merging them together or something.
