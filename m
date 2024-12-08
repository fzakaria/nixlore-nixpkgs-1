From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Sun, 08 Dec 2024 04:18:39 +0000
Message-ID: <362278.rc1874610362@nixpkgs.nixlore.dev>
In-Reply-To: <362278.rc1873296147@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.rc1873296147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1874610362
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
> @@ -12,24 +12,55 @@
> [...]
> -        nugetDeps
> -      else
> -        assert (lib.isPath nugetDeps);
> -        callPackage nugetDeps { fetchNuGet = fetchNupkg; }
> +  callNupkg = pkg: if lib.isDerivation pkg then pkg else fetchNupkg pkg;
> +
> +  loadDeps =
> +    x:

Got rid of this in the simplification.
