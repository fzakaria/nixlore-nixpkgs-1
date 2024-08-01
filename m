From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Thu, 01 Aug 2024 20:48:07 +0000
Message-ID: <331355.rc1700826683@nixpkgs.nixlore.dev>
In-Reply-To: <331355.rc1700787780@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev> <331355.rc1700787780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#discussion_r1700826683
X-GitHub-Login: l0b0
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

I think we're talking about different things, but feel free to leave it in.
