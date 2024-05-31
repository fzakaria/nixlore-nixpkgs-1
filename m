From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexusmods-app: init at 0.4.1
Date: Fri, 31 May 2024 12:03:53 +0000
Message-ID: <270372.rc1622326061@nixpkgs.nixlore.dev>
In-Reply-To: <270372.rc1622200097@nixpkgs.nixlore.dev>
References: <270372@nixpkgs.nixlore.dev> <270372.rc1622200097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/270372#discussion_r1622326061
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

If particular tests are not useful in the nix package (or fail erroneously) they can be added to `disabledTests`. However generally speaking they'll be enough differences between the nix build and upstream that's it's useful to run tests, even if it feels redundant and wasteful.

There's also the implied responsibility shift; once a project is packaged by a distro, it becomes that distro's responsibility to ensure everything works correctly. So the distro may want to run tests on its package instead of just relying on upstream's CI.
