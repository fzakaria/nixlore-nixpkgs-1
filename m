From: "GGG-KILLER" <GGG-KILLER@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: migrate nuget lockfiles to JSON
Date: Sun, 08 Dec 2024 04:18:19 +0000
Message-ID: <362278.rc1874610312@nixpkgs.nixlore.dev>
In-Reply-To: <362278.rc1873301378@nixpkgs.nixlore.dev>
References: <362278@nixpkgs.nixlore.dev> <362278.rc1873301378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/362278#discussion_r1874610312
X-GitHub-Login: GGG-KILLER
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/add-nuget-deps/default.nix b/pkgs/build-support/dotnet/add-nuget-deps/default.nix
> @@ -12,24 +12,55 @@
> [...]
> +  loadDeps =
> +    x:
> +    if x == null then
> +      [ ]
> +    else if lib.isDerivation x then
> +      [ x ]
> +    else if builtins.isList x then
> +      builtins.map callNupkg x

I've converted this back to the original format so we don't end up supporting more things than the original.

If people want to add derivation-based nuget packages as if they were packages then they can use `buildInputs`.
