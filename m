From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeNugetSource: Avoid infinite recursion in meta
Date: Sun, 31 Dec 2023 02:54:29 +0000
Message-ID: <277635.rc1438789434@nixpkgs.nixlore.dev>
In-Reply-To: <277635.rc1438453598@nixpkgs.nixlore.dev>
References: <277635@nixpkgs.nixlore.dev> <277635.rc1438453598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277635#discussion_r1438789434
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/make-nuget-source/default.nix b/pkgs/build-support/dotnet/make-nuget-source/default.nix
> @@ -5,34 +5,31 @@
> [...]
> -    meta.description = description;
> -  } // { # We need data from `$out` for `meta`, so we have to use overrides as to not hit infinite recursion.
> -    meta = nuget-source.meta // {
> -      licenses = let
> -        # TODO: avoid IFD
> -        depLicenses = lib.splitString "\n" (builtins.readFile "${nuget-source}/share/licenses");
> +  meta = {
> +    inherit description;

Ideally just all that are provided to mkNugetSource :)
