From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Fri, 31 May 2024 10:48:39 +0000
Message-ID: <270372.rc1622222303@nixpkgs.nixlore.dev>
In-Reply-To: <270372.rc1622200097@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev> <270372.rc1622200097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#discussion_r1622222303
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nexus-mods-app/package.nix b/pkgs/by-name/ne/nexus-mods-app/package.nix
> @@ -0,0 +1,125 @@
> [...]
> +              ++ lib.optionals (! enableUnfree) [
> +                "FullyQualifiedName!=NexusMods.Games.FOMOD.Tests.FomodXmlInstallerTests.InstallsFilesSimple_UsingRar"
> +              ]
> +            )
> +        )
> +      ]
> +    )
> +  ];

I believe tests are only run when nix's "check phase" is enabled. That's used for ensuring NixOS is not broken, either a broken upstream release or something out of date in the nix package.

See [The check phase (NixOS Manual)](https://nixos.org/manual/nixpkgs/unstable/#ssec-check-phase) and [Packaging a Dotnet Application](https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/dotnet.section.md#packaging-a-dotnet-application-packaging-a-dotnet-application).
