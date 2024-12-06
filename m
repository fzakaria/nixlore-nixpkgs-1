From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Fri, 06 Dec 2024 21:17:06 +0000
Message-ID: <362278.rc1874003972@nixpkgs.nixlore.dev>
In-Reply-To: <362278.rc1873296147@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.rc1873296147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1874003972
X-GitHub-Login: MattSturgeon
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

I'll hold my hands up, this comes from my part of the PR.

`deps` may be a better name, but it also shadows the `deps` declared in the let-in block.

I think the context and the fn-name make it fairly clear, but you're right a more explicit name wouldn't hurt.

We should avoid anything _really_ long though, to keep the (fairly repetitive) impl from getting too verbose.
