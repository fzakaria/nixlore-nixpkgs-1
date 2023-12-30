From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makeNugetSource: Avoid infinite recursion in meta
Date: Sat, 30 Dec 2023 01:23:00 +0000
Message-ID: <277635.rc1438453598@nixpkgs.nixlore.dev>
In-Reply-To: <277635.patch.8a281b0de82a@nixpkgs.nixlore.dev>
References: <277635@nixpkgs.nixlore.dev> <277635.patch.8a281b0de82a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/277635#discussion_r1438453598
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

Is it possible to somehow inherit all of meta here without introducing an infinite recursion again?
