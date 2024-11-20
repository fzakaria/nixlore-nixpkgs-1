From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Parallel GH actions workflow for Nixpkgs eval
Date: Wed, 20 Nov 2024 09:11:38 +0000
Message-ID: <356023.rc1849907099@nixpkgs.nixlore.dev>
In-Reply-To: <356023.rc1849841349@nixpkgs.nixlore.dev>
References: <356023@nixpkgs.nixlore.dev> <356023.rc1849841349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/356023#discussion_r1849907099
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-lib.nix b/pkgs/top-level/release-lib.nix
> @@ -163,19 +163,26 @@ let
> [...]
>        if isDerivation value then
> -        value.meta.hydraPlatforms
> -          or (subtractLists (value.meta.badPlatforms or [])
> -               (value.meta.platforms or supportedSystems))
> +        f value
>        else if value.recurseForDerivations or false || value.recurseForRelease or false then
> -        packagePlatforms value
> +        recursiveMapPackages f value

It's a bit confusing, but `recursiveMapPackages` takes two arguments, because it's defined like `recursiveMapPackages f = mapAttrs (...)`, which is the same as `recursiveMapPackages f attrs = mapAttrs (...) attrs`. So here it's called recursively with the same `f` but a different `attrs`.
