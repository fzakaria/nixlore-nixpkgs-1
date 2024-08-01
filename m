From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Thu, 01 Aug 2024 20:28:37 +0000
Message-ID: <331355.rc1700804880@nixpkgs.nixlore.dev>
In-Reply-To: <331355.rc1700787780@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev> <331355.rc1700787780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#discussion_r1700804880
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexusmods-app/package.nix b/pkgs/by-name/ne/nexusmods-app/package.nix
> @@ -72,24 +72,29 @@ buildDotnetModule rec {
> [...]
>          ]
> -        ++ lib.optionals (!enableUnfree) [
> -          "FullyQualifiedName!=NexusMods.Games.FOMOD.Tests.FomodXmlInstallerTests.InstallsFilesSimple_UsingRar"
> -        ]
> -      )
> -    )
> -  ];
> +        ++ lib.map (n: "FullyQualifiedName!=${n}") (

This is basically just re-implementing `disabledTests` from buildDotnetModule but with support for having additional filters.

I think it's unlikely we'll need other filters optionally, but if we do we can either have multiple conditions or deal with it some other way at the time.

The best (long-term)
solution is that buildDotnetModule adds support for additional `testFilters`, so we don't have to build the `--filter` flag ourselves.
