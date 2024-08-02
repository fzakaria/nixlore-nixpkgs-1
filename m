From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nexusmods-app: refactor the unfree variant
Date: Fri, 02 Aug 2024 14:27:28 +0000
Message-ID: <331355.rc1701926241@nixpkgs.nixlore.dev>
In-Reply-To: <331355.rc1700787780@nixpkgs.nixlore.dev>
References: <331355@nixpkgs.nixlore.dev> <331355.rc1700787780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/331355#discussion_r1701926241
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

I've dropped these changes
